import '/components/barre3_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'recevoir_widget.dart' show RecevoirWidget;
import 'package:flutter/material.dart';

class RecevoirModel extends FlutterFlowModel<RecevoirWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Model for barre3 component.
  late Barre3Model barre3Model;

  @override
  void initState(BuildContext context) {
    barre3Model = createModel(context, () => Barre3Model());
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    barre3Model.dispose();
  }
}
