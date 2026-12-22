// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

// Get the room document
Future<bool> updateRoommateRents(
  DocumentReference roomRef,
) async {
  final roomSnapshot = await roomRef.get();

  if (!roomSnapshot.exists) {
    return false;
  }

  final roomData = roomSnapshot.data() as Map<String, dynamic>?;

  if (roomData == null) {
    return false;
  }

  final members = roomData['members'];
  final rent = roomData['rent_per_person'];

  if (members is! List || members.isEmpty || rent is! num) {
    return false;
  }

  for (final memberRef in members) {
    if (memberRef is! DocumentReference) {
      return false;
    }

    await memberRef.update({
      'monthly_rent_owed': rent.toDouble(),
    });
  }

  return true;
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the `</>` button on the right!
