import 'dart:typed_data';
import 'package:supabase_flutter/supabase_flutter.dart';

class StorageService {
  final SupabaseClient _client;

  StorageService(this._client);

  Future<String> uploadImage({
    required String bucket,
    required Uint8List imageBytes,
    required String fileName,
  }) async {
    final path = '${DateTime.now().millisecondsSinceEpoch}_$fileName';
    await _client.storage.from(bucket).uploadBinary(
      path,
      imageBytes,
      fileOptions: const FileOptions(contentType: 'image/jpeg'),
    );
    return _client.storage.from(bucket).getPublicUrl(path);
  }

  Future<void> deleteImage(String bucket, String url) async {
    final path = url.split('/').last;
    await _client.storage.from(bucket).remove([path]);
  }
}
