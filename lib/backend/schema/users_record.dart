import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "bio" field.
  String? _bio;
  String get bio => _bio ?? '';
  bool hasBio() => _bio != null;

  // "impact_score" field.
  int? _impactScore;
  int get impactScore => _impactScore ?? 0;
  bool hasImpactScore() => _impactScore != null;

  // "respect_count" field.
  int? _respectCount;
  int get respectCount => _respectCount ?? 0;
  bool hasRespectCount() => _respectCount != null;

  // "sincerite_count" field.
  int? _sinceriteCount;
  int get sinceriteCount => _sinceriteCount ?? 0;
  bool hasSinceriteCount() => _sinceriteCount != null;

  // "force_count" field.
  int? _forceCount;
  int get forceCount => _forceCount ?? 0;
  bool hasForceCount() => _forceCount != null;

  // "audace_count" field.
  int? _audaceCount;
  int get audaceCount => _audaceCount ?? 0;
  bool hasAudaceCount() => _audaceCount != null;

  // "impact_count" field.
  int? _impactCount;
  int get impactCount => _impactCount ?? 0;
  bool hasImpactCount() => _impactCount != null;

  // "streak_count" field.
  int? _streakCount;
  int get streakCount => _streakCount ?? 0;
  bool hasStreakCount() => _streakCount != null;

  // "last_vocal_sent_at" field.
  DateTime? _lastVocalSentAt;
  DateTime? get lastVocalSentAt => _lastVocalSentAt;
  bool hasLastVocalSentAt() => _lastVocalSentAt != null;

  // "intro_seen" field.
  bool? _introSeen;
  bool get introSeen => _introSeen ?? false;
  bool hasIntroSeen() => _introSeen != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _bio = snapshotData['bio'] as String?;
    _impactScore = castToType<int>(snapshotData['impact_score']);
    _respectCount = castToType<int>(snapshotData['respect_count']);
    _sinceriteCount = castToType<int>(snapshotData['sincerite_count']);
    _forceCount = castToType<int>(snapshotData['force_count']);
    _audaceCount = castToType<int>(snapshotData['audace_count']);
    _impactCount = castToType<int>(snapshotData['impact_count']);
    _streakCount = castToType<int>(snapshotData['streak_count']);
    _lastVocalSentAt = snapshotData['last_vocal_sent_at'] as DateTime?;
    _introSeen = snapshotData['intro_seen'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

  static Stream<UsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersRecord.fromSnapshot(s));

  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersRecord.fromSnapshot(s));

  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsersRecordData({
  String? email,
  String? displayName,
  String? photoUrl,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  String? bio,
  int? impactScore,
  int? respectCount,
  int? sinceriteCount,
  int? forceCount,
  int? audaceCount,
  int? impactCount,
  int? streakCount,
  DateTime? lastVocalSentAt,
  bool? introSeen,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'display_name': displayName,
      'photo_url': photoUrl,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'bio': bio,
      'impact_score': impactScore,
      'respect_count': respectCount,
      'sincerite_count': sinceriteCount,
      'force_count': forceCount,
      'audace_count': audaceCount,
      'impact_count': impactCount,
      'streak_count': streakCount,
      'last_vocal_sent_at': lastVocalSentAt,
      'intro_seen': introSeen,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsersRecordDocumentEquality implements Equality<UsersRecord> {
  const UsersRecordDocumentEquality();

  @override
  bool equals(UsersRecord? e1, UsersRecord? e2) {
    return e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.bio == e2?.bio &&
        e1?.impactScore == e2?.impactScore &&
        e1?.respectCount == e2?.respectCount &&
        e1?.sinceriteCount == e2?.sinceriteCount &&
        e1?.forceCount == e2?.forceCount &&
        e1?.audaceCount == e2?.audaceCount &&
        e1?.impactCount == e2?.impactCount &&
        e1?.streakCount == e2?.streakCount &&
        e1?.lastVocalSentAt == e2?.lastVocalSentAt &&
        e1?.introSeen == e2?.introSeen;
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.email,
        e?.displayName,
        e?.photoUrl,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.bio,
        e?.impactScore,
        e?.respectCount,
        e?.sinceriteCount,
        e?.forceCount,
        e?.audaceCount,
        e?.impactCount,
        e?.streakCount,
        e?.lastVocalSentAt,
        e?.introSeen
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}
