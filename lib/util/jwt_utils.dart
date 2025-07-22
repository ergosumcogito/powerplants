import 'dart:convert';

class JWTUtils {
  String extractAccountIdFromJwt(String token) {
    final parts = token.split('.');
    if (parts.length != 3) throw Exception('invalid token');
    final payload =
        jsonDecode(utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))))
            as Map<String, dynamic>;
    return payload['account_id'] as String;
  }
}
