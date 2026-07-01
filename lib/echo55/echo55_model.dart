import '/components/echo44_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'echo55_widget.dart' show Echo55Widget;
import 'package:flutter/material.dart';

class Echo55Model extends FlutterFlowModel<Echo55Widget> {
  ///  State fields for stateful widgets in this page.

  // Model for echo44 component.
  late Echo44Model echo44Model;

  @override
  void initState(BuildContext context) {
    echo44Model = createModel(context, () => Echo44Model());
  }

  @override
  void dispose() {
    echo44Model.dispose();
  }
}
