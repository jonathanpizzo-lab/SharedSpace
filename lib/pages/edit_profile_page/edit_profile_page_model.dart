import '/components/navigation_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'edit_profile_page_widget.dart' show EditProfilePageWidget;
import 'package:flutter/material.dart';

class EditProfilePageModel extends FlutterFlowModel<EditProfilePageWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  bool isDataUploading_editProfilePictureUpload = false;
  FFUploadedFile uploadedLocalFile_editProfilePictureUpload =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_editProfilePictureUpload = '';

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
  // Model for NavigationBar component.
  late NavigationBarModel navigationBarModel;

  @override
  void initState(BuildContext context) {
    fullNameFieldTextControllerValidator =
        _fullNameFieldTextControllerValidator;
    navigationBarModel = createModel(context, () => NavigationBarModel());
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

    navigationBarModel.dispose();
  }
}
