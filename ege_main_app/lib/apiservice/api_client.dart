// import 'dart:io';
// import 'package:dio/dio.dart';
// import 'package:ege_main_app/utils/storage.dart';
// import 'api_listener.dart';
//
// class ApiClient {
//   final Dio _dio = Dio(BaseOptions(
//     connectTimeout: Duration(seconds: 10),
//     receiveTimeout: Duration(seconds: 30),
//     // receiveTimeout: Duration(seconds: 10),
//     contentType: 'application/json',
//   ));
//
//   Future<void> getRequest<T>({
//     required String url,
//     Map<String, dynamic>? queryParams,
//     required ApiResponseListener<T> listener,
//   }) async {
//     try {
//       /// todo: temper token added
//       String? token = GetStorageData().getStorage(GetStorageData.authToken);
//
//       Map<String, String>? headers = token == null
//           ? {}
//           : {'Authorization': 'Bearer $token'};
//       print("getToken====>>>>>$token");
//
//       final response = await _dio.get(
//         url, queryParameters: queryParams, options: Options(headers: headers),
//       );
//
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         final data = response.data;
//         listener.onSuccess(data);
//       } else {
//         listener.onError("Unexpected status code: ${response.statusCode}", response.statusCode,);
//       }
//     } on DioException catch (e) {
//       String message = "Unknown error occurred";
//       int? code;
//
//       if (e.response != null) {
//         message = e.response?.data.toString() ?? "Response error";
//         code = e.response?.statusCode;
//       } else if (e.type == DioExceptionType.connectionTimeout) {
//         message = "Connection timed out";
//       } else if (e.type == DioExceptionType.receiveTimeout) {
//         message = "Receive timeout";
//       } else if (e.type == DioExceptionType.badResponse) {
//         message = "Bad response from server";
//       }
//
//       listener.onError(message, code);
//     } catch (e) {
//       listener.onError("Unexpected error: $e", null);
//     }
//   }
//
//   Future<void> postRequest<T>({
//     required String url,
//     Map<String, dynamic>? body,
//     required ApiResponseListener<T> listener,
//   }) async {
//     try {
//
//       String? token = GetStorageData().getStorage(GetStorageData.authToken);
//       Map<String, String>? headers = {
//         'Authorization': 'Bearer $token',
//       };
//
//       print("POST to: $url");
//       print("Headers: $headers");
//       print("Token: $token");
//       print("Body: $body");
//
//       final response = await _dio.post(
//         url,
//         data: body,
//         options: Options(headers: headers),
//       );
//
//       if (response.statusCode == 200 || response.statusCode == 201) {
//
//         final data = response.data;
//
//         print("token====>>>>>${response.data}");
//
//         listener.onSuccess(data);
//       } else {
//         listener.onError(
//           "Unexpected status code: ${response.statusCode}",
//           response.statusCode,
//         );
//       }
//     } on DioException catch (e) {
//       String message = "Unknown error occurred";
//       int? code;
//
//       if (e.response != null) {
//         message = e.response?.data.toString() ?? "Response error";
//         code = e.response?.statusCode;
//       } else if (e.type == DioExceptionType.connectionTimeout) {
//         message = "Connection timed out";
//       } else if (e.type == DioExceptionType.receiveTimeout) {
//         message = "Receive timeout";
//       } else if (e.type == DioExceptionType.badResponse) {
//         message = "Bad response from server";
//       }
//
//       listener.onError(message, code);
//     } catch (e) {
//       listener.onError("Unexpected error: $e", null);
//     }
//   }
//
//   /// Added 16/09 Changed
//   Future<void> postMultipartRequest<T>({
//     required String url,
//     bool? isProfileUrl,
//     required Map<String, dynamic> fields,
//     required List<MultipartFile> files,
//     List<MultipartFile>? vehiclePhotos,
//     MultipartFile? rcBook,
//     Map<String, String>? headers,
//     required ApiResponseListener<T> listener,
//   }) async {
//     try {
//       String? token = GetStorageData().getStorage(GetStorageData.authToken);
//
//       print("getToken====>>>>>$token");
//
//       final formData = FormData();
//
//       fields.forEach((key, value) {
//         formData.fields.add(MapEntry(key, value.toString()));
//       });
//
//       for (var file in files) {
//         formData.files.add(MapEntry(
//           (isProfileUrl ?? false) ? 'profileImage' : 'images',
//           file,
//         ));
//       }
//
//       if (vehiclePhotos != null && vehiclePhotos.isNotEmpty) {
//         for (var photo in vehiclePhotos) {
//           formData.files.add(MapEntry('vehiclePhotos', photo));
//         }
//       }
//
//       if (rcBook != null) {
//         formData.files.add(MapEntry('rcBook', rcBook));
//       }
//
//       final response = await _dio.post(
//         url,
//         data: formData,
//         options: Options(
//           headers: {
//             "Content-Type": "multipart/form-data",
//             "Authorization": "Bearer $token",
//             if (headers != null) ...headers,
//           },
//         ),
//       );
//
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         final data = response.data;
//         listener.onSuccess(data);
//       } else {
//         listener.onError(
//           "Unexpected status code: ${response.statusCode}",
//           response.statusCode,
//         );
//       }
//     } on DioException catch (e) {
//       _handleError(e, listener);
//     } catch (e) {
//       listener.onError("Unexpected error: $e", null);
//     }
//   }
//
//   /// Added 08/09
//   Future<MultipartFile> createMultipartFile(String path, {String? fieldName}) async {
//     final file = File(path);
//     return await MultipartFile.fromFile(
//       file.path,
//       filename: file.uri.pathSegments.last,
//     );
//   }
//
//   /// N. 05/07
//   Future<void> putRequest<T>({
//     required String url,
//     Map<String, dynamic>? body,
//     required ApiResponseListener<T> listener,
//   }) async {
//     try {
//
//       String? token = GetStorageData().getStorage(GetStorageData.authToken);
//
//       Map<String, String>? headers = {
//         'Authorization': 'Bearer $token',
//       };
//
//       print("PUT to: $url");
//       print("Headers: $headers");
//       print("Token: $token");
//       print("Body: $body");
//
//       final response = await _dio.put(
//         url,
//         data: body,
//         options: Options(headers: headers),
//       );
//
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         final data = response.data;
//         listener.onSuccess(data);
//       } else {
//         listener.onError(
//           "Unexpected status code: ${response.statusCode}",
//           response.statusCode,
//         );
//       }
//     } on DioException catch (e) {
//       String message = "Unknown error occurred";
//       int? code;
//
//       if (e.response != null) {
//         message = e.response?.data.toString() ?? "Response error";
//         code = e.response?.statusCode;
//       } else if (e.type == DioExceptionType.connectionTimeout) {
//         message = "Connection timed out";
//       } else if (e.type == DioExceptionType.receiveTimeout) {
//         message = "Receive timeout";
//       } else if (e.type == DioExceptionType.badResponse) {
//         message = "Bad response from server";
//       }
//
//       listener.onError(message, code);
//     } catch (e) {
//       listener.onError("Unexpected error: $e", null);
//     }
//   }
//
//   Future<void> putMultipartRequest<T>({
//     required String url,
//     required Map<String, dynamic> fields,
//     required List<MultipartFile> files,
//     Map<String, String>? headers,
//     required ApiResponseListener<T> listener,
//   }) async {
//     try {
//
//       String? token = GetStorageData().getStorage(GetStorageData.authToken);
//
//       final formData = FormData.fromMap({
//         ...fields,
//         'images': files.length == 1 ? files.first : files,
//       });
//
//       final response = await _dio.put(
//         url,
//         data: formData,
//         options: Options(
//           headers: {
//             "Content-Type": "multipart/form-data",
//             "Authorization": "Bearer $token",
//             if (headers != null) ...headers,
//           },
//         ),
//       );
//
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         final data = response.data;
//         listener.onSuccess(data);
//       } else {
//         listener.onError("Unexpected status code: ${response.statusCode}", response.statusCode);
//       }
//     } on DioException catch (e) {
//       String message = "Unknown error occurred";
//       int? code;
//
//       if (e.response != null) {
//         message = e.response?.data.toString() ?? "Response error";
//         code = e.response?.statusCode;
//       } else if (e.type == DioExceptionType.connectionTimeout) {
//         message = "Connection timed out";
//       } else if (e.type == DioExceptionType.receiveTimeout) {
//         message = "Receive timeout";
//       } else if (e.type == DioExceptionType.badResponse) {
//         message = "Bad response from server";
//       }
//
//       listener.onError(message, code);
//     } catch (e) {
//       listener.onError("Unexpected error: $e", null);
//     }
//   }
//
//   Future<void> deleteRequestWithBody<T>({
//     required String url,
//     Map<String, dynamic>? body,
//     required ApiResponseListener<T> listener,
//   }) async {
//     try {
//       String? token = GetStorageData().getStorage(GetStorageData.authToken);
//
//       Map<String, String> headers = {
//         'Authorization': 'Bearer $token',
//         'Content-Type': 'application/json',
//       };
//
//       final response = await _dio.delete(
//         url,
//         data: body,
//         options: Options(headers: headers),
//       );
//
//       if (response.statusCode == 200 || response.statusCode == 204) {
//         final data = response.data;
//         listener.onSuccess(data);
//       } else {
//         listener.onError("Unexpected status code: ${response.statusCode}", response.statusCode);
//       }
//     } on DioException catch (e) {
//       String message = "Unknown error occurred";
//       int? code;
//
//       if (e.response != null) {
//         message = e.response?.data.toString() ?? "Response error";
//         code = e.response?.statusCode;
//       } else if (e.type == DioExceptionType.connectionTimeout) {
//         message = "Connection timed out";
//       } else if (e.type == DioExceptionType.receiveTimeout) {
//         message = "Receive timeout";
//       } else if (e.type == DioExceptionType.badResponse) {
//         message = "Bad response from server";
//         // print('object===${e.type}');
//         // print('object===${e.error}');
//         // print('object===${e.message}');
//         // print('object===${e.response}');
//         // print('object===${e.requestOptions}');
//         // print('object===${e.response?.data}');
//         // print('object===${e.response?.extra}');
//         // print('object===${e.response?.isRedirect}');
//         // print('object===${e.response?.statusCode}');
//         // print('object===${e.response?.statusMessage}');
//       }
//       listener.onError(message, code);
//     } catch (e) {
//       listener.onError("Unexpected error: $e", null);
//     }
//   }
//
//   /// Added 09/09
//   Future<void> deleteRequest<T>({
//     required String url,
//     required ApiResponseListener<T> listener,
//   }) async {
//     try {
//       String? token = GetStorageData().getStorage(GetStorageData.authToken);
//
//       Map<String, String> headers = {
//         'Authorization': 'Bearer $token',
//         'Content-Type': 'application/json',
//       };
//
//       print("DELETE to: $url");
//       print("Headers: $headers");
//
//       final response = await _dio.delete(
//         url,
//         options: Options(headers: headers),
//       );
//
//       if (response.statusCode == 200 || response.statusCode == 204) {
//         final data = response.data;
//         listener.onSuccess(data);
//       } else {
//         listener.onError("Unexpected status code: ${response.statusCode}", response.statusCode);
//       }
//     } on DioException catch (e) {
//       String message = "Unknown error occurred";
//       int? code;
//
//       if (e.response != null) {
//         message = e.response?.data.toString() ?? "Response error";
//         code = e.response?.statusCode;
//       } else if (e.type == DioExceptionType.connectionTimeout) {
//         message = "Connection timed out";
//       } else if (e.type == DioExceptionType.receiveTimeout) {
//         message = "Receive timeout";
//       } else if (e.type == DioExceptionType.badResponse) {
//         message = "Bad response from server";
//       }
//
//       listener.onError(message, code);
//     } catch (e) {
//       listener.onError("Unexpected error: $e", null);
//     }
//   }
//
//   /// Added 15/09
//   Future<void> patchRequest<T>({
//     required String url,
//     Map<String, dynamic>? body,
//     required ApiResponseListener<T> listener,
//   }) async {
//     try {
//       String? token = GetStorageData().getStorage(GetStorageData.authToken);
//
//       Map<String, String> headers = {
//         'Authorization': 'Bearer $token',
//         'Content-Type': 'application/json',
//       };
//
//       print("PATCH to: $url");
//       print("Headers: $headers");
//       print("Body: $body");
//
//       final response = await _dio.patch(
//         url,
//         data: body,
//         options: Options(headers: headers),
//       );
//
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         final data = response.data;
//         listener.onSuccess(data);
//       } else {
//         listener.onError("Unexpected status code: ${response.statusCode}", response.statusCode);
//       }
//     } on DioException catch (e) {
//       String message = "Unknown error occurred";
//       int? code;
//
//       if (e.response != null) {
//         message = e.response?.data.toString() ?? "Response error";
//         code = e.response?.statusCode;
//       } else if (e.type == DioExceptionType.connectionTimeout) {
//         message = "Connection timed out";
//       } else if (e.type == DioExceptionType.receiveTimeout) {
//         message = "Receive timeout";
//       } else if (e.type == DioExceptionType.badResponse) {
//         message = "Bad response from server";
//       }
//
//       listener.onError(message, code);
//     } catch (e) {
//       listener.onError("Unexpected error: $e", null);
//     }
//   }
// }
//
//
// void _handleError(DioException e, ApiResponseListener listener) {
//     String message = "Unknown error occurred";
//     int? code;
//
//     if (e.response != null) {
//       message = e.response?.data.toString() ?? "Response error";
//       code = e.response?.statusCode;
//     } else if (e.type == DioExceptionType.connectionTimeout) {
//       message = "Connection timed out";
//     } else if (e.type == DioExceptionType.receiveTimeout) {
//       message = "Receive timeout";
//     } else if (e.type == DioExceptionType.badResponse) {
//       message = "Bad response from server";
//     }
//
//     listener.onError(message, code);
//   }
//
// // Future<void> postMultipartRequest1<T>({
// //   required String url,
// //   bool? isProfileUrl,
// //   required Map<String, dynamic> fields,
// //   required List<MultipartFile> files,
// //   Map<String, String>? headers,
// //   required ApiResponseListener<T> listener,
// // }) async {
// //   try {
// //     String? token = GetStorageData().getStorage(GetStorageData.authToken);
// //
// //     print("getToken====>>>>>$token");
// //
// //     final formData = FormData();
// //     fields.forEach((key, value) {
// //       formData.fields.add(MapEntry(key, value.toString()));
// //     });
// //     for (var file in files) {
// //       /// Added 08/09
// //       formData.files.add(MapEntry((isProfileUrl?? false) ? 'profileImage' : 'images', file));
// //     }
// //
// //     final response = await _dio.post(
// //       url,
// //       data: formData,
// //       options: Options(
// //         headers: {
// //           "Content-Type": "multipart/form-data",
// //           "Authorization": "Bearer $token",
// //           if (headers != null) ...headers,
// //         },
// //       ),
// //     );
// //
// //     if (response.statusCode == 200 || response.statusCode == 201) {
// //       final data = response.data;
// //       listener.onSuccess(data);
// //     } else {
// //       listener.onError(
// //         "Unexpected status code: ${response.statusCode}",
// //         response.statusCode,
// //       );
// //     }
// //   } on DioException catch (e) {
// //     _handleError(e, listener);
// //   } catch (e) {
// //     listener.onError("Unexpected error: $e", null);
// //   }
// // }
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:ege_main_app/utils/storage.dart';
import 'api_listener.dart';

