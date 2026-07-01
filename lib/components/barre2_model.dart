import '/components/barre3_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'barre2_widget.dart' show Barre2Widget;
import 'package:flutter/material.dart';

class Barre2Model extends FlutterFlowModel<Barre2Widget> {
  ///  State fields for stateful widgets in this component.

  // Model for barre3 component.
  late Barre3Model barre3Model;

  @override
  void initState(BuildContext context) {
    barre3Model = createModel(context, () => Barre3Model());
  }

  @override
  void dispose() {
    barre3Model.dispose();
  }
}
