import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'make_or_join_room_widget.dart' show MakeOrJoinRoomWidget;
import 'package:flutter/material.dart';

class MakeOrJoinRoomModel extends FlutterFlowModel<MakeOrJoinRoomWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  RoomsRecord? newRoom;
  // State field(s) for joinCodeField widget.
  FocusNode? joinCodeFieldFocusNode;
  TextEditingController? joinCodeFieldTextController;
  String? Function(BuildContext, String?)? joinCodeFieldTextControllerValidator;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  RoomsRecord? matchedRoom;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    joinCodeFieldFocusNode?.dispose();
    joinCodeFieldTextController?.dispose();
  }
}
