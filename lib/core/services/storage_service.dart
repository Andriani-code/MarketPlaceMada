import 'dart:typed_data';
import 'package:supabase_flutter/supabase_flutter.dart';

class StorageService {
  final SupabaseClient _client;

  StorageService(this._client);

  static const _maxFileSize = 5 * 1024 * 1024;
  static const _allowedBuckets = ['products', 'profiles', 'payments', 'stores'];

  Future<String> uploadImage({
    required String bucket,
    required Uint8List imageBytes,
    required String fileName,
  }) async {
    if (!_allowedBuckets.contains(bucket)) {
      throw ArgumentError('Bucket "$bucket" non autorisé');
    }

    if (imageBytes.length > _maxFileSize) {
      throw Exception(
        'L\'image dépasse la limite de 5 Mo (${(imageBytes.length / 1024 / 1024).toStringAsFixed(1)} Mo)',
      );
    }

    final path = '${DateTime.now().millisecondsSinceEpoch}_$fileName';
    final contentType = _detectMimeType(imageBytes);

    await _client.storage.from(bucket).uploadBinary(
      path,
      imageBytes,
      fileOptions: FileOptions(contentType: contentType),
    );

    return _client.storage.from(bucket).getPublicUrl(path);
  }

  Future<void> deleteImage(String bucket, String url) async {
    if (url.isEmpty) return;
    final path = _extractPathFromUrl(bucket, url);
    if (path == null) return;
    try {
      await _client.storage.from(bucket).remove([path]);
    } catch (_) {}
  }

  Future<void> deleteImages(String bucket, List<String> urls) async {
    final paths = urls.map((u) => _extractPathFromUrl(bucket, u)).where((p) => p != null).cast<String>().toList();
    if (paths.isEmpty) return;
    try {
      await _client.storage.from(bucket).remove(paths);
    } catch (_) {}
  }

  String? _extractPathFromUrl(String bucket, String url) {
    final prefix = '/object/public/$bucket/';
    final index = url.indexOf(prefix);
    if (index == -1) return null;
    return url.substring(index + prefix.length);
  }

  String _detectMimeType(Uint8List bytes) {
    if (bytes.length < 4) return 'image/jpeg';

    if (bytes[0] == 0xFF && bytes[1] == 0xD8 && bytes[2] == 0xFF) {
      return 'image/jpeg';
    }
    if (bytes[0] == 0x89 && bytes[1] == 0x50 && bytes[2] == 0x4E && bytes[3] == 0x47) {
      return 'image/png';
    }
    if (bytes[0] == 0x52 && bytes[1] == 0x49 && bytes[2] == 0x46 && bytes[3] == 0x46) {
      return 'image/webp';
    }

    return 'image/jpeg';
  }
}
