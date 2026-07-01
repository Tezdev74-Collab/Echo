import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'vocalrecu_widget.dart' show VocalrecuWidget;
import 'package:flutter/material.dart';

class VocalrecuModel extends FlutterFlowModel<VocalrecuWidget> {
  ///  Local state fields for this page.

  String selectedfeeling = ' none';

  ///  State fields for stateful widgets in this page.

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