class ApiClient {
  final Dio _dio = Dio(BaseOptions(
    connectTimeout: Duration(seconds: 10),
    receiveTimeout: Duration(seconds: 30),
    // receiveTimeout: Duration(seconds: 10),
    contentType: 'application/json',
  ));

  Future<void> getRequest<T>({
    required String url,
    Map<String, dynamic>? queryParams,
    required ApiResponseListener<T> listener,
  }) async {
    try {
      /// todo: temper token added
      String? token = GetStorageData().getStorage(GetStorageData.authToken);

      Map<String, String>? headers = token == null
          ? {}
          : {'Authorization': 'Bearer $token'};
      print("getToken====>>>>>$token");

      final response = await _dio.get(
        url, queryParameters: queryParams, options: Options(headers: headers),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        listener.onSuccess(data);
      } else {
        listener.onError("Unexpected status code: ${response.statusCode}",
          response.statusCode,);
      }
    } on DioException catch (e) {
      _handleError(e, listener);
    } catch (e) {
      listener.onError("Unexpected error: $e", null);
    }
  }

  Future<void> postRequest<T>({
    required String url,
    Map<String, dynamic>? body,
    required ApiResponseListener<T> listener,
  }) async {
    try {
      String? token = GetStorageData().getStorage(GetStorageData.authToken);
      Map<String, String>? headers = {
        'Authorization': 'Bearer $token',
      };

      print("POST to: $url");
      print("Headers: $headers");
      print("Token: $token");
      print("Body: $body");

      final response = await _dio.post(
        url,
        data: body,
        options: Options(headers: headers),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;

        print("token====>>>>>${response.data}");

        listener.onSuccess(data);
      } else {
        listener.onError(
          "Unexpected status code: ${response.statusCode}",
          response.statusCode,
        );
      }
    } on DioException catch (e) {
      _handleError(e, listener);
    } catch (e) {
      listener.onError("Unexpected error: $e", null);
    }
  }

