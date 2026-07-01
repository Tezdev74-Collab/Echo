import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Signalement des vocaux
class ReportsRecord extends FirestoreRecord {
  ReportsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "reported_vocalid" field.
  String? _reportedVocalid;
  String get reportedVocalid => _reportedVocalid ?? '';
  bool hasReportedVocalid() => _reportedVocalid != null;

  // "reported_by" field.
  String? _reportedBy;
  String get reportedBy => _reportedBy ?? '';
  bool hasReportedBy() => _reportedBy != null;

  // "reason" field.
  String? _reason;
  String get reason => _reason ?? '';
  bool hasReason() => _reason != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "detail" field.
  String? _detail;
  String get detail => _detail ?? '';
  bool hasDetail() => _detail != null;

  void _initializeFields() {
    _reportedVocalid = snapshotData['reported_vocalid'] as String?;
    _reportedBy = snapshotData['reported_by'] as String?;
    _reason = snapshotData['reason'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _status = snapshotData['status'] as String?;
    _detail = snapshotData['detail'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('reports');

  static Stream<ReportsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ReportsRecord.fromSnapshot(s));

  static Future<ReportsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ReportsRecord.fromSnapshot(s));

  static ReportsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ReportsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ReportsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ReportsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ReportsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ReportsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createReportsRecordData({
  String? reportedVocalid,
  String? reportedBy,
  String? reason,
  DateTime? createdTime,
  String? status,
  String? detail,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'reported_vocalid': reportedVocalid,
      'reported_by': reportedBy,
      'reason': reason,
      'created_time': createdTime,
      'status': status,
      'detail': detail,
    }.withoutNulls,
  );

  return firestoreData;
}

class ReportsRecordDocumentEquality implements Equality<ReportsRecord> {
  const ReportsRecordDocumentEquality();

  @override
  bool equals(ReportsRecord? e1, ReportsRecord? e2) {
    return e1?.reportedVocalid == e2?.reportedVocalid &&
        e1?.reportedBy == e2?.reportedBy &&
        e1?.reason == e2?.reason &&
        e1?.createdTime == e2?.createdTime &&
        e1?.status == e2?.status &&
        e1?.detail == e2?.detail;
  }

  @override
  int hash(ReportsRecord? e) => const ListEquality().hash([
        e?.reportedVocalid,
        e?.reportedBy,
        e?.reason,
        e?.createdTime,
        e?.status,
        e?.detail
      ]);

  @override
  bool isValidKey(Object? o) => o is ReportsRecord;
}
