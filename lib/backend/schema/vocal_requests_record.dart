import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class VocalRequestsRecord extends FirestoreRecord {
  VocalRequestsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "message" field.
  String? _message;
  String get message => _message ?? '';
  bool hasMessage() => _message != null;

  // "createAt" field.
  DateTime? _createAt;
  DateTime? get createAt => _createAt;
  bool hasCreateAt() => _createAt != null;

  // "userRef" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  bool hasUserRef() => _userRef != null;

  // "isActive" field.
  bool? _isActive;
  bool get isActive => _isActive ?? false;
  bool hasIsActive() => _isActive != null;

  // "userPhotoUrl" field.
  String? _userPhotoUrl;
  String get userPhotoUrl => _userPhotoUrl ?? '';
  bool hasUserPhotoUrl() => _userPhotoUrl != null;

  void _initializeFields() {
    _message = snapshotData['message'] as String?;
    _createAt = snapshotData['createAt'] as DateTime?;
    _userRef = snapshotData['userRef'] as DocumentReference?;
    _isActive = snapshotData['isActive'] as bool?;
    _userPhotoUrl = snapshotData['userPhotoUrl'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('vocal_requests');

  static Stream<VocalRequestsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => VocalRequestsRecord.fromSnapshot(s));

  static Future<VocalRequestsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => VocalRequestsRecord.fromSnapshot(s));

  static VocalRequestsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      VocalRequestsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static VocalRequestsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      VocalRequestsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'VocalRequestsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is VocalRequestsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createVocalRequestsRecordData({
  String? message,
  DateTime? createAt,
  DocumentReference? userRef,
  bool? isActive,
  String? userPhotoUrl,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'message': message,
      'createAt': createAt,
      'userRef': userRef,
      'isActive': isActive,
      'userPhotoUrl': userPhotoUrl,
    }.withoutNulls,
  );

  return firestoreData;
}

class VocalRequestsRecordDocumentEquality
    implements Equality<VocalRequestsRecord> {
  const VocalRequestsRecordDocumentEquality();

  @override
  bool equals(VocalRequestsRecord? e1, VocalRequestsRecord? e2) {
    return e1?.message == e2?.message &&
        e1?.createAt == e2?.createAt &&
        e1?.userRef == e2?.userRef &&
        e1?.isActive == e2?.isActive &&
        e1?.userPhotoUrl == e2?.userPhotoUrl;
  }

  @override
  int hash(VocalRequestsRecord? e) => const ListEquality().hash(
      [e?.message, e?.createAt, e?.userRef, e?.isActive, e?.userPhotoUrl]);

  @override
  bool isValidKey(Object? o) => o is VocalRequestsRecord;
}
