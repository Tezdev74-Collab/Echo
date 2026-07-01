import '/components/envoievoc_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'envoievocal2_widget.dart' show Envoievocal2Widget;
import 'package:flutter/material.dart';

class Envoievocal2Model extends FlutterFlowModel<Envoievocal2Widget> {
  ///  State fields for stateful widgets in this component.

  // Model for envoievoc component.
  late EnvoievocModel envoievocModel;

  @override
  void initState(BuildContext context) {
    envoievocModel = createModel(context, () => EnvoievocModel());
  }

  @override
  void dispose() {
    envoievocModel.dispose();
  }
}