  /// Added 16/09 Changed
  Future<void> postMultipartRequest<T>({
    required String url,
    bool? isProfileUrl,
    required Map<String, dynamic> fields,
    required List<MultipartFile> files,
    List<MultipartFile>? vehiclePhotos,
    MultipartFile? rcBook,
    Map<String, String>? headers,
    required ApiResponseListener<T> listener,
  }) async {
    try {
      String? token = GetStorageData().getStorage(GetStorageData.authToken);

      print("getToken====>>>>>$token");

      final formData = FormData();

      fields.forEach((key, value) {
        formData.fields.add(MapEntry(key, value.toString()));
      });

      for (var file in files) {
        formData.files.add(MapEntry(
          (isProfileUrl ?? false) ? 'profileImage' : 'images',
          file,
        ));
      }

      if (vehiclePhotos != null && vehiclePhotos.isNotEmpty) {
        for (var photo in vehiclePhotos) {
          formData.files.add(MapEntry('vehiclePhotos', photo));
        }
      }

      if (rcBook != null) {
        formData.files.add(MapEntry('rcBook', rcBook));
      }

      final response = await _dio.post(
        url,
        data: formData,
        options: Options(
          headers: {
            "Content-Type": "multipart/form-data",
            "Authorization": "Bearer $token",
            if (headers != null) ...headers,
          },
        ),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        listener.onSuccess(data);
      } else {
        listener.onError(
          "Unexpected status code: ${response.statusCode}",
          response.statusCode,
        );
      }
    } on DioException catch (e) {
      _handleError(e, listener);
    } catch (e) {
      listener.onError("Unexpected error: $e", null);
    }
  }

