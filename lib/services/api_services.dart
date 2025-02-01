import 'dart:io';

import 'package:squareone_community/constants/app_exports.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class Api {
  static Future<http.Response> get(
      {required String url, required context}) async {
    try {
      final response = await http
          .get(
            Uri.parse(url),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return response;
      } else {
        throw HttpException('Server error: ${response.statusCode}');
      }
    } on SocketException catch (_) {
      Utils.showFailureFlushbar(
        message: 'No internet connection',
        context: context,
      );
      rethrow;
    } on TimeoutException catch (_) {
      Utils.showFailureFlushbar(
        message: 'Request timed out',
        context: context,
      );
      rethrow;
    } on HttpException catch (e) {
      Utils.showFailureFlushbar(
        message: e.message,
        context: context,
      );
      rethrow;
    } catch (e) {
      Utils.showFailureFlushbar(
          message: 'Unexpected error: $e', context: context);
      rethrow;
    }
  }

  static Future<http.Response> post(
      {required String url,
      required Map<String, dynamic> body,
      required context}) async {
    try {
      final response = await http
          .post(
            Uri.parse(url),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return response;
      } else {
        throw HttpException('Server error: ${response.statusCode}');
      }
    } on SocketException catch (_) {
      Utils.showFailureFlushbar(
        message: 'No internet connection',
        context: context,
      );
      rethrow;
    } on TimeoutException catch (_) {
      Utils.showFailureFlushbar(
        message: 'Request timed out',
        context: context,
      );
      rethrow;
    } on HttpException catch (e) {
      Utils.showFailureFlushbar(
        message: e.message,
        context: context,
      );
      rethrow;
    } catch (e) {
      Utils.showFailureFlushbar(
          message: 'Something went wrong. Please try agian', context: context);
      rethrow;
    }
  }

  static Future<http.Response> put({
    required context,
    required String url,
    required Map<String, dynamic> body,
  }) async {
    try {
      final response = await http
          .put(
            Uri.parse(url),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return response;
      } else {
        throw HttpException('Server error: ${response.statusCode}');
      }
    } on SocketException catch (_) {
      Utils.showFailureFlushbar(
        message: 'No internet connection',
        context: context,
      );
      rethrow;
    } on TimeoutException catch (_) {
      Utils.showFailureFlushbar(
        message: 'Request timed out',
        context: context,
      );
      rethrow;
    } on HttpException catch (e) {
      Utils.showFailureFlushbar(
        message: e.message,
        context: context,
      );
      rethrow;
    } catch (e) {
      Utils.showFailureFlushbar(
          message: 'Unexpected error: $e', context: context);
      rethrow;
    }
  }
}
//   static  Future<void> sendWhatsAppMessage() async {
//   final url = Uri.parse(
//       'https://graph.facebook.com/v21.0/485942147942394/messages');

//   final headers = {
//     'Authorization': 'Bearer EAAG3xTezRZA4BO0m6HbVZAqb0vHIZCev5QPwYQHpB8ZABr2AqobIWmMfLQN9XnxJzeL0FOi4CX1D3y6SiSZCBd8ljR6ABeKZCztcYTPoZCS4vGVDfr1VZAcKZCFcXlRZCoZB3PjwLS27WLt9wljHJ6M8jxYxtrGisjXVEwlhsC63mKZA2bMzzpY4DTX0nKyzcf1vw4w2VZBrxjaZA0sJB6kSUZA3cvvnERYzECJ',
//     'Content-Type': 'application/json',
//   };

//   final body = {
//     "messaging_product": "whatsapp",
//     "recipient_type": "individual",
//     "to": '+92 3123352687',
//     "type": "template",
//     "template": {
//       "name": "squareone_authentication",
//       "language": {"code": "en_GB"},  "components": [
//       {
//         "type": "body",
//         "parameters": [
//           {"type": "text", "text": "Dynamic Value 1"},
//           {"type": "text", "text": "Dynamic Value 2"},
//         ],
//       },

//     ],
//     },
//   };

//   final response = await http.post(url, headers: headers, body: jsonEncode(body));

//   if (response.statusCode == 200) {
//     log("Message sent successfully: ${response.body}");
//   } else {
//     log("Failed to send message: ${response.body}");
//   }
// }

