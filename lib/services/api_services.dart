import 'dart:io';

import 'package:squareone_community/constants/app_exports.dart';
import 'package:http/http.dart' as http;

class Api {
  static Future<http.Response> get(
      {required String url, required context}) async {
    try {
      final response = await http
          .get(
            Uri.parse(url),
          )
          .timeout(const Duration(seconds: 10));

      return response;
    } on SocketException catch (_) {
      Utils.showFailureFlushbar(
        message: 'No internet connection',
        context: context,
      );
    } on TimeoutException catch (_) {
      Utils.showFailureFlushbar(
        message: 'Request timed out',
        context: context,
      );
    } on HttpException catch (e) {
      Utils.showFailureFlushbar(
        message: e.message,
        context: context,
      );
    } catch (e) {
      Utils.showFailureFlushbar(
          message: 'Something went wrong. Please try again', context: context);
    }
    return http.Response('Error', 500);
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

      return response;
    } on SocketException catch (_) {
      Utils.showFailureFlushbar(
        message: 'No internet connection',
        context: context,
      );
    } on TimeoutException catch (_) {
      Utils.showFailureFlushbar(
        message: 'Request timed out',
        context: context,
      );
    } on HttpException catch (e) {
      Utils.showFailureFlushbar(
        message: e.message,
        context: context,
      );
    } catch (e) {
      Utils.showFailureFlushbar(
          message: 'Something went wrong. Please try again', context: context);
    }
    return http.Response('Error', 500);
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

      return response;
    } on SocketException catch (_) {
      Utils.showFailureFlushbar(
        message: 'No internet connection',
        context: context,
      );
    } on TimeoutException catch (_) {
      Utils.showFailureFlushbar(
        message: 'Request timed out',
        context: context,
      );
    } on HttpException catch (e) {
      Utils.showFailureFlushbar(
        message: e.message,
        context: context,
      );
    } catch (e) {
      Utils.showFailureFlushbar(
          message: 'Something went wrong. Please try again', context: context);
    }
    return http.Response('Error', 500);
  }
}
