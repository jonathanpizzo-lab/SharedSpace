import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RoomsRecord extends FirestoreRecord {
  RoomsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "room_name" field.
  String? _roomName;
  String get roomName => _roomName ?? '';
  bool hasRoomName() => _roomName != null;

  // "created_by" field.
  DocumentReference? _createdBy;
  DocumentReference? get createdBy => _createdBy;
  bool hasCreatedBy() => _createdBy != null;

  // "members" field.
  List<DocumentReference>? _members;
  List<DocumentReference> get members => _members ?? const [];
  bool hasMembers() => _members != null;

  // "join_code" field.
  String? _joinCode;
  String get joinCode => _joinCode ?? '';
  bool hasJoinCode() => _joinCode != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "monthly_rent" field.
  double? _monthlyRent;
  double get monthlyRent => _monthlyRent ?? 0.0;
  bool hasMonthlyRent() => _monthlyRent != null;

  // "rent_per_person" field.
  double? _rentPerPerson;
  double get rentPerPerson => _rentPerPerson ?? 0.0;
  bool hasRentPerPerson() => _rentPerPerson != null;

  void _initializeFields() {
    _roomName = snapshotData['room_name'] as String?;
    _createdBy = snapshotData['created_by'] as DocumentReference?;
    _members = getDataList(snapshotData['members']);
    _joinCode = snapshotData['join_code'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _monthlyRent = castToType<double>(snapshotData['monthly_rent']);
    _rentPerPerson = castToType<double>(snapshotData['rent_per_person']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('rooms');

  static Stream<RoomsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => RoomsRecord.fromSnapshot(s));

  static Future<RoomsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => RoomsRecord.fromSnapshot(s));

  static RoomsRecord fromSnapshot(DocumentSnapshot snapshot) => RoomsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static RoomsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      RoomsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'RoomsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is RoomsRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createRoomsRecordData({
  String? roomName,
  DocumentReference? createdBy,
  String? joinCode,
  DateTime? createdTime,
  double? monthlyRent,
  double? rentPerPerson,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'room_name': roomName,
      'created_by': createdBy,
      'join_code': joinCode,
      'created_time': createdTime,
      'monthly_rent': monthlyRent,
      'rent_per_person': rentPerPerson,
    }.withoutNulls,
  );

  return firestoreData;
}

class RoomsRecordDocumentEquality implements Equality<RoomsRecord> {
  const RoomsRecordDocumentEquality();

  @override
  bool equals(RoomsRecord? e1, RoomsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.roomName == e2?.roomName &&
        e1?.createdBy == e2?.createdBy &&
        listEquality.equals(e1?.members, e2?.members) &&
        e1?.joinCode == e2?.joinCode &&
        e1?.createdTime == e2?.createdTime &&
        e1?.monthlyRent == e2?.monthlyRent &&
        e1?.rentPerPerson == e2?.rentPerPerson;
  }

  @override
  int hash(RoomsRecord? e) => const ListEquality().hash([
        e?.roomName,
        e?.createdBy,
        const ListEquality().hash(e?.members),
        e?.joinCode,
        e?.createdTime,
        e?.monthlyRent,
        e?.rentPerPerson
      ]);

  @override
  bool isValidKey(Object? o) => o is RoomsRecord;
}
