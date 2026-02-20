import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';

class LocalFolderStructure {
  static Future<void> ensureFromUser({
    required DocumentReference userRef,
    required String rootPath,
  }) async {
    final snapshot = await userRef.get();
    final data = snapshot.data() as Map<String, dynamic>? ?? {};
    final visited = <String>{};
    await _processData(
      data: data,
      basePath: rootPath,
      visited: visited,
    );
  }

  static Future<List<String>> getRootFolderNames(
    DocumentReference userRef,
  ) async {
    final snapshot = await userRef.get();
    final data = snapshot.data() as Map<String, dynamic>? ?? {};
    final names = <String>[];
    for (final entry in data.entries) {
      final fieldName = entry.key;
      if (_shouldSkipField(fieldName)) {
        continue;
      }
      final value = entry.value;
      if (value is DocumentReference || value is List) {
        if (!names.contains(fieldName)) {
          names.add(fieldName);
        }
      }
    }
    return names;
  }

  static Future<void> cleanupLegacyRootFolders({
    required String rootPath,
    required List<String> allowedRootNames,
  }) async {
    const legacyRoots = [
      'identity',
      'profession',
      'residence',
      'wallet',
      'health',
      'other',
    ];
    final allowed = allowedRootNames.map((e) => e.toLowerCase()).toSet();
    for (final name in legacyRoots) {
      if (allowed.contains(name)) {
        continue;
      }
      final dir = Directory('$rootPath/$name');
      if (await dir.exists()) {
        try {
          await dir.delete(recursive: true);
        } catch (_) {
          // Ignore deletion errors to avoid blocking UI actions.
        }
      }
    }
  }

  static Future<void> _processData({
    required Map<String, dynamic> data,
    required String basePath,
    required Set<String> visited,
  }) async {
    if (_isWalletPath(basePath)) {
      await _cleanupWalletLegacyFolders(basePath);
      for (final name in ['expenses', 'incomes', 'accounts']) {
        final walletFolder = Directory('$basePath/$name');
        await walletFolder.create(recursive: true);
      }
    }
    for (final entry in data.entries) {
      final fieldName = entry.key;
      if (_shouldSkipField(fieldName)) {
        continue;
      }
      final folderName = _mappedFieldName(fieldName);
      final value = entry.value;
      if (value is DocumentReference) {
        final fieldFolder = Directory('$basePath/$folderName');
        await fieldFolder.create(recursive: true);
        await _processReference(
          ref: value,
          basePath: fieldFolder.path,
          visited: visited,
        );
      } else if (value is List) {
        final refs = value.whereType<DocumentReference>().toList();
        final fieldFolder = Directory('$basePath/$folderName');
        await fieldFolder.create(recursive: true);
        if (refs.isEmpty) {
          continue;
        }
        for (final ref in refs) {
          final name = await _referenceDisplayName(ref);
          final safeName = _sanitizeFolderName(name);
          final refFolder = Directory('${fieldFolder.path}/$safeName');
          await refFolder.create(recursive: true);
          await _processReference(
            ref: ref,
            basePath: refFolder.path,
            visited: visited,
          );
        }
      }
    }
  }

  static Future<void> _processReference({
    required DocumentReference ref,
    required String basePath,
    required Set<String> visited,
  }) async {
    if (visited.contains(ref.path)) {
      return;
    }
    visited.add(ref.path);
    final snapshot = await ref.get();
    final data = snapshot.data() as Map<String, dynamic>? ?? {};
    await _processData(
      data: data,
      basePath: basePath,
      visited: visited,
    );
  }

  static Future<String> _referenceDisplayName(DocumentReference ref) async {
    final snapshot = await ref.get();
    final data = snapshot.data() as Map<String, dynamic>? ?? {};
    final name = _firstNamedField(data);
    return name.isNotEmpty ? name : ref.id;
  }

  static String _firstNamedField(Map<String, dynamic> data) {
    final keys = data.keys.toList();
    for (final key in keys) {
      final lower = key.toLowerCase();
      if (lower.contains('name') || lower.contains('title')) {
        final value = data[key];
        if (value is String && value.trim().isNotEmpty) {
          return value.trim();
        }
      }
    }
    return '';
  }

  static bool _shouldSkipField(String name) {
    final lower = name.toLowerCase();
    return lower.contains('adress') ||
        lower == 'spent_time' ||
        lower == 'weekly_spent_time';
  }

  static String _mappedFieldName(String name) {
    final lower = name.toLowerCase();
    if (lower == 'bank_accounts') {
      return 'accounts';
    }
    if (lower == 'income_sources') {
      return 'incomes';
    }
    if (lower == 'expenses') {
      return 'expenses';
    }
    return name;
  }

  static bool _isWalletPath(String path) {
    final normalized = path.replaceAll('\\', '/');
    final parts = normalized.split('/').where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) {
      return false;
    }
    return parts.last.toLowerCase() == 'wallet';
  }

  static Future<void> _cleanupWalletLegacyFolders(String basePath) async {
    for (final legacy in ['bank_accounts', 'bankAccounts']) {
      final dir = Directory('$basePath/$legacy');
      if (await dir.exists()) {
        try {
          await dir.delete(recursive: true);
        } catch (_) {
          // Ignore deletion errors.
        }
      }
    }
  }

  static String _sanitizeFolderName(String name) {
    return name.replaceAll(RegExp(r'[\\/:*?"<>|]'), '_').trim();
  }
}
