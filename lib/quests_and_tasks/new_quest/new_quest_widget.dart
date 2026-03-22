import '/activity/activity_form/activity_form_widget.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/identity/identity_form/identity_form_widget.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'new_quest_model.dart';
export 'new_quest_model.dart';

class NewQuestWidget extends StatefulWidget {
  const NewQuestWidget({super.key});

  static String routeName = 'NewQuest';
  static String routePath = '/newQuest';

  @override
  State<NewQuestWidget> createState() => _NewQuestWidgetState();
}

class _NewQuestWidgetState extends State<NewQuestWidget> {
  late NewQuestModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  DocumentReference? _linkedActivityRef;
  DocumentReference? _linkedResidenceRef;
  DocumentReference? _linkedAccountRef;
  DocumentReference? _linkedRecurringTransactionRef;
  DocumentReference? _linkedTransactionRef;
  DocumentReference? _linkedIdDocumentRef;
  String? _selectedOptimizeActivityType;
  Future<List<CardRecord>>? _idDocumentFuture;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NewQuestModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.readwallet =
          await WalletRecord.getDocumentOnce(currentUserDocument!.wallet!);
      await Future.wait([
        Future(() async {
          for (int loop1Index = 0;
              loop1Index <=
                (currentUserDocument?.activities?.toList() ?? []).length;
              loop1Index++) {
            final currentLoop1Item =
                (currentUserDocument?.activities?.toList() ?? [])[loop1Index];
            _model.readProfession = await ProfessionRecord.getDocumentOnce(
                (currentUserDocument?.activities?.toList() ?? [])
                    .elementAtOrNull(loop1Index)!);
            _model.addToProfessionList(_model.readProfession!.professionTitle);
            safeSetState(() {});
          }
        }),
        Future(() async {
          for (int loop2Index = 0;
              loop2Index <=
                  (currentUserDocument?.activities?.toList() ?? []).length;
              loop2Index++) {
            final currentLoop2Item =
                (currentUserDocument?.activities?.toList() ?? [])[loop2Index];
            _model.readActivity = await ActivitiesRecord.getDocumentOnce(
                (currentUserDocument?.activities?.toList() ?? [])
                    .elementAtOrNull(loop2Index)!);
            _model.addToActivityList(_model.readActivity!.activityName);
            safeSetState(() {});
          }
        }),
        Future(() async {
          for (int loop3Index = 0;
              loop3Index <= _model.readwallet!.bankAccounts.length;
              loop3Index++) {
            final currentLoop3Item =
                _model.readwallet!.bankAccounts[loop3Index];
            _model.readBankAccount = await AccountsRecord.getDocumentOnce(
                _model.readwallet!.bankAccounts.elementAtOrNull(loop3Index)!);
            _model.addToBankAccountList(_model.readBankAccount!.name);
            safeSetState(() {});
          }
        }),
        Future(() async {
          for (int loop4Index = 0;
              loop4Index <=
                  (currentUserDocument?.residences?.toList() ?? []).length;
              loop4Index++) {
            final currentLoop4Item =
                (currentUserDocument?.residences?.toList() ?? [])[loop4Index];
            _model.readResidence = await ResidenceRecord.getDocumentOnce(
                (currentUserDocument?.residences?.toList() ?? [])
                    .elementAtOrNull(loop4Index)!);
            _model.addToResidenceList(_model.readResidence!.residenceTitle);
            safeSetState(() {});
          }
        }),
      ]);
    });

    _model.textController1 ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();

    _model.healthMedicalProblemTextController ??= TextEditingController();
    _model.healthMedicalProblemFocusNode ??= FocusNode();
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primary,
          automaticallyImplyLeading: false,
          leading: FlutterFlowIconButton(
            borderColor: Colors.transparent,
            borderRadius: 30.0,
            borderWidth: 1.0,
            buttonSize: 60.0,
            icon: Icon(
              Icons.arrow_back_rounded,
              color: Colors.white,
              size: 30.0,
            ),
            onPressed: () async {
              context.safePop();
            },
          ),
          title: Text(
            'Page Title',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
                  font: GoogleFonts.outfit(
                    fontWeight:
                        FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                  ),
                  color: Colors.white,
                  fontSize: 22.0,
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                  fontStyle:
                      FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                ),
          ),
          actions: [],
          centerTitle: true,
          elevation: 2.0,
        ),
        body: SafeArea(
          top: true,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
                  child: SingleChildScrollView(
                    primary: false,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'New Quest',
                              style: FlutterFlowTheme.of(context)
                                  .headlineMedium
                                  .override(
                                    font: GoogleFonts.outfit(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .headlineMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .headlineMedium
                                          .fontStyle,
                                    ),
                                    fontSize: 30.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .headlineMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .headlineMedium
                                        .fontStyle,
                                  ),
                            ),
                            Icon(
                              Icons.menu_book,
                              color: FlutterFlowTheme.of(context).primaryText,
                              size: 30.0,
                            ),
                          ].divide(SizedBox(width: 10.0)),
                        ),
                        Text(
                          'What do you want to do ?',
                          style:
                              FlutterFlowTheme.of(context).labelMedium.override(
                                    font: GoogleFonts.readexPro(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                    fontSize: 20.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'What is the Domain of the Quest ?',
                              textAlign: TextAlign.start,
                              style: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .override(
                                    font: GoogleFonts.readexPro(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                    fontSize: 20.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                            ),
                            FlutterFlowChoiceChips(
                              options: [
                                ChipData('Identity', Icons.person_rounded),
                                ChipData('Activity', Icons.menu_book),
                                ChipData('Residence', Icons.home_rounded),
                                ChipData(
                                    'Wallet', Icons.account_balance_wallet),
                                ChipData('Health', Icons.favorite_rounded),
                                ChipData('Vacation', Icons.airplane_ticket),
                                ChipData('Other')
                              ],
                              onChanged: (val) async {
                                safeSetState(() {
                                    _model.questDomainValue = val?.firstOrNull;
                                    _linkedActivityRef = null;
                                    _linkedResidenceRef = null;
                                    _linkedAccountRef = null;
                                    _linkedRecurringTransactionRef = null;
                                    _linkedTransactionRef = null;
                                    _linkedIdDocumentRef = null;
                                });
                                _model.questDomain = _model.questDomainValue;
                                safeSetState(() {});
                              },
                              selectedChipStyle: ChipStyle(
                                backgroundColor:
                                    FlutterFlowTheme.of(context).primary,
                                textStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.readexPro(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context).info,
                                      fontSize: 14.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                iconColor:
                                    FlutterFlowTheme.of(context).primaryText,
                                iconSize: 18.0,
                                elevation: 0.0,
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              unselectedChipStyle: ChipStyle(
                                backgroundColor: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                textStyle: FlutterFlowTheme.of(context)
                                    .bodySmall
                                    .override(
                                      font: GoogleFonts.readexPro(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      fontSize: 14.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontStyle,
                                    ),
                                iconColor:
                                    FlutterFlowTheme.of(context).primaryText,
                                iconSize: 18.0,
                                elevation: 0.0,
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              chipSpacing: 8.0,
                              rowSpacing: 8.0,
                              multiselect: false,
                              alignment: WrapAlignment.start,
                              controller: _model.questDomainValueController ??=
                                  FormFieldController<List<String>>(
                                [],
                              ),
                              wrapped: true,
                            ),
                          ].divide(SizedBox(height: 8.0)),
                        ),
                        if (_model.questDomainValue == 'Other')
                          TextFormField(
                            controller: _model.textController1,
                            focusNode: _model.textFieldFocusNode,
                            autofocus: false,
                            textInputAction: TextInputAction.done,
                            obscureText: false,
                            decoration: InputDecoration(
                              labelText: 'What is the domain of the Quest ?',
                              labelStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.readexPro(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                              hintStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.readexPro(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: FlutterFlowTheme.of(context).alternate,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0x00000000),
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0x00000000),
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0x00000000),
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              filled: true,
                              fillColor: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.readexPro(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                            minLines: 1,
                            validator: _model.textController1Validator
                                .asValidator(context),
                          ),
                        // Identity domain has no quest-type sub-options
                        if (_model.questDomainValue == 'Residence')
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              FlutterFlowChoiceChips(
                                options: [
                                  ChipData('Enhance Current Residence'),
                                  ChipData('Move to a new place')
                                ],
                                onChanged: (val) async {
                                  safeSetState(() => _model.residenceTypeValue =
                                      val?.firstOrNull);
                                  _model.questType = _model.residenceTypeValue;
                                  safeSetState(() {});
                                },
                                selectedChipStyle: ChipStyle(
                                  backgroundColor:
                                      FlutterFlowTheme.of(context).primary,
                                  textStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.readexPro(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        color:
                                            FlutterFlowTheme.of(context).info,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                  iconColor: FlutterFlowTheme.of(context).info,
                                  iconSize: 16.0,
                                  elevation: 0.0,
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                unselectedChipStyle: ChipStyle(
                                  backgroundColor: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  textStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.readexPro(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                  iconColor: FlutterFlowTheme.of(context)
                                      .secondaryText,
                                  iconSize: 16.0,
                                  elevation: 0.0,
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                chipSpacing: 8.0,
                                rowSpacing: 8.0,
                                multiselect: false,
                                alignment: WrapAlignment.start,
                                controller:
                                    _model.residenceTypeValueController ??=
                                        FormFieldController<List<String>>(
                                  [],
                                ),
                                wrapped: true,
                              ),
                              if (_model.residenceTypeValue ==
                                  'Enhance Current Residence')
                                FlutterFlowDropDown<String>(
                                  controller:
                                      _model.dropDownValueController1 ??=
                                          FormFieldController<String>(null),
                                  options: _model.residenceList,
                                  onChanged: (val) async {
                                    safeSetState(() {
                                      _model.dropDownValue1 = val;
                                      final residences =
                                          currentUserDocument?.residences?.toList() ?? [];
                                      final idx = val != null
                                          ? _model.residenceList.indexOf(val)
                                          : -1;
                                      _linkedResidenceRef = (idx >= 0 &&
                                              idx < residences.length)
                                          ? residences[idx]
                                          : null;
                                    });
                                  },
                                  height: 40.0,
                                  textStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.readexPro(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                  hintText: 'Select...',
                                  icon: Icon(
                                    Icons.keyboard_arrow_down_rounded,
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                    size: 24.0,
                                  ),
                                  fillColor: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  elevation: 2.0,
                                  borderColor: Colors.transparent,
                                  borderWidth: 0.0,
                                  borderRadius: 8.0,
                                  margin: EdgeInsetsDirectional.fromSTEB(
                                      12.0, 0.0, 12.0, 0.0),
                                  hidesUnderline: true,
                                  isOverButton: false,
                                  isSearchable: false,
                                  isMultiSelect: false,
                                ),
                              if (_model.residenceTypeValue ==
                                  'Move to a new place')
                                Column(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    FlutterFlowChoiceChips(
                                      options: [
                                        ChipData('Rent'),
                                        ChipData('Buy')
                                      ],
                                      onChanged: (val) async {
                                        safeSetState(() =>
                                            _model.residenceTargetValue2 =
                                                val?.firstOrNull);
                                        _model.questTarget =
                                            _model.residenceTargetValue2;
                                        safeSetState(() {});
                                      },
                                      selectedChipStyle: ChipStyle(
                                        backgroundColor:
                                            FlutterFlowTheme.of(context)
                                                .primary,
                                        textStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.readexPro(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .info,
                                              fontSize: 14.0,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                        iconColor: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        iconSize: 18.0,
                                        elevation: 0.0,
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                      ),
                                      unselectedChipStyle: ChipStyle(
                                        backgroundColor:
                                            FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                        textStyle: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .override(
                                              font: GoogleFonts.readexPro(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              fontSize: 14.0,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .fontStyle,
                                            ),
                                        iconColor: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        iconSize: 18.0,
                                        elevation: 0.0,
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                      ),
                                      chipSpacing: 8.0,
                                      rowSpacing: 8.0,
                                      multiselect: false,
                                      alignment: WrapAlignment.start,
                                      controller: _model
                                              .residenceTargetValueController2 ??=
                                          FormFieldController<List<String>>(
                                        [],
                                      ),
                                      wrapped: true,
                                    ),
                                  ].divide(SizedBox(height: 20.0)),
                                ),
                            ].divide(SizedBox(height: 20.0)),
                          ),
                        if (_model.questDomainValue == 'Activity')
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              FlutterFlowChoiceChips(
                                options: [
                                  ChipData('Optimize current activity'),
                                  ChipData('Start new activity')
                                ],
                                onChanged: (val) async {
                                  safeSetState(() {
                                    _model.professionTypeValue = val?.firstOrNull;
                                    _linkedActivityRef = null;
                                    _selectedOptimizeActivityType = null;
                                  });
                                  _model.questType = _model.questDomainValue;
                                  _model.questTarget = _model.professionTypeValue;
                                  safeSetState(() {});
                                },
                                selectedChipStyle: ChipStyle(
                                  backgroundColor:
                                      FlutterFlowTheme.of(context).primary,
                                  textStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.readexPro(
                                          fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context).info,
                                        letterSpacing: 0.0,
                                      ),
                                  iconColor: FlutterFlowTheme.of(context).info,
                                  iconSize: 16.0,
                                  elevation: 0.0,
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                unselectedChipStyle: ChipStyle(
                                  backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
                                  textStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.readexPro(
                                          fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context).secondaryText,
                                        letterSpacing: 0.0,
                                      ),
                                  iconColor: FlutterFlowTheme.of(context).secondaryText,
                                  iconSize: 16.0,
                                  elevation: 0.0,
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                chipSpacing: 8.0,
                                rowSpacing: 8.0,
                                multiselect: false,
                                alignment: WrapAlignment.start,
                                controller:
                                    _model.professionTypeValueController ??=
                                        FormFieldController<List<String>>([]),
                                wrapped: true,
                              ),
                              if (_model.professionTypeValue == 'Optimize current activity')
                                StreamBuilder<List<ActivitiesRecord>>(
                                  stream: queryActivitiesRecord(),
                                  builder: (context, snapshot) {
                                    final userActivityPaths =
                                        (currentUserDocument?.activities?.toList() ?? [])
                                            .map((e) => e.path)
                                            .toSet();
                                    final options = (snapshot.data ?? [])
                                        .where((a) =>
                                            userActivityPaths.isEmpty ||
                                            userActivityPaths.contains(a.reference.path))
                                        .toList();
                                    return DropdownButtonFormField<String>(
                                      value: _linkedActivityRef?.path ?? '',
                                      decoration: InputDecoration(
                                        labelText: 'Select activity to optimize',
                                      ),
                                      items: [
                                        const DropdownMenuItem(
                                          value: '',
                                          child: Text('None'),
                                        ),
                                        ...options.map(
                                          (a) => DropdownMenuItem(
                                            value: a.reference.path,
                                            child: Text(
                                              a.activityName.isNotEmpty
                                                  ? a.activityName
                                                  : a.reference.id,
                                            ),
                                          ),
                                        ),
                                      ],
                                      onChanged: (value) {
                                        final selected = (value == null || value.isEmpty)
                                            ? null
                                            : options.where((a) => a.reference.path == value).firstOrNull;
                                        safeSetState(() {
                                          _linkedActivityRef = selected != null
                                              ? FirebaseFirestore.instance.doc(value!)
                                              : null;
                                          _selectedOptimizeActivityType = selected?.activityType;
                                        });
                                      },
                                    );
                                  },
                                ),
                              if (_model.professionTypeValue == 'Start new activity')
                                Padding(
                                  padding: const EdgeInsets.only(top: 16.0),
                                  child: ActivityFormWidget(
                                    onActivityCreated: (ref) {
                                      safeSetState(() {
                                        _linkedActivityRef = ref;
                                      });
                                    },
                                  ),
                                ),
                              if (_selectedOptimizeActivityType != null) ...[
                                SizedBox(height: 8.0),
                                Text(
                                  'What do you want to improve?',
                                  style: FlutterFlowTheme.of(context).labelMedium.override(
                                    font: GoogleFonts.readexPro(
                                      fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                    ),
                                    fontSize: 16.0,
                                    letterSpacing: 0.0,
                                  ),
                                ),
                                if (_selectedOptimizeActivityType == 'Profession')
                                  FlutterFlowChoiceChips(
                                    options: [
                                      ChipData('Competency'),
                                      ChipData('Salary'),
                                      ChipData('Location'),
                                      ChipData('Responsibilities'),
                                      ChipData('Management'),
                                    ],
                                    onChanged: (val) async {
                                      safeSetState(() => _model.professionSpecValues = val);
                                      _model.questSpecList = val?.toList() ?? [];
                                      safeSetState(() {});
                                    },
                                    selectedChipStyle: ChipStyle(
                                      backgroundColor: FlutterFlowTheme.of(context).primary,
                                      textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                                        font: GoogleFonts.readexPro(),
                                        color: FlutterFlowTheme.of(context).info,
                                        fontSize: 14.0,
                                        letterSpacing: 0.0,
                                      ),
                                      iconColor: FlutterFlowTheme.of(context).primaryText,
                                      iconSize: 18.0,
                                      elevation: 0.0,
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    unselectedChipStyle: ChipStyle(
                                      backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
                                      textStyle: FlutterFlowTheme.of(context).bodySmall.override(
                                        font: GoogleFonts.readexPro(),
                                        color: FlutterFlowTheme.of(context).secondaryText,
                                        fontSize: 14.0,
                                        letterSpacing: 0.0,
                                      ),
                                      iconColor: FlutterFlowTheme.of(context).primaryText,
                                      iconSize: 18.0,
                                      elevation: 0.0,
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    chipSpacing: 8.0,
                                    rowSpacing: 8.0,
                                    multiselect: true,
                                    initialized: _model.professionSpecValues != null,
                                    alignment: WrapAlignment.start,
                                    controller: _model.professionSpecValueController ??=
                                        FormFieldController<List<String>>([]),
                                    wrapped: true,
                                  ),
                                if (_selectedOptimizeActivityType == 'Sport')
                                  FlutterFlowChoiceChips(
                                    options: [
                                      ChipData('Frequency'),
                                      ChipData('Performance'),
                                      ChipData('Endurance'),
                                      ChipData('Technique'),
                                      ChipData('Equipment'),
                                    ],
                                    onChanged: (val) {
                                      safeSetState(() {});
                                      _model.questSpecList = val?.toList() ?? [];
                                      safeSetState(() {});
                                    },
                                    selectedChipStyle: ChipStyle(
                                      backgroundColor: FlutterFlowTheme.of(context).primary,
                                      textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                                        font: GoogleFonts.readexPro(),
                                        color: FlutterFlowTheme.of(context).info,
                                        fontSize: 14.0,
                                        letterSpacing: 0.0,
                                      ),
                                      iconColor: FlutterFlowTheme.of(context).primaryText,
                                      iconSize: 18.0,
                                      elevation: 0.0,
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    unselectedChipStyle: ChipStyle(
                                      backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
                                      textStyle: FlutterFlowTheme.of(context).bodySmall.override(
                                        font: GoogleFonts.readexPro(),
                                        color: FlutterFlowTheme.of(context).secondaryText,
                                        fontSize: 14.0,
                                        letterSpacing: 0.0,
                                      ),
                                      iconColor: FlutterFlowTheme.of(context).primaryText,
                                      iconSize: 18.0,
                                      elevation: 0.0,
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    chipSpacing: 8.0,
                                    rowSpacing: 8.0,
                                    multiselect: true,
                                    alignment: WrapAlignment.start,
                                    controller: FormFieldController<List<String>>([]),
                                    wrapped: true,
                                  ),
                                if (_selectedOptimizeActivityType == 'Cultural')
                                  FlutterFlowChoiceChips(
                                    options: [
                                      ChipData('Frequency'),
                                      ChipData('Skill level'),
                                      ChipData('Creativity'),
                                      ChipData('Knowledge'),
                                      ChipData('Equipment'),
                                    ],
                                    onChanged: (val) {
                                      safeSetState(() {});
                                      _model.questSpecList = val?.toList() ?? [];
                                      safeSetState(() {});
                                    },
                                    selectedChipStyle: ChipStyle(
                                      backgroundColor: FlutterFlowTheme.of(context).primary,
                                      textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                                        font: GoogleFonts.readexPro(),
                                        color: FlutterFlowTheme.of(context).info,
                                        fontSize: 14.0,
                                        letterSpacing: 0.0,
                                      ),
                                      iconColor: FlutterFlowTheme.of(context).primaryText,
                                      iconSize: 18.0,
                                      elevation: 0.0,
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    unselectedChipStyle: ChipStyle(
                                      backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
                                      textStyle: FlutterFlowTheme.of(context).bodySmall.override(
                                        font: GoogleFonts.readexPro(),
                                        color: FlutterFlowTheme.of(context).secondaryText,
                                        fontSize: 14.0,
                                        letterSpacing: 0.0,
                                      ),
                                      iconColor: FlutterFlowTheme.of(context).primaryText,
                                      iconSize: 18.0,
                                      elevation: 0.0,
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    chipSpacing: 8.0,
                                    rowSpacing: 8.0,
                                    multiselect: true,
                                    alignment: WrapAlignment.start,
                                    controller: FormFieldController<List<String>>([]),
                                    wrapped: true,
                                  ),
                                if (_selectedOptimizeActivityType == 'Unproductive')
                                  FlutterFlowChoiceChips(
                                    options: [
                                      ChipData('Reduce frequency'),
                                      ChipData('Reduce duration'),
                                      ChipData('Replace with alternative'),
                                      ChipData('Set limits'),
                                    ],
                                    onChanged: (val) {
                                      safeSetState(() {});
                                      _model.questSpecList = val?.toList() ?? [];
                                      safeSetState(() {});
                                    },
                                    selectedChipStyle: ChipStyle(
                                      backgroundColor: FlutterFlowTheme.of(context).primary,
                                      textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                                        font: GoogleFonts.readexPro(),
                                        color: FlutterFlowTheme.of(context).info,
                                        fontSize: 14.0,
                                        letterSpacing: 0.0,
                                      ),
                                      iconColor: FlutterFlowTheme.of(context).primaryText,
                                      iconSize: 18.0,
                                      elevation: 0.0,
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    unselectedChipStyle: ChipStyle(
                                      backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
                                      textStyle: FlutterFlowTheme.of(context).bodySmall.override(
                                        font: GoogleFonts.readexPro(),
                                        color: FlutterFlowTheme.of(context).secondaryText,
                                        fontSize: 14.0,
                                        letterSpacing: 0.0,
                                      ),
                                      iconColor: FlutterFlowTheme.of(context).primaryText,
                                      iconSize: 18.0,
                                      elevation: 0.0,
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    chipSpacing: 8.0,
                                    rowSpacing: 8.0,
                                    multiselect: true,
                                    alignment: WrapAlignment.start,
                                    controller: FormFieldController<List<String>>([]),
                                    wrapped: true,
                                  ),
                                if (_selectedOptimizeActivityType != 'Profession' &&
                                    _selectedOptimizeActivityType != 'Sport' &&
                                    _selectedOptimizeActivityType != 'Cultural' &&
                                    _selectedOptimizeActivityType != 'Unproductive')
                                  FlutterFlowChoiceChips(
                                    options: [
                                      ChipData('Frequency'),
                                      ChipData('Duration'),
                                      ChipData('Quality'),
                                      ChipData('Consistency'),
                                    ],
                                    onChanged: (val) {
                                      safeSetState(() {});
                                      _model.questSpecList = val?.toList() ?? [];
                                      safeSetState(() {});
                                    },
                                    selectedChipStyle: ChipStyle(
                                      backgroundColor: FlutterFlowTheme.of(context).primary,
                                      textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                                        font: GoogleFonts.readexPro(),
                                        color: FlutterFlowTheme.of(context).info,
                                        fontSize: 14.0,
                                        letterSpacing: 0.0,
                                      ),
                                      iconColor: FlutterFlowTheme.of(context).primaryText,
                                      iconSize: 18.0,
                                      elevation: 0.0,
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    unselectedChipStyle: ChipStyle(
                                      backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
                                      textStyle: FlutterFlowTheme.of(context).bodySmall.override(
                                        font: GoogleFonts.readexPro(),
                                        color: FlutterFlowTheme.of(context).secondaryText,
                                        fontSize: 14.0,
                                        letterSpacing: 0.0,
                                      ),
                                      iconColor: FlutterFlowTheme.of(context).primaryText,
                                      iconSize: 18.0,
                                      elevation: 0.0,
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    chipSpacing: 8.0,
                                    rowSpacing: 8.0,
                                    multiselect: true,
                                    alignment: WrapAlignment.start,
                                    controller: FormFieldController<List<String>>([]),
                                    wrapped: true,
                                  ),
                              ],
                            ].divide(SizedBox(height: 12.0)),
                          ),
                        if (_model.questDomainValue == 'Wallet')
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              if (_model.questDomainValue == 'Wallet')
                                FlutterFlowChoiceChips(
                                  options: [
                                    ChipData('Reduce costs'),
                                    ChipData('Increase income'),
                                    ChipData('Protect & Invest')
                                  ],
                                  onChanged: (val) async {
                                    safeSetState(() => _model.walletTypeValue =
                                        val?.firstOrNull);
                                    _model.questType = _model.walletTypeValue;
                                    safeSetState(() {});
                                  },
                                  selectedChipStyle: ChipStyle(
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).primary,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.readexPro(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color:
                                              FlutterFlowTheme.of(context).info,
                                          fontSize: 14.0,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                    iconColor: FlutterFlowTheme.of(context)
                                        .primaryText,
                                    iconSize: 18.0,
                                    elevation: 0.0,
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  unselectedChipStyle: ChipStyle(
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodySmall
                                        .override(
                                          font: GoogleFonts.readexPro(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodySmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodySmall
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
                                          fontSize: 14.0,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodySmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodySmall
                                                  .fontStyle,
                                        ),
                                    iconColor: FlutterFlowTheme.of(context)
                                        .primaryText,
                                    iconSize: 18.0,
                                    elevation: 0.0,
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  chipSpacing: 8.0,
                                  rowSpacing: 8.0,
                                  multiselect: false,
                                  alignment: WrapAlignment.start,
                                  controller:
                                      _model.walletTypeValueController ??=
                                          FormFieldController<List<String>>(
                                    [],
                                  ),
                                  wrapped: true,
                                ),
                            ].divide(SizedBox(height: 20.0)),
                          ),
                        if (_model.questDomainValue == 'Health')
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              FlutterFlowChoiceChips(
                                options: [
                                  ChipData('Get in better shape'),
                                  ChipData('Stop bad habits'),
                                  ChipData('Heal medical problem')
                                ],
                                onChanged: (val) async {
                                  safeSetState(() => _model.healthTypeValue =
                                      val?.firstOrNull);
                                  _model.questType = _model.healthTypeValue;
                                  safeSetState(() {});
                                },
                                selectedChipStyle: ChipStyle(
                                  backgroundColor:
                                      FlutterFlowTheme.of(context).primary,
                                  textStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.readexPro(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        color:
                                            FlutterFlowTheme.of(context).info,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                  iconColor: FlutterFlowTheme.of(context).info,
                                  iconSize: 16.0,
                                  elevation: 0.0,
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                unselectedChipStyle: ChipStyle(
                                  backgroundColor: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  textStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.readexPro(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                  iconColor: FlutterFlowTheme.of(context)
                                      .secondaryText,
                                  iconSize: 16.0,
                                  elevation: 0.0,
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                chipSpacing: 8.0,
                                rowSpacing: 8.0,
                                multiselect: false,
                                alignment: WrapAlignment.start,
                                controller: _model.healthTypeValueController ??=
                                    FormFieldController<List<String>>(
                                  [],
                                ),
                                wrapped: true,
                              ),
                              if (_model.healthTypeValue ==
                                  'Get in better shape')
                                FlutterFlowChoiceChips(
                                  options: [
                                    ChipData('Lose weight'),
                                    ChipData('Gain muscle'),
                                    ChipData('Gain stamina'),
                                    ChipData('Get better at a sport')
                                  ],
                                  onChanged: (val) async {
                                    safeSetState(
                                        () => _model.healthSpecValues1 = val);
                                    _model.questSpecList = [];
                                    safeSetState(() {});
                                    for (int loop1Index = 0;
                                        loop1Index <=
                                            _model.healthSpecValues1!.length;
                                        loop1Index++) {
                                      final currentLoop1Item =
                                          _model.healthSpecValues1![loop1Index];
                                      _model.addToQuestSpecList((_model
                                          .healthSpecValues1!
                                          .elementAtOrNull(loop1Index))!);
                                      safeSetState(() {});
                                    }
                                  },
                                  selectedChipStyle: ChipStyle(
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).primary,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.readexPro(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color:
                                              FlutterFlowTheme.of(context).info,
                                          fontSize: 14.0,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                    iconColor: FlutterFlowTheme.of(context)
                                        .primaryText,
                                    iconSize: 18.0,
                                    elevation: 0.0,
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  unselectedChipStyle: ChipStyle(
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodySmall
                                        .override(
                                          font: GoogleFonts.readexPro(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodySmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodySmall
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
                                          fontSize: 14.0,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodySmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodySmall
                                                  .fontStyle,
                                        ),
                                    iconColor: FlutterFlowTheme.of(context)
                                        .primaryText,
                                    iconSize: 18.0,
                                    elevation: 0.0,
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  chipSpacing: 8.0,
                                  rowSpacing: 8.0,
                                  multiselect: true,
                                  initialized: _model.healthSpecValues1 != null,
                                  alignment: WrapAlignment.start,
                                  controller:
                                      _model.healthSpecValueController1 ??=
                                          FormFieldController<List<String>>(
                                    [],
                                  ),
                                  wrapped: true,
                                ),
                              Column(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  if (_model.healthTypeValue ==
                                      'Stop bad habits')
                                    FlutterFlowChoiceChips(
                                      options: [
                                        ChipData('Junk food'),
                                        ChipData('Drinking'),
                                        ChipData('Smoking'),
                                        ChipData('Drugs')
                                      ],
                                      onChanged: (val) async {
                                        safeSetState(() =>
                                            _model.healthSpecValues2 = val);
                                        _model.questSpecList = [];
                                        safeSetState(() {});
                                        for (int loop1Index = 0;
                                            loop1Index <=
                                                _model
                                                    .healthSpecValues2!.length;
                                            loop1Index++) {
                                          final currentLoop1Item = _model
                                              .healthSpecValues2![loop1Index];
                                          _model.addToQuestSpecList((_model
                                              .healthSpecValues2!
                                              .elementAtOrNull(loop1Index))!);
                                          safeSetState(() {});
                                        }
                                      },
                                      selectedChipStyle: ChipStyle(
                                        backgroundColor:
                                            FlutterFlowTheme.of(context)
                                                .primary,
                                        textStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.readexPro(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .info,
                                              fontSize: 14.0,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                        iconColor: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        iconSize: 18.0,
                                        elevation: 0.0,
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                      ),
                                      unselectedChipStyle: ChipStyle(
                                        backgroundColor:
                                            FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                        textStyle: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .override(
                                              font: GoogleFonts.readexPro(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              fontSize: 14.0,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .fontStyle,
                                            ),
                                        iconColor: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        iconSize: 18.0,
                                        elevation: 0.0,
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                      ),
                                      chipSpacing: 8.0,
                                      rowSpacing: 8.0,
                                      multiselect: true,
                                      initialized:
                                          _model.healthSpecValues2 != null,
                                      alignment: WrapAlignment.start,
                                      controller:
                                          _model.healthSpecValueController2 ??=
                                              FormFieldController<List<String>>(
                                        [],
                                      ),
                                      wrapped: true,
                                    ),
                                ].divide(SizedBox(height: 20.0)),
                              ),
                              Column(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Container(
                                    width: double.infinity,
                                    child: TextFormField(
                                      controller: _model
                                          .healthMedicalProblemTextController,
                                      focusNode:
                                          _model.healthMedicalProblemFocusNode,
                                      autofocus: false,
                                      enabled: true,
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        isDense: true,
                                        labelStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.readexPro(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                        hintText: 'Type in medical problem',
                                        hintStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.readexPro(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0x00000000),
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0x00000000),
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .error,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .error,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        filled: true,
                                        fillColor: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.readexPro(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                      cursorColor: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      enableInteractiveSelection: true,
                                      validator: _model
                                          .healthMedicalProblemTextControllerValidator
                                          .asValidator(context),
                                    ),
                                  ),
                                ].divide(SizedBox(height: 20.0)),
                              ),
                            ].divide(SizedBox(height: 20.0)),
                          ),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Link quest to app data (optional)',
                                  style: FlutterFlowTheme.of(context).titleSmall,
                                ),
                                SizedBox(height: 10.0),
                                if (_model.questDomainValue == 'Identity')
                                  FutureBuilder<List<CardRecord>>(
                                    future: _idDocumentFuture ??= Future.wait(
                                      (currentUserDocument?.idDocument?.toList() ??
                                              <DocumentReference>[])
                                          .map(CardRecord.getDocumentOnce),
                                    ),
                                    builder: (context, snapshot) {
                                      final options = snapshot.data ?? const <CardRecord>[];
                                      return DropdownButtonFormField<String>(
                                        value: _linkedIdDocumentRef?.path ?? '',
                                        decoration: InputDecoration(
                                          labelText: 'ID document',
                                        ),
                                        items: [
                                          const DropdownMenuItem(
                                            value: '',
                                            child: Text('None'),
                                          ),
                                          ...options.map(
                                            (doc) => DropdownMenuItem(
                                              value: doc.reference.path,
                                              child: Text(
                                                doc.name.isNotEmpty
                                                    ? doc.name
                                                    : (doc.cardId.isNotEmpty
                                                        ? doc.cardId
                                                        : doc.reference.id),
                                              ),
                                            ),
                                          ),
                                          const DropdownMenuItem(
                                            value: '__add_new__',
                                            child: Text('+ Add new document'),
                                          ),
                                        ],
                                        onChanged: (value) async {
                                          if (value == '__add_new__') {
                                            await context.pushNamed(
                                                IdentityFormWidget.routeName);
                                            if (!mounted) return;
                                            safeSetState(() {
                                              _idDocumentFuture = Future.wait(
                                                (currentUserDocument
                                                            ?.idDocument
                                                            ?.toList() ??
                                                        <DocumentReference>[])
                                                    .map(CardRecord.getDocumentOnce),
                                              );
                                            });
                                            return;
                                          }
                                          safeSetState(() {
                                            _linkedIdDocumentRef =
                                                (value == null || value.isEmpty)
                                                    ? null
                                                    : FirebaseFirestore.instance
                                                        .doc(value);
                                          });
                                        },
                                      );
                                    },
                                  ),
                                if (_model.questDomainValue == 'Residence' &&
                                    _model.residenceTypeValue !=
                                        'Enhance Current Residence')
                                  StreamBuilder<List<ResidenceRecord>>(
                                    stream: queryResidenceRecord(),
                                    builder: (context, snapshot) {
                                      final userResidencePaths =
                                          (currentUserDocument?.residences
                                                      ?.toList() ??
                                                  [])
                                              .map((e) => e.path)
                                              .toSet();
                                      final options = (snapshot.data ?? [])
                                          .where((r) =>
                                              userResidencePaths.isEmpty ||
                                              userResidencePaths
                                                  .contains(r.reference.path))
                                          .toList();
                                      return DropdownButtonFormField<String>(
                                        value: _linkedResidenceRef?.path ?? '',
                                        decoration: InputDecoration(
                                          labelText: 'Residence',
                                        ),
                                        items: [
                                          const DropdownMenuItem(
                                            value: '',
                                            child: Text('None'),
                                          ),
                                          ...options.map(
                                            (r) => DropdownMenuItem(
                                              value: r.reference.path,
                                              child: Text(
                                                r.residenceTitle.isNotEmpty
                                                    ? r.residenceTitle
                                                    : r.reference.id,
                                              ),
                                            ),
                                          ),
                                        ],
                                        onChanged: (value) {
                                          safeSetState(() {
                                            _linkedResidenceRef = (value == null ||
                                                    value.isEmpty)
                                                ? null
                                                : FirebaseFirestore.instance
                                                    .doc(value);
                                          });
                                        },
                                      );
                                    },
                                  ),
                                if (_model.questDomainValue == 'Wallet')
                                  ...[
                                    if (currentUserDocument?.wallet != null)
                                      StreamBuilder<List<AccountsRecord>>(
                                        stream: queryAccountsRecord(),
                                        builder: (context, snapshot) {
                                          final options = snapshot.data ?? [];
                                          return DropdownButtonFormField<String>(
                                            value: _linkedAccountRef?.path ?? '',
                                            decoration: InputDecoration(
                                              labelText: 'Account',
                                            ),
                                            items: [
                                              const DropdownMenuItem(
                                                value: '',
                                                child: Text('None'),
                                              ),
                                              ...options.map(
                                                (a) => DropdownMenuItem(
                                                  value: a.reference.path,
                                                  child: Text(
                                                    a.name.isNotEmpty
                                                        ? a.name
                                                        : a.reference.id,
                                                  ),
                                                ),
                                              ),
                                            ],
                                            onChanged: (value) {
                                              safeSetState(() {
                                                _linkedAccountRef = (value == null ||
                                                        value.isEmpty)
                                                    ? null
                                                    : FirebaseFirestore.instance
                                                        .doc(value);
                                                _linkedRecurringTransactionRef = null;
                                                _linkedTransactionRef = null;
                                              });
                                            },
                                          );
                                        },
                                      ),
                                    SizedBox(height: 10.0),
                                    if (currentUserDocument?.wallet != null)
                                      StreamBuilder<List<RecurringTransactionRecord>>(
                                        stream: queryRecurringTransactionRecord(
                                          parent: currentUserDocument!.wallet,
                                        ),
                                        builder: (context, snapshot) {
                                          var options = snapshot.data ?? [];
                                          if (_linkedAccountRef != null) {
                                            options = options
                                                .where((rt) =>
                                                    rt.hasAccount() &&
                                                    rt.account?.path ==
                                                        _linkedAccountRef!.path)
                                                .toList();
                                          }
                                          return DropdownButtonFormField<String>(
                                            value: _linkedRecurringTransactionRef
                                                    ?.path ??
                                                '',
                                            decoration: InputDecoration(
                                              labelText: 'Recurring transaction',
                                            ),
                                            items: [
                                              const DropdownMenuItem(
                                                value: '',
                                                child: Text('None'),
                                              ),
                                              ...options.map(
                                                (rt) => DropdownMenuItem(
                                                  value: rt.reference.path,
                                                  child: Text(
                                                    rt.name.isNotEmpty
                                                        ? rt.name
                                                        : rt.reference.id,
                                                  ),
                                                ),
                                              ),
                                            ],
                                            onChanged: (value) {
                                              safeSetState(() {
                                                _linkedRecurringTransactionRef =
                                                    (value == null || value.isEmpty)
                                                        ? null
                                                        : FirebaseFirestore.instance
                                                            .doc(value);
                                              });
                                            },
                                          );
                                        },
                                      ),
                                  ],
                                if (_model.questDomainValue == 'Other')
                                  StreamBuilder<List<ActivitiesRecord>>(
                                    stream: queryActivitiesRecord(),
                                    builder: (context, snapshot) {
                                      final userActivityPaths =
                                          (currentUserDocument?.activities
                                                      ?.toList() ??
                                                  [])
                                              .map((e) => e.path)
                                              .toSet();
                                      final options = (snapshot.data ?? [])
                                          .where((a) =>
                                              userActivityPaths.isEmpty ||
                                              userActivityPaths
                                                  .contains(a.reference.path))
                                          .toList();
                                      return DropdownButtonFormField<String>(
                                        value: _linkedActivityRef?.path ?? '',
                                        decoration: InputDecoration(
                                          labelText: 'Activity',
                                        ),
                                        items: [
                                          const DropdownMenuItem(
                                            value: '',
                                            child: Text('None'),
                                          ),
                                          ...options.map(
                                            (a) => DropdownMenuItem(
                                              value: a.reference.path,
                                              child: Text(
                                                a.activityName.isNotEmpty
                                                    ? a.activityName
                                                    : a.reference.id,
                                              ),
                                            ),
                                          ),
                                          const DropdownMenuItem(
                                            value: '__create_new__',
                                            child: Text('+ Create new activity'),
                                          ),
                                        ],
                                        onChanged: (value) async {
                                          if (value == '__create_new__') {
                                            final result = await Navigator.push<DocumentReference>(
                                              context,
                                              MaterialPageRoute(
                                                builder: (_) => const ActivityFormWidget(
                                                  returnResult: true,
                                                ),
                                              ),
                                            );
                                            safeSetState(() {
                                              _linkedActivityRef = result;
                                            });
                                            return;
                                          }
                                          safeSetState(() {
                                            _linkedActivityRef = (value == null ||
                                                    value.isEmpty)
                                                ? null
                                                : FirebaseFirestore.instance
                                                    .doc(value);
                                          });
                                        },
                                      );
                                    },
                                  ),
                                if (_model.questDomainValue == null ||
                                    _model.questDomainValue!.isEmpty)
                                  Text(
                                    'Select a domain first to link app data.',
                                    style: FlutterFlowTheme.of(context).bodySmall.override(
                                      font: GoogleFonts.readexPro(),
                                      color: FlutterFlowTheme.of(context).secondaryText,
                                    ),
                                  ),
                                if (_model.questDomainValue == 'Vacation')
                                  Text(
                                    'No linkable app data for this domain.',
                                    style: FlutterFlowTheme.of(context).bodySmall.override(
                                      font: GoogleFonts.readexPro(),
                                      color: FlutterFlowTheme.of(context).secondaryText,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            FFButtonWidget(
                              onPressed: () async {
                                context.safePop();
                              },
                              text: 'Cancel',
                              options: FFButtonOptions(
                                width: 120.0,
                                height: 44.0,
                                padding: EdgeInsets.all(8.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                color: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                textStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      font: GoogleFonts.readexPro(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                elevation: 0.0,
                                borderSide: BorderSide(
                                  color: FlutterFlowTheme.of(context).alternate,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                            ),
                            FFButtonWidget(
                              onPressed: () async {
                                if (_model.professionTypeValue == 'Start new activity' &&
                                    _linkedActivityRef == null) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Create the activity first before creating the quest.',
                                      ),
                                    ),
                                  );
                                  return;
                                }
                                _model.questSpecifications = null;
                                safeSetState(() {});
                                for (int loop1Index = 0;
                                    loop1Index <= _model.questSpecList.length;
                                    loop1Index++) {
                                  final currentLoop1Item =
                                      _model.questSpecList[loop1Index];
                                  _model.questSpecifications = _model
                                      .questSpecList
                                      .elementAtOrNull(loop1Index);
                                  safeSetState(() {});
                                }
                                var confirmDialogResponse =
                                    await showDialog<bool>(
                                          context: context,
                                          builder: (alertDialogContext) {
                                            return AlertDialog(
                                              title: Text('Create Quest ?'),
                                              content: Text(
                                                  'Domain : ${_model.questDomain}Type : ${_model.questType}Target : ${_model.questTarget}Specs : ${_model.questSpecifications}'),
                                              actions: [
                                                TextButton(
                                                  onPressed: () =>
                                                      Navigator.pop(
                                                          alertDialogContext,
                                                          false),
                                                  child: Text('Cancel'),
                                                ),
                                                TextButton(
                                                  onPressed: () =>
                                                      Navigator.pop(
                                                          alertDialogContext,
                                                          true),
                                                  child: Text('Confirm'),
                                                ),
                                              ],
                                            );
                                          },
                                        ) ??
                                        false;

                                var questRecordReference =
                                    QuestRecord.collection.doc();
                                await questRecordReference.set({
                                  ...createQuestRecordData(
                                    domain: _model.questDomain,
                                    type: _model.questType,
                                    target: _model.questTarget,
                                    name:
                                        '${_model.questType} : ${_model.questTarget}',
                                    state: 'Draft',
                                    linkedResidence:
                                        _linkedResidenceRef ?? _model.linkedResidence,
                                    linkedProfession: _model.linkedProfession,
                                    linkedActivity: _linkedActivityRef,
                                    linkedAccount: _linkedAccountRef,
                                    linkedRecurringTransaction:
                                        _linkedRecurringTransactionRef,
                                    linkedTransaction: _linkedTransactionRef,
                                    linkedIdDocument: _linkedIdDocumentRef,
                                  ),
                                  ...mapToFirestore(
                                    {
                                      'specs': _model.questSpecList,
                                    },
                                  ),
                                });
                                _model.createdquest =
                                    QuestRecord.getDocumentFromData({
                                  ...createQuestRecordData(
                                    domain: _model.questDomain,
                                    type: _model.questType,
                                    target: _model.questTarget,
                                    name:
                                        '${_model.questType} : ${_model.questTarget}',
                                    state: 'Draft',
                                    linkedResidence:
                                        _linkedResidenceRef ?? _model.linkedResidence,
                                    linkedProfession: _model.linkedProfession,
                                    linkedActivity: _linkedActivityRef,
                                    linkedAccount: _linkedAccountRef,
                                    linkedRecurringTransaction:
                                        _linkedRecurringTransactionRef,
                                    linkedTransaction: _linkedTransactionRef,
                                    linkedIdDocument: _linkedIdDocumentRef,
                                  ),
                                  ...mapToFirestore(
                                    {
                                      'specs': _model.questSpecList,
                                    },
                                  ),
                                }, questRecordReference);

                                context.pushNamed(
                                  QuestCardWidget.routeName,
                                  queryParameters: {
                                    'currentQuest': serializeParam(
                                      _model.createdquest?.reference,
                                      ParamType.DocumentReference,
                                    ),
                                  }.withoutNulls,
                                );

                                safeSetState(() {});
                              },
                              text: 'Next',
                              options: FFButtonOptions(
                                width: 180.0,
                                height: 44.0,
                                padding: EdgeInsets.all(8.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                color: FlutterFlowTheme.of(context).primary,
                                textStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      font: GoogleFonts.readexPro(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context).info,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                elevation: 0.0,
                                borderSide: BorderSide(
                                  color: Colors.transparent,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                            ),
                          ].divide(SizedBox(width: 12.0)),
                        ),
                      ].divide(SizedBox(height: 16.0)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