  /// Added 08/09
  Future<MultipartFile> createMultipartFile(String path,
      {String? fieldName}) async {
    final file = File(path);
    return await MultipartFile.fromFile(
      file.path,
      filename: file.uri.pathSegments.last,
    );
  }

  /// N. 05/07
  Future<void> putRequest<T>({
    required String url,
    Map<String, dynamic>? body,
    required ApiResponseListener<T> listener,
  }) async {
    try {
      String? token = GetStorageData().getStorage(GetStorageData.authToken);

      Map<String, String>? headers = {
        'Authorization': 'Bearer $token',
      };

      print("PUT to: $url");
      print("Headers: $headers");
      print("Token: $token");
      print("Body: $body");

      final response = await _dio.put(
        url,
        data: body,
        options: Options(headers: headers),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        listener.onSuccess(data);
      } else {
        listener.onError(
          "Unexpected status code: ${response.statusCode}",
          response.statusCode,
        );
      }
    } on DioException catch (e) {
      _handleError(e, listener);
    } catch (e) {
      listener.onError("Unexpected error: $e", null);
    }
  }

  Future<void> putMultipartRequest<T>({
    required String url,
    required Map<String, dynamic> fields,
    required List<MultipartFile> files,
    Map<String, String>? headers,
    required ApiResponseListener<T> listener,
  }) async {
    try {
      String? token = GetStorageData().getStorage(GetStorageData.authToken);

      final formData = FormData.fromMap({
        ...fields,
        'images': files.length == 1 ? files.first : files,
      });

      final response = await _dio.put(
        url,
        data: formData,
        options: Options(
          headers: {
            "Content-Type": "multipart/form-data",
            "Authorization": "Bearer $token",
            if (headers != null) ...headers,
          },
        ),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        listener.onSuccess(data);
      } else {
        listener.onError("Unexpected status code: ${response.statusCode}",
            response.statusCode);
      }
    } on DioException catch (e) {
      _handleError(e, listener);
    } catch (e) {
      listener.onError("Unexpected error: $e", null);
    }
  }

