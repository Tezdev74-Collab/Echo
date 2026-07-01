import '/components/lignes_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'envoyervocal_widget.dart' show EnvoyervocalWidget;
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:record/record.dart';

class EnvoyervocalModel extends FlutterFlowModel<EnvoyervocalWidget> {
  ///  Local state fields for this page.

  bool isRecording = false;

  double audioPosition = 0.0;

  String? recordeAudioPath = ' ';

  ///  State fields for stateful widgets in this page.

  // Model for lignes component.
  late LignesModel lignesModel;
  String? recordeAudio;
  FFUploadedFile recordedFileBytes =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  AudioRecorder? audioRecorder;
  AudioPlayer? soundPlayer;
  // Stores action output result for [Custom Action - uploadAudioToFirebase] action in Button widget.
  String? audioUrl;

  @override
  void initState(BuildContext context) {
    lignesModel = createModel(context, () => LignesModel());
  }

  @override
  void dispose() {
    lignesModel.dispose();
  }
}
