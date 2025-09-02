import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppEnvAndCredentials {
  AppEnvAndCredentials._();

  static String firebaseServerKey = dotenv.env['FIREBASE_SERVER_KEY'] ?? '';
  static String accessKeyS3Bucket =
      (dotenv.env['AWS_S3_BUCKET_ACCESS_KEY_STAGING'] ?? '');

  static String secretKey =
      (dotenv.env['AWS_S3_BUCKET_SECRETE_KEY_STAGING'] ?? '');

  static String region = (dotenv.env['AWS_S3_BUCKET_REGION_STAGING'] ?? '');
  static String bucketName =
       (dotenv.env['AWS_S3_BUCKET_NAME_STAGING'] ?? '')
           ;
  static String loadApiUrl() {
    String url = '';
    if ((dotenv.env['SERVER_MODE'] ?? 'DEVELOPMENT') == 'DEVELOPMENT') {
      url = (dotenv.env['DEVELOPMENT_API_URL'] ?? '');
    } else if ((dotenv.env['SERVER_MODE'] ?? 'DEVELOPMENT') == 'STAGING') {
      url = (dotenv.env['STAGING_API_URL'] ?? '');
    } else {
      url = (dotenv.env['PRODUCTION_API_URL'] ?? '');
    }
    return url;
  }

  static String loadSocketUrl() {
    String url = '';
    if ((dotenv.env['SERVER_MODE'] ?? 'DEVELOPMENT') == 'DEVELOPMENT') {
      url = (dotenv.env['DEVELOPMENT_SOCKET_URL'] ?? '');
    } else if ((dotenv.env['SERVER_MODE'] ?? 'DEVELOPMENT') == 'STAGING') {
      url = (dotenv.env['STAGING_SOCKET_URL'] ?? '');
    } else {
      url = (dotenv.env['PRODUCTION_SOCKET_URL'] ?? '');
    }
    return url;
  }
}