  Future<void> deleteRequestWithBody<T>({
    required String url,
    Map<String, dynamic>? body,
    required ApiResponseListener<T> listener,
  }) async {
    try {
      String? token = GetStorageData().getStorage(GetStorageData.authToken);

      Map<String, String> headers = {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      };

      final response = await _dio.delete(
        url,
        data: body,
        options: Options(headers: headers),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        final data = response.data;
        listener.onSuccess(data);
      } else {
        listener.onError("Unexpected status code: ${response.statusCode}",
            response.statusCode);
      }
    } on DioException catch (e) {
      _handleError(e, listener);
    } catch (e) {
      listener.onError("Unexpected error: $e", null);
    }
  }

  /// Added 09/09
  Future<void> deleteRequest<T>({
    required String url,
    required ApiResponseListener<T> listener,
  }) async {
    try {
      String? token = GetStorageData().getStorage(GetStorageData.authToken);

      Map<String, String> headers = {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      };

      print("DELETE to: $url");
      print("Headers: $headers");

      final response = await _dio.delete(
        url,
        options: Options(headers: headers),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        final data = response.data;
        listener.onSuccess(data);
      } else {
        listener.onError("Unexpected status code: ${response.statusCode}",
            response.statusCode);
      }
    } on DioException catch (e) {
      _handleError(e, listener);
    } catch (e) {
      listener.onError("Unexpected error: $e", null);
    }
  }

