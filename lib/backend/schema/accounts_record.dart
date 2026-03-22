import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AccountsRecord extends FirestoreRecord {
  AccountsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "bank_name" field.
  String? _bankName;
  String get bankName => _bankName ?? '';
  bool hasBankName() => _bankName != null;

  // "bank_type" field.
  String? _bankType;
  String get bankType => _bankType ?? '';
  bool hasBankType() => _bankType != null;

  // "IBAN" field.
  String? _iban;
  String get iban => _iban ?? '';
  bool hasIban() => _iban != null;

  // "BIC" field.
  String? _bic;
  String get bic => _bic ?? '';
  bool hasBic() => _bic != null;

  // "Name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "balance" field.
  double? _balance;
  double get balance => _balance ?? 0.0;
  bool hasBalance() => _balance != null;

  // "forecast_balance" field.
  double? _forecastBalance;
  double get forecastBalance => _forecastBalance ?? 0.0;
  bool hasForecastBalance() => _forecastBalance != null;

  // "cards" field.
  List<DocumentReference>? _cards;
  List<DocumentReference> get cards => _cards ?? const [];
  bool hasCards() => _cards != null;

  // "projection_months" field.
  List<double>? _projectionMonths;
  List<double> get projectionMonths => _projectionMonths ?? const [];
  bool hasProjectionMonths() => _projectionMonths != null;

  /// Raw balance_history map from Firestore (date-string → balance).
  Map<String, dynamic>? get balanceHistoryRaw =>
      snapshotData['balance_history'] as Map<String, dynamic>?;

  /// Raw projected_balance_history map from Firestore (date-string → balance).
  /// Stores frozen projected values; once a day passes, its projected value is never recalculated.
  Map<String, dynamic>? get projectedBalanceHistoryRaw =>
      snapshotData['projected_balance_history'] as Map<String, dynamic>?;

  void _initializeFields() {
    _bankName = snapshotData['bank_name'] as String?;
    _bankType = snapshotData['bank_type'] as String?;
    _iban = snapshotData['IBAN'] as String?;
    _bic = snapshotData['BIC'] as String?;
    _name = snapshotData['Name'] as String?;
    _balance = castToType<double>(snapshotData['balance']);
    _forecastBalance = castToType<double>(snapshotData['forecast_balance']);
    _cards = getDataList(snapshotData['cards']);
    _projectionMonths = getDataList(snapshotData['projection_months']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('accounts');

  static Stream<AccountsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => AccountsRecord.fromSnapshot(s));

  static Future<AccountsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => AccountsRecord.fromSnapshot(s));

  static AccountsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      AccountsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static AccountsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      AccountsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'AccountsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is AccountsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createAccountsRecordData({
  String? bankName,
  String? bankType,
  String? iban,
  String? bic,
  String? name,
  double? balance,
  double? forecastBalance,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'bank_name': bankName,
      'bank_type': bankType,
      'IBAN': iban,
      'BIC': bic,
      'Name': name,
      'balance': balance,
      'forecast_balance': forecastBalance,
    }.withoutNulls,
  );

  return firestoreData;
}

class AccountsRecordDocumentEquality implements Equality<AccountsRecord> {
  const AccountsRecordDocumentEquality();

  @override
  bool equals(AccountsRecord? e1, AccountsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.bankName == e2?.bankName &&
        e1?.bankType == e2?.bankType &&
        e1?.iban == e2?.iban &&
        e1?.bic == e2?.bic &&
        e1?.name == e2?.name &&
        e1?.balance == e2?.balance &&
        e1?.forecastBalance == e2?.forecastBalance &&
        listEquality.equals(e1?.cards, e2?.cards) &&
        listEquality.equals(e1?.projectionMonths, e2?.projectionMonths);
  }

  @override
  int hash(AccountsRecord? e) => const ListEquality().hash([
        e?.bankName,
        e?.bankType,
        e?.iban,
        e?.bic,
        e?.name,
        e?.balance,
        e?.forecastBalance,
        e?.cards,
        e?.projectionMonths
      ]);

  @override
  bool isValidKey(Object? o) => o is AccountsRecord;
}
