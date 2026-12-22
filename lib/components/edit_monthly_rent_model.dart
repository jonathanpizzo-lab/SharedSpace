import '/flutter_flow/flutter_flow_util.dart';
import 'edit_monthly_rent_widget.dart' show EditMonthlyRentWidget;
import 'package:flutter/material.dart';

class EditMonthlyRentModel extends FlutterFlowModel<EditMonthlyRentWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for monthly_rent_field widget.
  FocusNode? monthlyRentFieldFocusNode;
  TextEditingController? monthlyRentFieldTextController;
  String? Function(BuildContext, String?)?
      monthlyRentFieldTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    monthlyRentFieldFocusNode?.dispose();
    monthlyRentFieldTextController?.dispose();
  }
}
