import '/components/envoievoc_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'envoievocal2_model.dart';
export 'envoievocal2_model.dart';

class Envoievocal2Widget extends StatefulWidget {
  const Envoievocal2Widget({super.key});

  @override
  State<Envoievocal2Widget> createState() => _Envoievocal2WidgetState();
}

class _Envoievocal2WidgetState extends State<Envoievocal2Widget> {
  late Envoievocal2Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Envoievocal2Model());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 0.0),
      child: wrapWithModel(
        model: _model.envoievocModel,
        updateCallback: () => safeSetState(() {}),
        child: EnvoievocWidget(),
      ),
    );
  }
}
