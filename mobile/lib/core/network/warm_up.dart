import 'package:http/http.dart' as http;

/// Wakes the API (Render's free tier sleeps when idle) as early as possible.
///
/// Sends an unauthenticated `GET /ready`, which also touches the database, so
/// the server is warm by the time the user has finished signing in. This is
/// best effort: every failure is ignored because the real requests retry.
Future<void> warmUpServer(
  String baseUrl, {
  http.Client? client,
  Duration timeout = const Duration(seconds: 60),
}) async {
  final owned = client == null;
  final http_ = client ?? http.Client();
  try {
    final root = baseUrl.replaceFirst(RegExp(r'/+$'), '');
    await http_.get(Uri.parse('$root/ready')).timeout(timeout);
  } on Object {
    // Intentionally ignored.
  } finally {
    if (owned) http_.close();
  }
}
