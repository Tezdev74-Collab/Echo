import '/components/echo66_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'echo44_model.dart';
export 'echo44_model.dart';

class Echo44Widget extends StatefulWidget {
  const Echo44Widget({super.key});

  @override
  State<Echo44Widget> createState() => _Echo44WidgetState();
}

class _Echo44WidgetState extends State<Echo44Widget> {
  late Echo44Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Echo44Model());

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
