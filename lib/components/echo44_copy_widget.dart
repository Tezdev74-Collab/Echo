import '/components/echo66_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'echo44_copy_model.dart';
export 'echo44_copy_model.dart';

class Echo44CopyWidget extends StatefulWidget {
  const Echo44CopyWidget({super.key});

  @override
  State<Echo44CopyWidget> createState() => _Echo44CopyWidgetState();
}

class _Echo44CopyWidgetState extends State<Echo44CopyWidget> {
  late Echo44CopyModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Echo44CopyModel());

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