  /// Added 15/09
  Future<void> patchRequest<T>({
    required String url,
    Map<String, dynamic>? body,
    required ApiResponseListener<T> listener,
  }) async {
    try {
      String? token = GetStorageData().getStorage(GetStorageData.authToken);

      Map<String, String> headers = {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      };

      print("PATCH to: $url");
      print("Headers: $headers");
      print("Body: $body");

      final response = await _dio.patch(
        url,
        data: body,
        options: Options(headers: headers),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        listener.onSuccess(data);
      } else {
        listener.onError("Unexpected status code: ${response.statusCode}",
            response.statusCode);
      }
    } on DioException catch (e) {
      _handleError(e, listener);
    }

    Future<void> patchMultipartRequest<T>({
      required String url,
      required Map<String, dynamic> fields,
      List<MultipartFile>? files,
      Map<String, String>? headers,
      required ApiResponseListener<T> listener,
    }) async {
      try {
        String? token = GetStorageData().getStorage(GetStorageData.authToken);

        final formData = FormData();

        fields.forEach((key, value) {
          formData.fields.add(MapEntry(key, value.toString()));
        });

        if (files != null && files.isNotEmpty) {
          for (var file in files) {
            formData.files.add(MapEntry('photo', file));
          }
        }

        final response = await _dio.patch(
          url,
          data: formData,
          options: Options(
            headers: {
              "Content-Type": "multipart/form-data",
              "Authorization": "Bearer $token",
              if (headers != null) ...headers,
            },
          ),
        );

        if (response.statusCode == 200 || response.statusCode == 201) {
          final data = response.data;
          listener.onSuccess(data);
        } else {
          listener.onError("Unexpected status code: ${response.statusCode}",
              response.statusCode);
        }
      } on DioException catch (e) {
        _handleError(e, listener);
      } catch (e) {
        listener.onError("Unexpected error: $e", null);
      }
    }
  }

