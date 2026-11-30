import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'login_page_widget.dart' show LoginPageWidget;
import 'package:flutter/material.dart';

class LoginPageModel extends FlutterFlowModel<LoginPageWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey2 = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // State field(s) for EmailAddress_Login widget.
  FocusNode? emailAddressLoginFocusNode;
  TextEditingController? emailAddressLoginTextController;
  String? Function(BuildContext, String?)?
      emailAddressLoginTextControllerValidator;
  String? _emailAddressLoginTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Please enter your email';
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  // State field(s) for Password_Login widget.
  late FocusNode passwordLoginPasswordVisibilityFocusNode;
  FocusNode? passwordLoginFocusNode;
  TextEditingController? passwordLoginTextController;
  late bool passwordLoginVisibility;
  String? Function(BuildContext, String?)? passwordLoginTextControllerValidator;
  String? _passwordLoginTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Please enter your password';
    }

    return null;
  }

  // State field(s) for EmailAddress_SignUp widget.
  FocusNode? emailAddressSignUpFocusNode;
  TextEditingController? emailAddressSignUpTextController;
  String? Function(BuildContext, String?)?
      emailAddressSignUpTextControllerValidator;
  String? _emailAddressSignUpTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Please enter a valid email';
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  // State field(s) for Password_SignUp widget.
  late FocusNode passwordSignUpPasswordVisibilityFocusNode;
  FocusNode? passwordSignUpFocusNode;
  TextEditingController? passwordSignUpTextController;
  late bool passwordSignUpVisibility;
  String? Function(BuildContext, String?)?
      passwordSignUpTextControllerValidator;
  String? _passwordSignUpTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Password is too weak';
    }

    if (val.length < 8) {
      return 'Password is too weak';
    }

    if (!RegExp('.*[0-9].*').hasMatch(val)) {
      return 'Password is too weak';
    }
    return null;
  }

  // State field(s) for Re-enter_Pass widget.
  late FocusNode reEnterPassPasswordVisibilityFocusNode;
  FocusNode? reEnterPassFocusNode;
  TextEditingController? reEnterPassTextController;
  late bool reEnterPassVisibility;
  String? Function(BuildContext, String?)? reEnterPassTextControllerValidator;

  @override
  void initState(BuildContext context) {
    emailAddressLoginTextControllerValidator =
        _emailAddressLoginTextControllerValidator;
    passwordLoginPasswordVisibilityFocusNode = FocusNode();
    passwordLoginVisibility = false;
    passwordLoginTextControllerValidator =
        _passwordLoginTextControllerValidator;
    emailAddressSignUpTextControllerValidator =
        _emailAddressSignUpTextControllerValidator;
    passwordSignUpPasswordVisibilityFocusNode = FocusNode();
    passwordSignUpVisibility = false;
    passwordSignUpTextControllerValidator =
        _passwordSignUpTextControllerValidator;
    reEnterPassPasswordVisibilityFocusNode = FocusNode();
    reEnterPassVisibility = false;
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    emailAddressLoginFocusNode?.dispose();
    emailAddressLoginTextController?.dispose();

    passwordLoginFocusNode?.dispose();
    passwordLoginTextController?.dispose();
    passwordLoginPasswordVisibilityFocusNode.dispose();
    emailAddressSignUpFocusNode?.dispose();
    emailAddressSignUpTextController?.dispose();

    passwordSignUpFocusNode?.dispose();
    passwordSignUpTextController?.dispose();
    passwordSignUpPasswordVisibilityFocusNode.dispose();
    reEnterPassFocusNode?.dispose();
    reEnterPassTextController?.dispose();
    reEnterPassPasswordVisibilityFocusNode.dispose();
  }
}
