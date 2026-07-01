import '/components/echo66_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'creerprofil_widget.dart' show CreerprofilWidget;
import 'package:flutter/material.dart';

class CreerprofilModel extends FlutterFlowModel<CreerprofilWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for echo66 component.
  late Echo66Model echo66Model;
  bool isDataUploading_uploadData0mx = false;
  FFUploadedFile uploadedLocalFile_uploadData0mx =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  bool isDataUploading_uploadDataD5z = false;
  FFUploadedFile uploadedLocalFile_uploadDataD5z =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataD5z = '';

  bool isDataUploading_uploadPhotoContainer = false;
  FFUploadedFile uploadedLocalFile_uploadPhotoContainer =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadPhotoContainer = '';

  bool isDataUploading_phtoProfil = false;
  FFUploadedFile uploadedLocalFile_phtoProfil =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_phtoProfil = '';

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;

  @override
  void initState(BuildContext context) {
    echo66Model = createModel(context, () => Echo66Model());
  }

  @override
  void dispose() {
    echo66Model.dispose();
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();
  }
}