  Future<void> patchMultipartRequest<T>({
    required String url,
    required Map<String, dynamic> fields,
    MultipartFile? photo,
    Map<String, String>? headers,
    required ApiResponseListener<T> listener,
  }) async {
    try {
      String? token = GetStorageData().getStorage(GetStorageData.authToken);

      final formData = FormData();

      fields.forEach((key, value) {
        formData.fields.add(MapEntry(key, value.toString()));
      });

      if (photo != null) {
        formData.files.add(MapEntry('photo', photo));
      }

      final response = await _dio.patch(
        url, data: formData,
        options: Options(
          headers: {
            "Content-Type": "multipart/form-data",
            "Authorization": "Bearer $token",
            if (headers != null) ...headers,
          },
        ),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        listener.onSuccess(data);
      } else {
        listener.onError("Unexpected status code: ${response.statusCode}", response.statusCode);
      }
    } on DioException catch (e) {
      _handleError(e, listener);
    } catch (e) {
      listener.onError("Unexpected error: $e", null);
    }
  }

}

extension ApiClientUploads on ApiClient {
  /// Upload a single file with a custom field name and optional extra fields.
  /// Example: fieldName = 'governmentIdImage'
  Future<void> postMultipartSingleFile<T>({
    required String url,
    required String fieldName,
    required MultipartFile file,
    Map<String, dynamic>? fields,
    Map<String, String>? headers,
    required ApiResponseListener<T> listener,
  }) async {
    try {
      String? token = GetStorageData().getStorage(GetStorageData.authToken);

      final formData = FormData();
      if (fields != null) {
        fields.forEach((key, value) {
          formData.fields.add(MapEntry(key, value.toString()));
        });
      }
      formData.files.add(MapEntry(fieldName, file));

      final response = await _dio.post(
        url,
        data: formData,
        options: Options(
          headers: {
            "Content-Type": "multipart/form-data",
            "Authorization": "Bearer $token",
            if (headers != null) ...headers,
          },
        ),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        listener.onSuccess(data);
      } else {
        listener.onError(
          "Unexpected status code: ${response.statusCode}",
          response.statusCode,
        );
      }
    } on DioException catch (e) {
      _handleError(e, listener);
    } catch (e) {
      listener.onError("Unexpected error: $e", null);
    }
  }
}

void _handleError(DioException e, ApiResponseListener listener) {
  String message = "Unknown error occurred";
  int? code;

  if (e.response != null) {
    message = e.response?.data.toString() ?? "Response error";
    code = e.response?.statusCode;
  } else if (e.type == DioExceptionType.connectionTimeout) {
    message = "Connection timed out";
  } else if (e.type == DioExceptionType.receiveTimeout) {
    message = "Receive timeout";
  } else if (e.type == DioExceptionType.badResponse) {
    message = "Bad response from server";
  }

  listener.onError(message, code);
}
