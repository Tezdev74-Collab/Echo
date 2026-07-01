import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'lignes_model.dart';
export 'lignes_model.dart';

/// Fait moi une row avec une barre digital lié au son de la voix de
/// l'utilisateur sur un fond noir
class LignesWidget extends StatefulWidget {
  const LignesWidget({super.key});

  @override
  State<LignesWidget> createState() => _LignesWidgetState();
}

class _LignesWidgetState extends State<LignesWidget> {
  late LignesModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LignesModel());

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
      width: double.infinity,
      height: 80.0,
      decoration: BoxDecoration(
        color: Color(0xFF0D0D0D),
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 8.0, 0.0),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 3.0,
              height: 10.0,
              decoration: BoxDecoration(
                color: Color(0xFF1565C0),
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            Container(
              width: 3.0,
              height: 18.0,
              decoration: BoxDecoration(
                color: Color(0xFF1976D2),
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            Container(
              width: 3.0,
              height: 28.0,
              decoration: BoxDecoration(
                color: Color(0xFF1E88E5),
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            Container(
              width: 3.0,
              height: 38.0,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            Container(
              width: 3.0,
              height: 50.0,
              decoration: BoxDecoration(
                color: Color(0xFF42A5F5),
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            Container(
              width: 3.0,
              height: 38.0,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            Container(
              width: 3.0,
              height: 60.0,
              decoration: BoxDecoration(
                color: Color(0xFF64B5F6),
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            Container(
              width: 3.0,
              height: 45.0,
              decoration: BoxDecoration(
                color: Color(0xFF42A5F5),
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            Container(
              width: 3.0,
              height: 30.0,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            Container(
              width: 3.0,
              height: 55.0,
              decoration: BoxDecoration(
                color: Color(0xFF64B5F6),
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            Container(
              width: 3.0,
              height: 40.0,
              decoration: BoxDecoration(
                color: Color(0xFF42A5F5),
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            Container(
              width: 3.0,
              height: 62.0,
              decoration: BoxDecoration(
                color: Color(0xFF90CAF9),
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            Container(
              width: 3.0,
              height: 48.0,
              decoration: BoxDecoration(
                color: Color(0xFF64B5F6),
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            Container(
              width: 3.0,
              height: 35.0,
              decoration: BoxDecoration(
                color: Color(0xFF42A5F5),
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            Container(
              width: 3.0,
              height: 58.0,
              decoration: BoxDecoration(
                color: Color(0xFF64B5F6),
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            Container(
              width: 3.0,
              height: 42.0,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            Container(
              width: 3.0,
              height: 65.0,
              decoration: BoxDecoration(
                color: Color(0xFF90CAF9),
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            Container(
              width: 3.0,
              height: 50.0,
              decoration: BoxDecoration(
                color: Color(0xFF64B5F6),
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            Container(
              width: 3.0,
              height: 38.0,
              decoration: BoxDecoration(
                color: Color(0xFF42A5F5),
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            Container(
              width: 3.0,
              height: 55.0,
              decoration: BoxDecoration(
                color: Color(0xFF64B5F6),
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            Container(
              width: 3.0,
              height: 44.0,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            Container(
              width: 3.0,
              height: 30.0,
              decoration: BoxDecoration(
                color: Color(0xFF1E88E5),
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            Container(
              width: 3.0,
              height: 48.0,
              decoration: BoxDecoration(
                color: Color(0xFF42A5F5),
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            Container(
              width: 3.0,
              height: 36.0,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            Container(
              width: 3.0,
              height: 20.0,
              decoration: BoxDecoration(
                color: Color(0xFF1976D2),
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            Container(
              width: 3.0,
              height: 12.0,
              decoration: BoxDecoration(
                color: Color(0xFF1565C0),
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
          ].divide(SizedBox(width: 7.0)),
        ),
      ),
    );
  }
}
