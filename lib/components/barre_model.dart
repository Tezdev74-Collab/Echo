import '/components/barre2_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'barre_widget.dart' show BarreWidget;
import 'package:flutter/material.dart';

class BarreModel extends FlutterFlowModel<BarreWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Barre2 component.
  late Barre2Model barre2Model;

  @override
  void initState(BuildContext context) {
    barre2Model = createModel(context, () => Barre2Model());
  }

  @override
  void dispose() {
    barre2Model.dispose();
  }
}
