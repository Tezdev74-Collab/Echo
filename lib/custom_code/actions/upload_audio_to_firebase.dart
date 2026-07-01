// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:firebase_storage/firebase_storage.dart';

Future<String?> uploadAudioToFirebase(
  FFUploadedFile audioFile,
) async {
  try {
    final bytes = audioFile.bytes;

    if (bytes == null || bytes.isEmpty) {
      return null;
    }

    final fileName = 'vocals/${DateTime.now().millisecondsSinceEpoch}.m4a';

    final ref = FirebaseStorage.instance.ref().child(fileName);

    await ref.putData(
      bytes,
      SettableMetadata(
        contentType: 'audio/mp4',
      ),
    );

    return await ref.getDownloadURL();
  } catch (e) {
    debugPrint('Erreur upload audio: $e');
    return null;
  }
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the `</>` button on the right!
