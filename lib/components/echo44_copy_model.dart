import '/components/echo66_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'echo44_copy_widget.dart' show Echo44CopyWidget;
import 'package:flutter/material.dart';

class Echo44CopyModel extends FlutterFlowModel<Echo44CopyWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for echo66 component.
  late Echo66Model echo66Model;

  @override
  void initState(BuildContext context) {
    echo66Model = createModel(context, () => Echo66Model());
  }

  @override
  void dispose() {
    echo66Model.dispose();
  }
}
