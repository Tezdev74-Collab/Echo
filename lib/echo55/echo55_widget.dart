import '/auth/firebase_auth/auth_util.dart';
import '/components/echo44_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'echo55_model.dart';
export 'echo55_model.dart';

/// Crée moi une page fond noir et dans une row
/// Met le nom : Echo avec le O en bleu et une sonore juste en dessous de la
/// lettre O
///
class Echo55Widget extends StatefulWidget {
  const Echo55Widget({super.key});

  static String routeName = 'echo55';
  static String routePath = '/echo55';

  @override
  State<Echo55Widget> createState() => _Echo55WidgetState();
}

class _Echo55WidgetState extends State<Echo55Widget> {
  late Echo55Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Echo55Model());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(
        Duration(
          milliseconds: 2000,
        ),
      );
      if (currentUserReference != null) {
        context.pushNamed(MurWidget.routeName);
      } else {
        context.pushNamed(Inscription1CopyWidget.routeName);
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: Colors.black,
      body: SafeArea(
        top: true,
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            wrapWithModel(
              model: _model.echo44Model,
              updateCallback: () => safeSetState(() {}),
              child: Echo44Widget(),
            ),
          ],
        ),
      ),
    );
  }
}
