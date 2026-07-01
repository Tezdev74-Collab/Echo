import '/components/echo66_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'echo44_copy2_model.dart';
export 'echo44_copy2_model.dart';

class Echo44Copy2Widget extends StatefulWidget {
  const Echo44Copy2Widget({super.key});

  @override
  State<Echo44Copy2Widget> createState() => _Echo44Copy2WidgetState();
}

class _Echo44Copy2WidgetState extends State<Echo44Copy2Widget> {
  late Echo44Copy2Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Echo44Copy2Model());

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
      model: _model.echo66Model,
      updateCallback: () => safeSetState(() {}),
      child: Echo66Widget(),
    );
  }
}
