// lib/miscellaneous/config/api_config.dart

import 'package:pocketbase/pocketbase.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter/material.dart';

class ApiConfig {
  //static const String baseUrl = 'http://127.0.0.1:8090'; // Local development static URL
  static const String baseUrl = ''; // Production URL
  static late final PocketBase pb;
  
  static Future<void> init() async {
    const storage = FlutterSecureStorage(
      webOptions: WebOptions(
        dbName: 'FlaredRecordsAuth',
        publicKey: 'FlaredRecords_Encryption_Key',
      ),
    );
    
    // Load the initial data from the browser's storage
    final initialData = await storage.read(key: 'pb_auth');
    
    // Setup the persistent store for PocketBase
    final store = AsyncAuthStore(
      save: (String data) async => await storage.write(key: 'pb_auth', value: data),
      initial: initialData,
      clear: () async => await storage.delete(key: 'pb_auth'),
    );

    // Initialize the PocketBase instance
    pb = PocketBase(baseUrl, authStore: store);

    // Monitor session changes
   pb.authStore.onChange.listen((e) {
      if (!pb.authStore.isValid) {
        debugPrint('Session invalidated: Cleaning local storage.');
        storage.delete(key: 'pb_auth');
      }
    });
  }
}