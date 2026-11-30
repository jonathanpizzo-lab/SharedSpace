import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AppReviewsRecord extends FirestoreRecord {
  AppReviewsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "user_ref" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  bool hasUserRef() => _userRef != null;

  // "satisfaction_rating" field.
  int? _satisfactionRating;
  int get satisfactionRating => _satisfactionRating ?? 0;
  bool hasSatisfactionRating() => _satisfactionRating != null;

  // "feedback_sentiment" field.
  String? _feedbackSentiment;
  String get feedbackSentiment => _feedbackSentiment ?? '';
  bool hasFeedbackSentiment() => _feedbackSentiment != null;

  // "created_at" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "nps_score" field.
  double? _npsScore;
  double get npsScore => _npsScore ?? 0.0;
  bool hasNpsScore() => _npsScore != null;

  void _initializeFields() {
    _userRef = snapshotData['user_ref'] as DocumentReference?;
    _satisfactionRating = castToType<int>(snapshotData['satisfaction_rating']);
    _feedbackSentiment = snapshotData['feedback_sentiment'] as String?;
    _createdAt = snapshotData['created_at'] as DateTime?;
    _npsScore = castToType<double>(snapshotData['nps_score']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('app_reviews');

  static Stream<AppReviewsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => AppReviewsRecord.fromSnapshot(s));

  static Future<AppReviewsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => AppReviewsRecord.fromSnapshot(s));

  static AppReviewsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      AppReviewsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static AppReviewsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      AppReviewsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'AppReviewsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is AppReviewsRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createAppReviewsRecordData({
  DocumentReference? userRef,
  int? satisfactionRating,
  String? feedbackSentiment,
  DateTime? createdAt,
  double? npsScore,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'user_ref': userRef,
      'satisfaction_rating': satisfactionRating,
      'feedback_sentiment': feedbackSentiment,
      'created_at': createdAt,
      'nps_score': npsScore,
    }.withoutNulls,
  );

  return firestoreData;
}

class AppReviewsRecordDocumentEquality implements Equality<AppReviewsRecord> {
  const AppReviewsRecordDocumentEquality();

  @override
  bool equals(AppReviewsRecord? e1, AppReviewsRecord? e2) {
    return e1?.userRef == e2?.userRef &&
        e1?.satisfactionRating == e2?.satisfactionRating &&
        e1?.feedbackSentiment == e2?.feedbackSentiment &&
        e1?.createdAt == e2?.createdAt &&
        e1?.npsScore == e2?.npsScore;
  }

  @override
  int hash(AppReviewsRecord? e) => const ListEquality().hash([
        e?.userRef,
        e?.satisfactionRating,
        e?.feedbackSentiment,
        e?.createdAt,
        e?.npsScore
      ]);

  @override
  bool isValidKey(Object? o) => o is AppReviewsRecord;
}
