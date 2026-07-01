import '/components/barre3_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'barre2_model.dart';
export 'barre2_model.dart';

class Barre2Widget extends StatefulWidget {
  const Barre2Widget({super.key});

  @override
  State<Barre2Widget> createState() => _Barre2WidgetState();
}

class _Barre2WidgetState extends State<Barre2Widget> {
  late Barre2Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Barre2Model());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return wrapWithModel(
      model: _model.barre3Model,
      updateCallback: () => safeSetState(() {}),
      child: Barre3Widget(),
    );
  }
}
