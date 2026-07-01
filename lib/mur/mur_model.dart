import '/components/badges_widget.dart';
import '/components/barre2_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'mur_widget.dart' show MurWidget;
import 'package:flutter/material.dart';

class MurModel extends FlutterFlowModel<MurWidget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadDataIah = false;
  FFUploadedFile uploadedLocalFile_uploadDataIah =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataIah = '';

  // Model for badges component.
  late BadgesModel badgesModel;
  // Model for Barre2 component.
  late Barre2Model barre2Model;

  @override
  void initState(BuildContext context) {
    badgesModel = createModel(context, () => BadgesModel());
    barre2Model = createModel(context, () => Barre2Model());
  }

  @override
  void dispose() {
    badgesModel.dispose();
    barre2Model.dispose();
  }
}
