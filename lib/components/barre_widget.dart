import '/components/barre2_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'barre_model.dart';
export 'barre_model.dart';

/// Crée une barre de navigation avec les bouttons "Envoyer" "Recevoir"
/// "Profils" La barre doit etre sobre,prenium et neutre Garde ces boutons
/// mais rend la barre plus sombre
class BarreWidget extends StatefulWidget {
  const BarreWidget({super.key});

  @override
  State<BarreWidget> createState() => _BarreWidgetState();
}

class _BarreWidgetState extends State<BarreWidget> {
  late BarreModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BarreModel());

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
      model: _model.barre2Model,
      updateCallback: () => safeSetState(() {}),
      child: Barre2Widget(),
    );
  }
}
