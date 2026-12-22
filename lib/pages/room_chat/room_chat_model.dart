import '/components/navigation_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'room_chat_widget.dart' show RoomChatWidget;
import 'package:flutter/material.dart';

class RoomChatModel extends FlutterFlowModel<RoomChatWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for ListView widget.
  ScrollController? listViewController;
  bool listViewStartAtEndApplied = false;
  // State field(s) for message_field widget.
  FocusNode? messageFieldFocusNode;
  TextEditingController? messageFieldTextController;
  String? Function(BuildContext, String?)? messageFieldTextControllerValidator;
  // Model for NavigationBar component.
  late NavigationBarModel navigationBarModel;

  @override
  void initState(BuildContext context) {
    listViewController = ScrollController();
    navigationBarModel = createModel(context, () => NavigationBarModel());
  }

  @override
  void dispose() {
    listViewController?.dispose();
    messageFieldFocusNode?.dispose();
    messageFieldTextController?.dispose();

    navigationBarModel.dispose();
  }
}
