import '/components/button6_widget.dart';
import '/components/navigation_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'financials_page_widget.dart' show FinancialsPageWidget;
import 'package:flutter/material.dart';

class FinancialsPageModel extends FlutterFlowModel<FinancialsPageWidget> {
  ///  Local state fields for this page.

  bool isEditingRent = true;

  ///  State fields for stateful widgets in this page.

  // Model for Button.
  late Button6Model buttonModel1;
  // Model for Button.
  late Button6Model buttonModel2;
  // Model for NavigationBar component.
  late NavigationBarModel navigationBarModel;

  @override
  void initState(BuildContext context) {
    buttonModel1 = createModel(context, () => Button6Model());
    buttonModel2 = createModel(context, () => Button6Model());
    navigationBarModel = createModel(context, () => NavigationBarModel());
  }

  @override
  void dispose() {
    buttonModel1.dispose();
    buttonModel2.dispose();
    navigationBarModel.dispose();
  }
}
