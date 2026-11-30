import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'create_profile_page_widget.dart' show CreateProfilePageWidget;
import 'package:flutter/material.dart';

class CreateProfilePageModel extends FlutterFlowModel<CreateProfilePageWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  bool isDataUploading_profilePictureUpload = false;
  FFUploadedFile uploadedLocalFile_profilePictureUpload =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_profilePictureUpload = '';

  // State field(s) for FullNameField widget.
  FocusNode? fullNameFieldFocusNode;
  TextEditingController? fullNameFieldTextController;
  String? Function(BuildContext, String?)? fullNameFieldTextControllerValidator;
  String? _fullNameFieldTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Please enter your full name';
    }

    if (val.length < 2) {
      return 'Name must be at least 2 characters';
    }

    return null;
  }

  // State field(s) for AgeField widget.
  FocusNode? ageFieldFocusNode;
  TextEditingController? ageFieldTextController;
  String? Function(BuildContext, String?)? ageFieldTextControllerValidator;
  // State field(s) for GenderDropdown widget.
  String? genderDropdownValue;
  FormFieldController<String>? genderDropdownValueController;
  // State field(s) for OccupationField widget.
  FocusNode? occupationFieldFocusNode;
  TextEditingController? occupationFieldTextController;
  String? Function(BuildContext, String?)?
      occupationFieldTextControllerValidator;
  // State field(s) for BioField widget.
  FocusNode? bioFieldFocusNode;
  TextEditingController? bioFieldTextController;
  String? Function(BuildContext, String?)? bioFieldTextControllerValidator;
  // State field(s) for EarlyBirdSwitch widget.
  bool? earlyBirdSwitchValue;
  // State field(s) for PetFriendlySwitch widget.
  bool? petFriendlySwitchValue;
  // State field(s) for NonSmokerSwitch widget.
  bool? nonSmokerSwitchValue;
  // State field(s) for FrequentGuestSwitch widget.
  bool? frequentGuestSwitchValue;

  @override
  void initState(BuildContext context) {
    fullNameFieldTextControllerValidator =
        _fullNameFieldTextControllerValidator;
  }

  @override
  void dispose() {
    fullNameFieldFocusNode?.dispose();
    fullNameFieldTextController?.dispose();

    ageFieldFocusNode?.dispose();
    ageFieldTextController?.dispose();

    occupationFieldFocusNode?.dispose();
    occupationFieldTextController?.dispose();

    bioFieldFocusNode?.dispose();
    bioFieldTextController?.dispose();
  }
}
