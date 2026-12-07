import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'firebase_providers.g.dart';

/// Base de Realtime Database del proyecto (salas del modo en pareja).
const urlRealtimeDatabase =
    'https://cocina-max-222cc-default-rtdb.firebaseio.com';

/// Única fuente de las instancias de Firebase: los repositorios las reciben
/// por constructor y los tests las reemplazan con fakes.
@Riverpod(keepAlive: true)
FirebaseAuth firebaseAuth(Ref ref) => FirebaseAuth.instance;

@Riverpod(keepAlive: true)
FirebaseFirestore firebaseFirestore(Ref ref) => FirebaseFirestore.instance;

@Riverpod(keepAlive: true)
FirebaseDatabase firebaseDatabase(Ref ref) => FirebaseDatabase.instanceFor(
  app: Firebase.app(),
  databaseURL: urlRealtimeDatabase,
);
