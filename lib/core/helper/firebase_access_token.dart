// import 'package:googleapis_auth/auth_io.dart';

// class FirebaseAccessToken {
//   static String firebaseMsgScope =
//       'https://www.googleapis.com/auth/firebase.messaging';

//   static Future<String> getToken() async {
//     final client = await clientViaServiceAccount(
//       ServiceAccountCredentials.fromJson(
//           /*
//   Replace the placeholder JSON content in the code with the actual content
//   from the generated private key JSON file.
//   */
// //!-------------------- JSON FILE DATA REPLACE HERE --------------------//
//           {
//             'type': 'service_account',
//             'project_id': 'sky-track-df946',
//             'private_key_id': 'be9d94f35a951125fc014f56507f5b8a90fb1da5',
//             'private_key':
//                 '-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDJ5Kk2mYpJ4TRT\n3xWadFR5+yJYJRHP1uYzROXw0vA+AKCF2RSktU5C9wC5T966S97rbttTaDRL9o4f\nmKZ7ngxIwiipsgbdtfoRtUL/izjQ9rovqYqcva3IyWfJavtHHvicuPm+IIOlTUew\n8hT6FeaD8W/cVyBhOurGvjwqbgrRML23XNVZU8LhSJyOmVlBQ9bWVFD0QmcKkbOu\n6awxlXmhAahsPxHufQABDWjBb1D9TnMsiE+G6d2QNHHJu3blRKR65RmM2Jcs0p0y\nANBdv8ynz7j/DgjUMB1oke3W3Sd5i7Zrt2mw3/jUqXc8JBl+76ofCCIovX7bCbqU\nUwMKyWmVAgMBAAECggEAAoyYFF/o7pjg28Q/1hTs8iNZIirJqEmq22/dxWYscWP5\noucESzYc2FydDjnzcn+9v1RFga6ZpnHlBoIbbAkpV4vYDph4XLlNAIc84tQjsgPD\ngxGNdgAxHw1n+ZOXu6So9/Wf9aYcc2xf4NyVpji7kePtCSeyeXfQehTx1olQKqcA\npoA493wIVPRAzCw0YGcW4FuWkZokUhdKNoqnKL3ecuFm8rnC4X3EKY7/KGuhn5GO\nXIJM82U9NhzharjPkm7UWDLZ5NnhQDe7rEQmEPK5mlEYi1oT2RptyKnO0ElERKid\nsPtcEvomhhedkJZjoEj2hCkDHiQT7ax8B1MLZH06WwKBgQDviEHUVZkHzzZRQrUn\nu3NPTbB6IY6JUUp9Pyelyry2xrCxrOrTmGAYnFQJwJ73tFc1Ezx2B8qbjOtGjA9Q\n5/6y4v/wqp0erc3d9YuoV9XStVCvEYsd12jUAITRAAvrb+WjMNg5Y2vIvZKh4Pg0\nAM5BbOio1q3zOY2MdWBnkNFBrwKBgQDXxfXj3sKtJzyZbyiMSc7lcUs6iNqPiXJu\nBRF4R+bHQu2OTAaPT+FNsWXGgvef6cfG0XkvIVNaWAYHA3D3+SCUT5kG8hR1humO\nguS8Bkm1kIVE4MoqMl4jK9nrd1pr25bO1HS/5g5oAqDDCnD5PPtDiKi/CP1tFJiU\nRUlRN+Ht+wKBgQC4F0CAsEisd9SHH32ay7YTfOHk+2VQo+lb2O3fvbDLyGiEJSFU\n/gbc40izNhb2yOM9J0uQauyMIAGydnJO+/4D/fI2ROn8aheOPujWuKrdBfy8j/8b\nMDKgvMVW23JNv/H9Ocz0TjTIUuoe/4fCb9wU7F7jZBrMk672BD/TWLl6gQKBgQCm\nrVvJX21gllugZpaa7/Trlj23hLnYgSMsy6t4D4q8x/17m0zB7cGr42osE0U3eT6C\nXZPQDV02/6IATu84DnDVQDuEewHE26eVF5WbjPvpTi80SrTALdI8NwaKdtMZWDJB\nqSpahlsAi28l2u30CeBKhclccJRba7qFZpRBMfrLewKBgCD6R936nKEeEnOaXcJ5\nBeOWnFdBB81KOLGWnNZssjVcQb+vi3vW7M8ps7NOj5yqKhVRoDzvXNvxQ9NQotGm\nSsTGsjDKTIyr1N6ut5A8yNn3r7WrbSOdw7rTdYUXuc5I5UsO0rmMlbNFhBYlowcH\n4or6rOVG2ERFPFe6e/WIJjGw\n-----END PRIVATE KEY-----\n',
//             'client_email':
//                 'firebase-adminsdk-fbsvc@sky-track-df946.iam.gserviceaccount.com',
//             'client_id': '108719138915140642338',
//             'auth_uri': 'https://accounts.google.com/o/oauth2/auth',
//             'token_uri': 'https://oauth2.googleapis.com/token',
//             'auth_provider_x509_cert_url':
//                 'https://www.googleapis.com/oauth2/v1/certs',
//             'client_x509_cert_url':
//                 'https://www.googleapis.com/robot/v1/metadata/x509/firebase-adminsdk-fbsvc%40sky-track-df946.iam.gserviceaccount.com',
//             'universe_domain': 'googleapis.com',
//           }

// //!---------------------------------------------------//
//           ),
//       [firebaseMsgScope],
//     );

//     final token = client.credentials.accessToken.data;
//     return token;
//   }
// }
