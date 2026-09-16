import 'package:dio/dio.dart';
import 'package:e_commerce/core/networking/api_error_factory.dart';
import 'package:e_commerce/core/networking/api_error_model.dart';
import 'package:e_commerce/core/networking/dio_exception_type_extension.dart';
import 'package:e_commerce/core/networking/local_status_codes.dart';
import 'package:flutter/material.dart';

class ApiErrorHandler {
  static ApiErrorModel handle(dynamic e) {
    if (e is Exception) {
      if (e is DioException) {
        return e.when(
          connectionError:
              () => ApiErrorModel(
                message:
                    "No internet connection. Please check your Wi-Fi or mobile data.",
                icon: Icons.wifi_off,
                statusCode: LocalStatusCodes.connectionError,
              ),
          connectionTimeout:
              () => ApiErrorModel(
                message:
                    "Connection timed out. The server took too long to respond.",
                icon: Icons.timer_off,
                statusCode: LocalStatusCodes.connectionTimeout,
              ),
          receiveTimeout:
              () => ApiErrorModel(
                message:
                    "Server took too long to send a response. Please try again later.",
                icon: Icons.access_time,
                statusCode: LocalStatusCodes.receiveTimeout,
              ),
          sendTimeout:
              () => ApiErrorModel(
                message:
                    "Sending request took too long. Please check your connection and try again.",
                icon: Icons.schedule_send,
                statusCode: LocalStatusCodes.sendTimeout,
              ),
          badResponse:
              (response) => ApiErrorModel(
                message:
                    "The server responded with an error. (${response?.statusCode ?? 'Unknown'})",
                icon: Icons.error_outline,
                statusCode:
                    response?.statusCode ?? LocalStatusCodes.badResponse,
              ),
          badCertificate:
              () => ApiErrorModel(
                message:
                    "Secure connection failed due to an invalid certificate.",
                icon: Icons.https,
                statusCode: LocalStatusCodes.badCertificate,
              ),
          cancel:
              () => ApiErrorModel(
                message: "The request was cancelled before completion.",
                icon: Icons.cancel,
                statusCode: LocalStatusCodes.cancel,
              ),
          unknown:
              () => ApiErrorModel(
                message:
                    "An unexpected error occurred. Please try again later.",
                icon: Icons.error,
                statusCode: LocalStatusCodes.unknown,
              ),
        );
      }
    } else {
      return ApiErrorFactory.defaultError;
    }
    return ApiErrorFactory.defaultError;
  }
}
