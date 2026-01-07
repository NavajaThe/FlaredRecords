// lib/miscellaneous/services/api_service.dart

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:pocketbase/pocketbase.dart';
import 'package:flared_records/miscellaneous/config/api_config.dart';
import 'package:crypto/crypto.dart';

String getGravatarUrl(String email, {int size = 80}) {
  final cleanEmail = email.trim().toLowerCase();
  final bytes = utf8.encode(cleanEmail);
  final hash = sha256.convert(bytes).toString();
  return 'https://www.gravatar.com/avatar/$hash?s=$size&d=identicon';
}

Future<Map<String, bool>> getAppStatusAndConfig() async {
  try {
    final baseUrl = ApiConfig.baseUrl;
    final configUrl = '$baseUrl/api/collections/system_startup/records?limit=1';
    final response = await http.get(Uri.parse(configUrl));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final items = data['items'] as List;

      if (items.isEmpty) {
        return {'api_running': true, 'is_setup_complete': false};
      }

      final bool isComplete = items.first['is_setup_complete'] ?? false;
      return {
        'api_running': true,
        'is_setup_complete': isComplete,
      };
    }
    return {'api_running': true, 'is_setup_complete': false};
  } catch (e) {
    return {'api_running': false, 'is_setup_complete': false};
  }
}

class ApiService {
  final PocketBase _pb;
  ApiService(this._pb);

 // Providers API calls

  static Future<List<RecordModel>> getSupportedProviders() async {
    try {
      return await ApiConfig.pb.collection('supported_providers').getFullList(
            sort: 'provider_name',
          );
    } catch (e) {
      return [];
    }
  }


  // System Config API calls

  static Future<RecordModel> getSystemConfig() async {
    return await ApiConfig.pb.collection('system_config').getFirstListItem('');
  }

  static Future<RecordModel> updateSystemConfig(String id, Map<String, dynamic> body) async {
    return await ApiConfig.pb.collection('system_config').update(id, body: body);
  }


  // Auth API calls

  static Future login(String email, String password) async {
    return await ApiConfig.pb.collection('users').authWithPassword(email, password);
  }

  static Future<bool> isLoggedIn() async {
    return ApiConfig.pb.authStore.isValid;
  }

  // Users API calls

  static Future<List<RecordModel>> getUsers() async {
    try {
      return await ApiConfig.pb.collection('users').getFullList(sort: '-created');
    } catch (e) {
      return [];
    }
  }

  static Future<RecordModel> createUser(Map<String, dynamic> body) async {
    return await ApiConfig.pb.collection('users').create(body: body);
  }

  static Future<void> deleteUser(String id) async {
    await ApiConfig.pb.collection('users').delete(id);
  }

  // Logs API calls

  static Future<List<RecordModel>> getLogs({String? filter, String? sort}) async {
    try {
      return await ApiConfig.pb.collection('logs').getFullList(
            sort: sort ?? '-created',
            filter: filter,
            expand: 'record',
          );
    } catch (e) {
      return [];
    }
  }

  static Future<RecordModel> createLog(Map<String, dynamic> body) async {
    try {
      return await ApiConfig.pb.collection('logs').create(body: body);
    } catch (e) {
      rethrow;
    }
  }

  static Future<ResultList<RecordModel>> getLogsPaged({
    required int page,
    int perPage = 20,
    String? filter,
  }) async {
    return await ApiConfig.pb.collection('logs').getList(
      page: page,
      perPage: perPage,
      sort: '-created',
      filter: filter,
      expand: 'record',
    );
  }

  // Profile API calls

  static Future<RecordModel> updateUserNickname(String userId, String nickname) async {
    return await ApiConfig.pb.collection('users').update(
      userId,
      body: {'name': nickname},
    );
  }

  static Future<void> requestPasswordReset(String email) async {
    await ApiConfig.pb.collection('users').requestPasswordReset(email);
  }

  Future<void> updateUserSettings(String userId, Map<String, dynamic> data) async {
    await _pb.collection('users').update(
          userId,
          body: data,
        );
  }

  Future<Map<String, dynamic>> getUserSettings() async {
    try {
      final authRecord = _pb.authStore.record;
      if (authRecord == null) {
        throw Exception('Not authenticated');
      }

      final record = await _pb.collection('users').getOne(authRecord.id);
      
      return {
        'theme': record.data['theme'] ?? 'system',
        'language': record.data['language'] ?? 'en',
      };
    } catch (e) {
      if (e.toString().contains('404') || e.toString().contains('401')) {
        _pb.authStore.clear();
      }
      rethrow; 
    }
  }

  static Future<void> updateUserPassword(
    String userId, 
    String oldPassword, 
    String newPassword, 
    String passwordConfirm
  ) async {
    await ApiConfig.pb.collection('users').update(
      userId,
      body: {
        'oldPassword': oldPassword,
        'password': newPassword,
        'passwordConfirm': passwordConfirm,
      },
    );
  }


  // Cloudflare Api Calls

  static Future<List<RecordModel>> getCloudflareProviders() async {
    try {
      return await ApiConfig.pb.collection('cloudflare_providers').getFullList(sort: 'name');
    } catch (e) {
      return [];
    }
  }

  static Future<List<RecordModel>> getCloudflareZones() async {
    try {
      return await ApiConfig.pb.collection('cloudflare_zones').getFullList(sort: 'zone_name');
    } catch (e) {
      return [];
    }
  }

  static Future<RecordModel> createCloudflareDnsRecord(Map<String, dynamic> body) async {
    return await ApiConfig.pb.collection('cloudflare_dns_records').create(body: body);
  }

  static Future<RecordModel> updateCloudflareDnsRecord(String id, Map<String, dynamic> body) async {
    return await ApiConfig.pb.collection('cloudflare_dns_records').update(id, body: body);
  }

  static Future<void> deleteCloudflareDnsRecord(String id) async {
    await ApiConfig.pb.collection('cloudflare_dns_records').delete(id);
  }

  static Future<List<RecordModel>> getCloudflareDnsRecords() async {
    return await ApiConfig.pb.collection('cloudflare_dns_records').getFullList(
          expand: 'provider,zone_id',
        );
  }


}