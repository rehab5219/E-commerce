import 'package:dio/dio.dart';
import 'package:e_commerce/features/home/data/networking/api_error_factory.dart';
import 'package:e_commerce/features/home/data/networking/api_error_model.dart';
import 'package:e_commerce/features/home/data/networking/local_status_codes.dart';
import 'package:flutter/material.dart';

class ApiErrorHandler {
  static ApiErrorModel handle(dynamic e) {
    if (e is Exception) {
      if (e is DioException) {
        if (e.type == DioExceptionType.connectionError) {
          return ApiErrorModel(
            message: "No internet connection. Please check your Wi-Fi or mobile data.",
            icon: Icons.wifi_off,
            statusCode: LocalStatusCodes.connectionError,
          );
        } else if (e.type == DioExceptionType.connectionTimeout) {
          return ApiErrorModel(
            message:
                "Connection timed out. The server took too long to respond.",
            icon: Icons.timer_off,
            statusCode: LocalStatusCodes.connectionTimeout,
          );
        } else if (e.type == DioExceptionType.receiveTimeout) {
          return ApiErrorModel(
            message:
                "Server took too long to send a response. Please try again later.",
            icon: Icons.access_time,
            statusCode: LocalStatusCodes.receiveTimeout,
          );
        } else if (e.type == DioExceptionType.sendTimeout) {
          return ApiErrorModel(
            message:
                "Sending request took too long. Please check your connection and try again.",
            icon: Icons.schedule_send,
            statusCode: LocalStatusCodes.sendTimeout,
          );
        } else if (e.type == DioExceptionType.badResponse) {
          return ApiErrorModel(
            message:
                "The server responded with an error. (${e.response?.statusCode ?? 'Unknown'})",
            icon: Icons.error_outline,
            statusCode: e.response?.statusCode ?? LocalStatusCodes.badResponse,
          );
        } else if (e.type == DioExceptionType.badCertificate) {
          return ApiErrorModel(
            message: "Secure connection failed due to an invalid certificate.",
            icon: Icons.https,
            statusCode: LocalStatusCodes.badCertificate,
          );
        } else if (e.type == DioExceptionType.cancel) {
          return ApiErrorModel(
            message: "The request was cancelled before completion.",
            icon: Icons.cancel,
            statusCode: LocalStatusCodes.cancel,
          );
        } else if (e.type == DioExceptionType.unknown) {
          return ApiErrorModel(
            message: "An unexpected error occurred. Please try again later.",
            icon: Icons.error,
            statusCode: LocalStatusCodes.unknown,
          );
        }
      }
    } else {
      return ApiErrorFactory.defaultError;
    }
    return ApiErrorFactory.defaultError;
  }
}
