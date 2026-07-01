import '/components/echo66_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'echo44_widget.dart' show Echo44Widget;
import 'package:flutter/material.dart';

class Echo44Model extends FlutterFlowModel<Echo44Widget> {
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
