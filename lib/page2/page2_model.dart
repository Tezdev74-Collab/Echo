import '/components/echo66_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'page2_widget.dart' show Page2Widget;
import 'package:flutter/material.dart';

class Page2Model extends FlutterFlowModel<Page2Widget> {
  ///  State fields for stateful widgets in this page.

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
