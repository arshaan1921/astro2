import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  final SupabaseClient _client = Supabase.instance.client;

  // Profiles
  Future<void> updateProfile({
    required String id,
    required String fullName,
    required DateTime dob,
  }) async {
    await _client.from('profiles').upsert({
      'id': id,
      'full_name': fullName,
      'dob': dob.toIso8601String(),
      'updated_at': DateTime.now().toIso8601String(),
    });
  }

  // Reports
  Future<void> saveReport({
    required String userId,
    required String type,
    required Map<String, dynamic> data,
  }) async {
    await _client.from('reports').insert({
      'user_id': userId,
      'type': type,
      'data': data,
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  Future<List<Map<String, dynamic>>> getUserReports(String userId) async {
    final response = await _client
        .from('reports')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);
    return List<Map<String, dynamic>>.from(response);
  }

  // Premium Status
  Future<bool> isPremiumUser(String userId) async {
    final response = await _client
        .from('profiles')
        .select('is_premium')
        .eq('id', userId)
        .single();
    return response['is_premium'] ?? false;
  }
}
