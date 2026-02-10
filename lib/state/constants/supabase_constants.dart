import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

@immutable
class SupabaseConstants {
  static final String supabaseUrl = dotenv.env['SUPABASE_URL'] ?? '';
  static final String anonKey = dotenv.env['SUPABASE_ANON_KEY'] ?? '';

  static final String downloadUrl = '$supabaseUrl/storage/v1/object/public/';
  static const String users = 'users';
  static const String thumbnails = 'thumbnails';
  static const String images = 'images';
  static const String tracks = 'tracks';
  static const String albums = 'albums';

  const SupabaseConstants._();
}
