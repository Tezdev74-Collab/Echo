import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class VocalsRecord extends FirestoreRecord {
  VocalsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "senderRef" field.
  DocumentReference? _senderRef;
  DocumentReference? get senderRef => _senderRef;
  bool hasSenderRef() => _senderRef != null;

  // "receiverRef" field.
  DocumentReference? _receiverRef;
  DocumentReference? get receiverRef => _receiverRef;
  bool hasReceiverRef() => _receiverRef != null;

  // "requestRef" field.
  DocumentReference? _requestRef;
  DocumentReference? get requestRef => _requestRef;
  bool hasRequestRef() => _requestRef != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "isRead" field.
  bool? _isRead;
  bool get isRead => _isRead ?? false;
  bool hasIsRead() => _isRead != null;

  // "audioUrl" field.
  String? _audioUrl;
  String get audioUrl => _audioUrl ?? '';
  bool hasAudioUrl() => _audioUrl != null;

  void _initializeFields() {
    _senderRef = snapshotData['senderRef'] as DocumentReference?;
    _receiverRef = snapshotData['receiverRef'] as DocumentReference?;
    _requestRef = snapshotData['requestRef'] as DocumentReference?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _isRead = snapshotData['isRead'] as bool?;
    _audioUrl = snapshotData['audioUrl'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('vocals');

  static Stream<VocalsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => VocalsRecord.fromSnapshot(s));

  static Future<VocalsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => VocalsRecord.fromSnapshot(s));

  static VocalsRecord fromSnapshot(DocumentSnapshot snapshot) => VocalsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static VocalsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      VocalsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'VocalsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is VocalsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createVocalsRecordData({
  DocumentReference? senderRef,
  DocumentReference? receiverRef,
  DocumentReference? requestRef,
  DateTime? createdAt,
  bool? isRead,
  String? audioUrl,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'senderRef': senderRef,
      'receiverRef': receiverRef,
      'requestRef': requestRef,
      'createdAt': createdAt,
      'isRead': isRead,
      'audioUrl': audioUrl,
    }.withoutNulls,
  );

  return firestoreData;
}

class VocalsRecordDocumentEquality implements Equality<VocalsRecord> {
  const VocalsRecordDocumentEquality();

  @override
  bool equals(VocalsRecord? e1, VocalsRecord? e2) {
    return e1?.senderRef == e2?.senderRef &&
        e1?.receiverRef == e2?.receiverRef &&
        e1?.requestRef == e2?.requestRef &&
        e1?.createdAt == e2?.createdAt &&
        e1?.isRead == e2?.isRead &&
        e1?.audioUrl == e2?.audioUrl;
  }

  @override
  int hash(VocalsRecord? e) => const ListEquality().hash([
        e?.senderRef,
        e?.receiverRef,
        e?.requestRef,
        e?.createdAt,
        e?.isRead,
        e?.audioUrl
      ]);

  @override
  bool isValidKey(Object? o) => o is VocalsRecord;
}
