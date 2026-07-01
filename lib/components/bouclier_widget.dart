import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'bouclier_model.dart';
export 'bouclier_model.dart';

/// crée un petit emojis bouclier
class BouclierWidget extends StatefulWidget {
  const BouclierWidget({super.key});

  @override
  State<BouclierWidget> createState() => _BouclierWidgetState();
}

class _BouclierWidgetState extends State<BouclierWidget> {
  late BouclierModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BouclierModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80.0,
      height: 80.0,
      decoration: BoxDecoration(
        color: Colors.transparent,
      ),
      child: Padding(
        padding: EdgeInsets.all(8.0),
        child: Text(
          '🛡️',
          style: FlutterFlowTheme.of(context).displayMedium.override(
                font: GoogleFonts.interTight(
                  fontWeight:
                      FlutterFlowTheme.of(context).displayMedium.fontWeight,
                  fontStyle:
                      FlutterFlowTheme.of(context).displayMedium.fontStyle,
                ),
                letterSpacing: 0.0,
                fontWeight:
                    FlutterFlowTheme.of(context).displayMedium.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).displayMedium.fontStyle,
              ),
        ),
      ),
    );
  }
}
