import '/flutter_flow/flutter_flow_util.dart';
import 'rename_room_sheet_widget.dart' show RenameRoomSheetWidget;
import 'package:flutter/material.dart';

class RenameRoomSheetModel extends FlutterFlowModel<RenameRoomSheetWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
