import 'dart:developer';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:googleapis_auth/auth_io.dart';

class GetServerKey {
  Future<String> getServerKeyToken() async {
    log('Getting server key token...');
    final scopes = [
      'https://www.googleapis.com/auth/userinfo.email',
      'https://www.googleapis.com/auth/firebase.database',
      'https://www.googleapis.com/auth/firebase.messaging',
    ];

    final client = await clientViaServiceAccount(
        ServiceAccountCredentials.fromJson({
          "type": "service_account",
          "client_id": dotenv.env['FCM_CLIENT_ID']!,
          "client_email": dotenv.env['FCM_CLIENT_EMAIL']!,
          // Stored on one line in .env, with \n between the key's lines
          "private_key":
              dotenv.env['FCM_PRIVATE_KEY']!.replaceAll(r'\n', '\n'),
        }),
        scopes);

    final String accessServerKey = client.credentials.accessToken.data;

    return accessServerKey;
  }
}
