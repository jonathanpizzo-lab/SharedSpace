import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'authenticator_check_model.dart';
export 'authenticator_check_model.dart';

class AuthenticatorCheckWidget extends StatefulWidget {
  const AuthenticatorCheckWidget({super.key});

  static String routeName = 'Authenticator_check';
  static String routePath = '/authenticatorCheck';

  @override
  State<AuthenticatorCheckWidget> createState() =>
      _AuthenticatorCheckWidgetState();
}

class _AuthenticatorCheckWidgetState extends State<AuthenticatorCheckWidget> {
  late AuthenticatorCheckModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AuthenticatorCheckModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'Authenticator_check'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('AUTHENTICATOR_CHECK_Authenticator_check_');
      logFirebaseEvent('Authenticator_check_backend_call');
      _model.currentUserDoc =
          await UsersRecord.getDocumentOnce(currentUserReference!);
      if (_model.currentUserDoc?.uid != null &&
          _model.currentUserDoc?.uid != '') {
        if (_model.currentUserDoc!.profileSetupSeen) {
          if (_model.currentUserDoc?.roomRef != null) {
            logFirebaseEvent('Authenticator_check_navigate_to');

            context.pushNamed(HomeWelcomeWidget.routeName);
          } else {
            logFirebaseEvent('Authenticator_check_navigate_to');

            context.goNamed(MakeOrJoinRoomWidget.routeName);
          }
        } else {
          logFirebaseEvent('Authenticator_check_navigate_to');

          context.goNamed(
            CreateProfilePageWidget.routeName,
            queryParameters: {
              'profileEntrySource': serializeParam(
                'returning_user',
                ParamType.String,
              ),
            }.withoutNulls,
          );
        }
      } else {
        logFirebaseEvent('Authenticator_check_show_snack_bar');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Unable to load your account. Please try again.',
              style: TextStyle(
                color: FlutterFlowTheme.of(context).primaryText,
              ),
            ),
            duration: Duration(milliseconds: 3000),
            backgroundColor: Color(0xFFFF0007),
          ),
        );
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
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
        backgroundColor: Color(0xFF95E1FA),
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: (FFMainAxisAlignment.center).flutterValue,
              crossAxisAlignment: (FFCrossAxisAlignment.stretch).flutterValue,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  'Loading your space...',
                  textAlign: TextAlign.center,
                  style: FlutterFlowTheme.of(context).headlineLarge.override(
                        font: GoogleFonts.plusJakartaSans(
                          fontWeight: FlutterFlowTheme.of(context)
                              .headlineLarge
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .headlineLarge
                              .fontStyle,
                        ),
                        letterSpacing: 0.0,
                        fontWeight: FlutterFlowTheme.of(context)
                            .headlineLarge
                            .fontWeight,
                        fontStyle: FlutterFlowTheme.of(context)
                            .headlineLarge
                            .fontStyle,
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
