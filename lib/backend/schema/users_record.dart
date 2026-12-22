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

  // "age" field.
  int? _age;
  int get age => _age ?? 0;
  bool hasAge() => _age != null;

  // "gender" field.
  String? _gender;
  String get gender => _gender ?? '';
  bool hasGender() => _gender != null;

  // "occupation" field.
  String? _occupation;
  String get occupation => _occupation ?? '';
  bool hasOccupation() => _occupation != null;

  // "bio" field.
  String? _bio;
  String get bio => _bio ?? '';
  bool hasBio() => _bio != null;

  // "early_bird" field.
  bool? _earlyBird;
  bool get earlyBird => _earlyBird ?? false;
  bool hasEarlyBird() => _earlyBird != null;

  // "pet_friendly" field.
  bool? _petFriendly;
  bool get petFriendly => _petFriendly ?? false;
  bool hasPetFriendly() => _petFriendly != null;

  // "non_smoker" field.
  bool? _nonSmoker;
  bool get nonSmoker => _nonSmoker ?? false;
  bool hasNonSmoker() => _nonSmoker != null;

  // "frequent_guest" field.
  bool? _frequentGuest;
  bool get frequentGuest => _frequentGuest ?? false;
  bool hasFrequentGuest() => _frequentGuest != null;

  // "profile_completed" field.
  bool? _profileCompleted;
  bool get profileCompleted => _profileCompleted ?? false;
  bool hasProfileCompleted() => _profileCompleted != null;

  // "profile_setup_seen" field.
  bool? _profileSetupSeen;
  bool get profileSetupSeen => _profileSetupSeen ?? false;
  bool hasProfileSetupSeen() => _profileSetupSeen != null;

  // "room_ref" field.
  DocumentReference? _roomRef;
  DocumentReference? get roomRef => _roomRef;
  bool hasRoomRef() => _roomRef != null;

  // "review_completed" field.
  bool? _reviewCompleted;
  bool get reviewCompleted => _reviewCompleted ?? false;
  bool hasReviewCompleted() => _reviewCompleted != null;

  // "monthly_rent_owed" field.
  double? _monthlyRentOwed;
  double get monthlyRentOwed => _monthlyRentOwed ?? 0.0;
  bool hasMonthlyRentOwed() => _monthlyRentOwed != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _age = castToType<int>(snapshotData['age']);
    _gender = snapshotData['gender'] as String?;
    _occupation = snapshotData['occupation'] as String?;
    _bio = snapshotData['bio'] as String?;
    _earlyBird = snapshotData['early_bird'] as bool?;
    _petFriendly = snapshotData['pet_friendly'] as bool?;
    _nonSmoker = snapshotData['non_smoker'] as bool?;
    _frequentGuest = snapshotData['frequent_guest'] as bool?;
    _profileCompleted = snapshotData['profile_completed'] as bool?;
    _profileSetupSeen = snapshotData['profile_setup_seen'] as bool?;
    _roomRef = snapshotData['room_ref'] as DocumentReference?;
    _reviewCompleted = snapshotData['review_completed'] as bool?;
    _monthlyRentOwed = castToType<double>(snapshotData['monthly_rent_owed']);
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
      other is UsersRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createUsersRecordData({
  String? email,
  String? displayName,
  String? photoUrl,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  int? age,
  String? gender,
  String? occupation,
  String? bio,
  bool? earlyBird,
  bool? petFriendly,
  bool? nonSmoker,
  bool? frequentGuest,
  bool? profileCompleted,
  bool? profileSetupSeen,
  DocumentReference? roomRef,
  bool? reviewCompleted,
  double? monthlyRentOwed,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'display_name': displayName,
      'photo_url': photoUrl,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'age': age,
      'gender': gender,
      'occupation': occupation,
      'bio': bio,
      'early_bird': earlyBird,
      'pet_friendly': petFriendly,
      'non_smoker': nonSmoker,
      'frequent_guest': frequentGuest,
      'profile_completed': profileCompleted,
      'profile_setup_seen': profileSetupSeen,
      'room_ref': roomRef,
      'review_completed': reviewCompleted,
      'monthly_rent_owed': monthlyRentOwed,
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
        e1?.age == e2?.age &&
        e1?.gender == e2?.gender &&
        e1?.occupation == e2?.occupation &&
        e1?.bio == e2?.bio &&
        e1?.earlyBird == e2?.earlyBird &&
        e1?.petFriendly == e2?.petFriendly &&
        e1?.nonSmoker == e2?.nonSmoker &&
        e1?.frequentGuest == e2?.frequentGuest &&
        e1?.profileCompleted == e2?.profileCompleted &&
        e1?.profileSetupSeen == e2?.profileSetupSeen &&
        e1?.roomRef == e2?.roomRef &&
        e1?.reviewCompleted == e2?.reviewCompleted &&
        e1?.monthlyRentOwed == e2?.monthlyRentOwed;
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.email,
        e?.displayName,
        e?.photoUrl,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.age,
        e?.gender,
        e?.occupation,
        e?.bio,
        e?.earlyBird,
        e?.petFriendly,
        e?.nonSmoker,
        e?.frequentGuest,
        e?.profileCompleted,
        e?.profileSetupSeen,
        e?.roomRef,
        e?.reviewCompleted,
        e?.monthlyRentOwed
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}
