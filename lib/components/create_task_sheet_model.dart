import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'create_task_sheet_widget.dart' show CreateTaskSheetWidget;
import 'package:flutter/material.dart';

class CreateTaskSheetModel extends FlutterFlowModel<CreateTaskSheetWidget> {
  ///  Local state fields for this component.

  DateTime? selectedDueDate;

  ///  State fields for stateful widgets in this component.

  // State field(s) for taskNameField widget.
  FocusNode? taskNameFieldFocusNode;
  TextEditingController? taskNameFieldTextController;
  String? Function(BuildContext, String?)? taskNameFieldTextControllerValidator;
  // State field(s) for taskDescriptionField widget.
  FocusNode? taskDescriptionFieldFocusNode;
  TextEditingController? taskDescriptionFieldTextController;
  String? Function(BuildContext, String?)?
      taskDescriptionFieldTextControllerValidator;
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  DateTime? datePicked;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  UsersRecord? selectedRoommate;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  RoomsRecord? currentRoom;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    taskNameFieldFocusNode?.dispose();
    taskNameFieldTextController?.dispose();

    taskDescriptionFieldFocusNode?.dispose();
    taskDescriptionFieldTextController?.dispose();
  }
}
