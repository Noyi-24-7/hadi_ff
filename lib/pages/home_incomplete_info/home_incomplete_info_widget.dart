import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/components/side_menu/side_menu_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'home_incomplete_info_model.dart';
export 'home_incomplete_info_model.dart';

/// This page is the page that shows only if the user hasn't finished
/// providing all his information, so they're meant to see the card showing
/// what they have left and the update button leading to the screen they need
/// to go to fill in the necessary information.
///
/// When all of this is completed, the page loads and checks if the onboarding
/// is complete, then navigate to the actual Main Home screen.
class HomeIncompleteInfoWidget extends StatefulWidget {
  const HomeIncompleteInfoWidget({super.key});

  static String routeName = 'Home_IncompleteInfo';
  static String routePath = '/homeIncompleteInfo';

  @override
  State<HomeIncompleteInfoWidget> createState() =>
      _HomeIncompleteInfoWidgetState();
}

class _HomeIncompleteInfoWidgetState extends State<HomeIncompleteInfoWidget> {
  late HomeIncompleteInfoModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomeIncompleteInfoModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.qryMyStore = await StoresTable().queryRows(
        queryFn: (q) => q.eqOrNull(
          'owner_id',
          currentUserUid,
        ),
      );
      FFAppState().onboardingcomplete =
          _model.qryMyStore!.elementAtOrNull(0)!.onboardingComplete;
      safeSetState(() {});
      if (FFAppState().onboardingcomplete == true) {
        context.pushNamed(HomeMainWidget.routeName);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Finish setup tasks first',
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'General Sans',
                    color: FlutterFlowTheme.of(context).primaryText,
                    letterSpacing: 0.0,
                  ),
            ),
            duration: Duration(milliseconds: 4000),
            backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return FutureBuilder<List<StoresRow>>(
      future: StoresTable().querySingleRow(
        queryFn: (q) => q.eqOrNull(
          'owner_id',
          currentUserUid,
        ),
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            body: Center(
              child: SizedBox(
                width: 50.0,
                height: 50.0,
                child: SpinKitWanderingCubes(
                  color: FlutterFlowTheme.of(context).primary,
                  size: 50.0,
                ),
              ),
            ),
          );
        }
        List<StoresRow> homeIncompleteInfoStoresRowList = snapshot.data!;

        final homeIncompleteInfoStoresRow =
            homeIncompleteInfoStoresRowList.isNotEmpty
                ? homeIncompleteInfoStoresRowList.first
                : null;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            drawer: Drawer(
              elevation: 16.0,
              child: wrapWithModel(
                model: _model.sideMenuModel,
                updateCallback: () => safeSetState(() {}),
                child: SideMenuWidget(),
              ),
            ),
            body: SafeArea(
              top: true,
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Divider(
                          height: 1.0,
                          thickness: 1.0,
                          color: Color(0xFFEAEDED),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              20.0, 16.0, 20.0, 16.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              // A clickable row that's supposed to activate the "Side_Menu" component that would be used to navigate to some other pages by the user.
                              Expanded(
                                child: InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    scaffoldKey.currentState!.openDrawer();
                                  },
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Icon(
                                        Icons.menu,
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        size: 24.0,
                                      ),
                                      Text(
                                        'Menu',
                                        style: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .override(
                                              fontFamily: 'General Sans',
                                              color: Color(0xFF1C2626),
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                    ].divide(SizedBox(width: 8.0)),
                                  ),
                                ),
                              ),

                              // Row containing the user's business name and their pfp or placeholder with the initial/letter avatar.
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  // name
                                  Text(
                                    valueOrDefault<String>(
                                      homeIncompleteInfoStoresRow?.name,
                                      'Northing Official',
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyLarge
                                        .override(
                                          fontFamily: 'General Sans',
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w300,
                                        ),
                                  ),
                                  Container(
                                    width: 24.0,
                                    height: 24.0,
                                    decoration: BoxDecoration(
                                      color: Color(0xFFF5CA86),
                                      borderRadius: BorderRadius.circular(24.0),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        // Placeholder with the initial/letter avatar.
                                        Text(
                                          functions.getInitials(
                                              homeIncompleteInfoStoresRow!
                                                  .name!),
                                          style: FlutterFlowTheme.of(context)
                                              .bodySmall
                                              .override(
                                                fontFamily: 'General Sans',
                                                fontSize: 10.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ].divide(SizedBox(width: 8.0)),
                              ),
                            ],
                          ),
                        ),
                        Divider(
                          height: 1.0,
                          thickness: 1.0,
                          color: Color(0xFFEAEDED),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(24.0),
                    ),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(12.0, 6.0, 12.0, 6.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          FaIcon(
                            FontAwesomeIcons.bell,
                            color: Color(0xFF6B6B6B),
                            size: 16.0,
                          ),
                          Text(
                            'No new notifications',
                            style: FlutterFlowTheme.of(context)
                                .labelMedium
                                .override(
                                  fontFamily: 'General Sans',
                                  color: Color(0xFF6B6B6B),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ].divide(SizedBox(width: 5.0)),
                      ),
                    ),
                  ),

                  // This is the card that contains the things that the user needs to do/complete, so when they click the Update button, they're taken to the required page for them to complete, after they complete it, the card updates with the next required task.
                  if (homeIncompleteInfoStoresRow.onboardingComplete == false)
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20.0),
                          border: Border.all(
                            color: Color(0xFFEAEDED),
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 16.0, 0.0, 16.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    20.0, 0.0, 0.0, 0.0),
                                child: Text(
                                  'Just a few more things to go',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyLarge
                                      .override(
                                        fontFamily: 'General Sans',
                                        color: Color(0xFF49455F),
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    14.0, 0.0, 16.0, 0.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          if (homeIncompleteInfoStoresRow
                                                  .businessInfoComplete ==
                                              false)
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Theme(
                                                  data: ThemeData(
                                                    checkboxTheme:
                                                        CheckboxThemeData(
                                                      visualDensity:
                                                          VisualDensity.compact,
                                                      materialTapTargetSize:
                                                          MaterialTapTargetSize
                                                              .shrinkWrap,
                                                      shape: CircleBorder(),
                                                    ),
                                                    unselectedWidgetColor:
                                                        Color(0xFFD2D4D4),
                                                  ),
                                                  child: Checkbox(
                                                    value: _model
                                                            .checkboxValue1 ??=
                                                        homeIncompleteInfoStoresRow
                                                                .businessInfoComplete ==
                                                            true,
                                                    onChanged:
                                                        (newValue) async {
                                                      safeSetState(() => _model
                                                              .checkboxValue1 =
                                                          newValue!);
                                                    },
                                                    side: (Color(0xFFD2D4D4) !=
                                                            null)
                                                        ? BorderSide(
                                                            width: 2,
                                                            color: Color(
                                                                0xFFD2D4D4),
                                                          )
                                                        : null,
                                                    activeColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .primary,
                                                    checkColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .info,
                                                  ),
                                                ),
                                                Text(
                                                  'Business Name & Info',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'General Sans',
                                                        letterSpacing: 0.0,
                                                        lineHeight: 1.14,
                                                      ),
                                                ),
                                              ].divide(SizedBox(width: 2.0)),
                                            ),
                                          if (homeIncompleteInfoStoresRow
                                                  .bankComplete ==
                                              false)
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Theme(
                                                  data: ThemeData(
                                                    checkboxTheme:
                                                        CheckboxThemeData(
                                                      visualDensity:
                                                          VisualDensity.compact,
                                                      materialTapTargetSize:
                                                          MaterialTapTargetSize
                                                              .shrinkWrap,
                                                      shape: CircleBorder(),
                                                    ),
                                                    unselectedWidgetColor:
                                                        Color(0xFFD2D4D4),
                                                  ),
                                                  child: Checkbox(
                                                    value: _model
                                                            .checkboxValue2 ??=
                                                        homeIncompleteInfoStoresRow
                                                                .bankComplete ==
                                                            true,
                                                    onChanged:
                                                        (newValue) async {
                                                      safeSetState(() => _model
                                                              .checkboxValue2 =
                                                          newValue!);
                                                    },
                                                    side: (Color(0xFFD2D4D4) !=
                                                            null)
                                                        ? BorderSide(
                                                            width: 2,
                                                            color: Color(
                                                                0xFFD2D4D4),
                                                          )
                                                        : null,
                                                    activeColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .primary,
                                                    checkColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .info,
                                                  ),
                                                ),
                                                Text(
                                                  'Your account number',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'General Sans',
                                                        letterSpacing: 0.0,
                                                        lineHeight: 1.14,
                                                      ),
                                                ),
                                              ].divide(SizedBox(width: 2.0)),
                                            ),
                                          if (homeIncompleteInfoStoresRow
                                                  .pickupAddressComplete ==
                                              false)
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Theme(
                                                  data: ThemeData(
                                                    checkboxTheme:
                                                        CheckboxThemeData(
                                                      visualDensity:
                                                          VisualDensity.compact,
                                                      materialTapTargetSize:
                                                          MaterialTapTargetSize
                                                              .shrinkWrap,
                                                      shape: CircleBorder(),
                                                    ),
                                                    unselectedWidgetColor:
                                                        Color(0xFFD2D4D4),
                                                  ),
                                                  child: Checkbox(
                                                    value: _model
                                                            .checkboxValue3 ??=
                                                        homeIncompleteInfoStoresRow
                                                                .pickupAddressComplete ==
                                                            true,
                                                    onChanged:
                                                        (newValue) async {
                                                      safeSetState(() => _model
                                                              .checkboxValue3 =
                                                          newValue!);
                                                    },
                                                    side: (Color(0xFFD2D4D4) !=
                                                            null)
                                                        ? BorderSide(
                                                            width: 2,
                                                            color: Color(
                                                                0xFFD2D4D4),
                                                          )
                                                        : null,
                                                    activeColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .primary,
                                                    checkColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .info,
                                                  ),
                                                ),
                                                Text(
                                                  'Set pickup address',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'General Sans',
                                                        letterSpacing: 0.0,
                                                        lineHeight: 1.14,
                                                      ),
                                                ),
                                              ].divide(SizedBox(width: 2.0)),
                                            ),
                                          if (homeIncompleteInfoStoresRow
                                                  .storefrontSetupComplete ==
                                              false)
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Theme(
                                                  data: ThemeData(
                                                    checkboxTheme:
                                                        CheckboxThemeData(
                                                      visualDensity:
                                                          VisualDensity.compact,
                                                      materialTapTargetSize:
                                                          MaterialTapTargetSize
                                                              .shrinkWrap,
                                                      shape: CircleBorder(),
                                                    ),
                                                    unselectedWidgetColor:
                                                        Color(0xFFD2D4D4),
                                                  ),
                                                  child: Checkbox(
                                                    value: _model
                                                            .checkboxValue4 ??=
                                                        homeIncompleteInfoStoresRow
                                                                .storefrontSetupComplete ==
                                                            true,
                                                    onChanged:
                                                        (newValue) async {
                                                      safeSetState(() => _model
                                                              .checkboxValue4 =
                                                          newValue!);
                                                    },
                                                    side: (Color(0xFFD2D4D4) !=
                                                            null)
                                                        ? BorderSide(
                                                            width: 2,
                                                            color: Color(
                                                                0xFFD2D4D4),
                                                          )
                                                        : null,
                                                    activeColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .primary,
                                                    checkColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .info,
                                                  ),
                                                ),
                                                Text(
                                                  'Setup store front',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'General Sans',
                                                        letterSpacing: 0.0,
                                                        lineHeight: 1.14,
                                                      ),
                                                ),
                                              ].divide(SizedBox(width: 2.0)),
                                            ),
                                        ],
                                      ),
                                    ),

                                    // Button to update to take them through their onbording, and would navigate them to the necessary screen for that time.
                                    FFButtonWidget(
                                      onPressed: () async {
                                        if (homeIncompleteInfoStoresRow
                                                .businessInfoComplete ==
                                            false) {
                                          context.pushNamed(
                                              UpdateBusinessInfoPageWidget
                                                  .routeName);

                                          return;
                                        } else {
                                          if (homeIncompleteInfoStoresRow
                                                  .bankComplete ==
                                              false) {
                                            context.pushNamed(
                                                AddBankAccountPageWidget
                                                    .routeName);

                                            return;
                                          } else {
                                            if (homeIncompleteInfoStoresRow
                                                    .pickupAddressComplete ==
                                                false) {
                                              context.pushNamed(
                                                  AddPickupAddressPageWidget
                                                      .routeName);

                                              return;
                                            } else {
                                              if (homeIncompleteInfoStoresRow
                                                      .storefrontSetupComplete ==
                                                  false) {
                                                context.pushNamed(
                                                    HomeMainWidget.routeName);

                                                return;
                                              }
                                            }
                                          }
                                        }
                                      },
                                      text: 'Update',
                                      options: FFButtonOptions(
                                        height: 40.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 12.0, 16.0, 12.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .tertiary,
                                        textStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              fontFamily: 'General Sans',
                                              color: Colors.white,
                                              letterSpacing: 0.0,
                                              lineHeight: 1.142,
                                            ),
                                        elevation: 0.0,
                                        borderRadius:
                                            BorderRadius.circular(24.0),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ].divide(SizedBox(height: 20.0)),
                          ),
                        ),
                      ),
                    ),

                  // This button is just here to test out some navigation or action and see if it works, it's not a part of the UI and is supposed to be removed at the end.
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 300.0, 0.0, 0.0),
                    child: FFButtonWidget(
                      onPressed: () async {
                        context.pushNamed(DeliveryonlyPageWidget.routeName);
                      },
                      text: 'Debug button to logout anytime\n',
                      options: FFButtonOptions(
                        height: 40.0,
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 12.0, 16.0, 12.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: Colors.black,
                        textStyle:
                            FlutterFlowTheme.of(context).labelMedium.override(
                                  fontFamily: 'General Sans',
                                  color: Colors.white,
                                  letterSpacing: 0.0,
                                  lineHeight: 1.142,
                                ),
                        elevation: 0.0,
                        borderRadius: BorderRadius.circular(24.0),
                      ),
                    ),
                  ),
                ].divide(SizedBox(height: 16.0)),
              ),
            ),
          ),
        );
      },
    );
  }
}
