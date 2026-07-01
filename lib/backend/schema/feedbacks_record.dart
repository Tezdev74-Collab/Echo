import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FeedbacksRecord extends FirestoreRecord {
  FeedbacksRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "receiversUserRef" field.
  DocumentReference? _receiversUserRef;
  DocumentReference? get receiversUserRef => _receiversUserRef;
  bool hasReceiversUserRef() => _receiversUserRef != null;

  // "targetWallUserRef" field.
  DocumentReference? _targetWallUserRef;
  DocumentReference? get targetWallUserRef => _targetWallUserRef;
  bool hasTargetWallUserRef() => _targetWallUserRef != null;

  // "feeling" field.
  String? _feeling;
  String get feeling => _feeling ?? '';
  bool hasFeeling() => _feeling != null;

  // "message" field.
  String? _message;
  String get message => _message ?? '';
  bool hasMessage() => _message != null;

  // "createAt" field.
  DateTime? _createAt;
  DateTime? get createAt => _createAt;
  bool hasCreateAt() => _createAt != null;

  // "SenderUserRef" field.
  DocumentReference? _senderUserRef;
  DocumentReference? get senderUserRef => _senderUserRef;
  bool hasSenderUserRef() => _senderUserRef != null;

  // "receiverDisplayName" field.
  String? _receiverDisplayName;
  String get receiverDisplayName => _receiverDisplayName ?? '';
  bool hasReceiverDisplayName() => _receiverDisplayName != null;

  // "receiverPhotoUrl" field.
  String? _receiverPhotoUrl;
  String get receiverPhotoUrl => _receiverPhotoUrl ?? '';
  bool hasReceiverPhotoUrl() => _receiverPhotoUrl != null;

  void _initializeFields() {
    _receiversUserRef = snapshotData['receiversUserRef'] as DocumentReference?;
    _targetWallUserRef =
        snapshotData['targetWallUserRef'] as DocumentReference?;
    _feeling = snapshotData['feeling'] as String?;
    _message = snapshotData['message'] as String?;
    _createAt = snapshotData['createAt'] as DateTime?;
    _senderUserRef = snapshotData['SenderUserRef'] as DocumentReference?;
    _receiverDisplayName = snapshotData['receiverDisplayName'] as String?;
    _receiverPhotoUrl = snapshotData['receiverPhotoUrl'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('feedbacks');

  static Stream<FeedbacksRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => FeedbacksRecord.fromSnapshot(s));

  static Future<FeedbacksRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => FeedbacksRecord.fromSnapshot(s));

  static FeedbacksRecord fromSnapshot(DocumentSnapshot snapshot) =>
      FeedbacksRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static FeedbacksRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      FeedbacksRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'FeedbacksRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is FeedbacksRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createFeedbacksRecordData({
  DocumentReference? receiversUserRef,
  DocumentReference? targetWallUserRef,
  String? feeling,
  String? message,
  DateTime? createAt,
  DocumentReference? senderUserRef,
  String? receiverDisplayName,
  String? receiverPhotoUrl,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'receiversUserRef': receiversUserRef,
      'targetWallUserRef': targetWallUserRef,
      'feeling': feeling,
      'message': message,
      'createAt': createAt,
      'SenderUserRef': senderUserRef,
      'receiverDisplayName': receiverDisplayName,
      'receiverPhotoUrl': receiverPhotoUrl,
    }.withoutNulls,
  );

  return firestoreData;
}

class FeedbacksRecordDocumentEquality implements Equality<FeedbacksRecord> {
  const FeedbacksRecordDocumentEquality();

  @override
  bool equals(FeedbacksRecord? e1, FeedbacksRecord? e2) {
    return e1?.receiversUserRef == e2?.receiversUserRef &&
        e1?.targetWallUserRef == e2?.targetWallUserRef &&
        e1?.feeling == e2?.feeling &&
        e1?.message == e2?.message &&
        e1?.createAt == e2?.createAt &&
        e1?.senderUserRef == e2?.senderUserRef &&
        e1?.receiverDisplayName == e2?.receiverDisplayName &&
        e1?.receiverPhotoUrl == e2?.receiverPhotoUrl;
  }

  @override
  int hash(FeedbacksRecord? e) => const ListEquality().hash([
        e?.receiversUserRef,
        e?.targetWallUserRef,
        e?.feeling,
        e?.message,
        e?.createAt,
        e?.senderUserRef,
        e?.receiverDisplayName,
        e?.receiverPhotoUrl
      ]);

  @override
  bool isValidKey(Object? o) => o is FeedbacksRecord;
}
