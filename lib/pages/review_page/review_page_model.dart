import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'review_page_widget.dart' show ReviewPageWidget;
import 'package:flutter/material.dart';

class ReviewPageModel extends FlutterFlowModel<ReviewPageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for SatisfactionRating widget.
  double? satisfactionRatingValue;
  // State field(s) for FeedbackOptions widget.
  FormFieldController<String>? feedbackOptionsValueController;
  // State field(s) for NPSRating widget.
  double? nPSRatingValue;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}

  /// Additional helper methods.
  String? get feedbackOptionsValue => feedbackOptionsValueController?.value;
}
