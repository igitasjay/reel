// import 'dart:async';
// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter/material.dart' show debugPrint;
// import 'package:flip/app/core/helpers/device_info.helper.dart';
// import 'package:flip/app/helpers/loaction.helper.dart';
// import 'package:flip/app/helpers/local_storage.helper.dart';
// import 'package:http/http.dart' as http;
// import 'package:http_parser/http_parser.dart';
// import 'package:path/path.dart' as path;
// import 'endpoints.helper.dart' show EndpointsHelper;

// class ApiService {
//   final String baseUrl = EndpointsHelper.baseUrl;
//   final LocalStorageHelper _localStorageService;

//   ApiService(

//     this._localStorageService,
//   );

//   Future<Map<String, String>> _buildHeaders({bool isMultipart = false}) async {
//     final deviceInfo = await _deviceInfoService.getDeviceInfo();
//     final geoInfo = await _geoLocationService.getGeoLocation();
//     final token = await _localStorageService.getToken();
//     final headers = {
//       'model': deviceInfo!['device'] ?? '',
//       'Device-Model': deviceInfo['device'] ?? '',
//       'device': deviceInfo['device'] ?? '',
//       'deviceID': deviceInfo['deviceId'] ?? '',
//       'os': deviceInfo['os'] ?? '',
//       'OS-Version': deviceInfo['osVersion'] ?? '',
//       'Country': geoInfo['country'] ?? '',
//       'Region': geoInfo['region'] ?? '',
//       'City': geoInfo['city'] ?? '',
//       'ISP': geoInfo['isp'] ?? '',
//       if (!isMultipart) 'Content-Type': 'application/json',
//     };

//     if (token != null) {
//       headers['Authorization'] = 'Bearer $token';
//     }

//     debugPrint('Headers: ${headers.toString()}');
//     return headers;
//   }

//   Future<Map<String, dynamic>> get({
//     required String endpoint,
//     bool forceRefresh = false,
//   }) async {
//     final headers = await _buildHeaders();
//     if (forceRefresh) {
//       headers['Cache-Control'] = 'no-cache';
//       headers['Pragma'] = 'no-cache';
//       headers['If-Modified-Since'] = '0';
//     }
//     try {
//       final response = await http
//           .get(Uri.parse(baseUrl + endpoint), headers: headers)
//           .timeout(
//             const Duration(seconds: 50),
//             onTimeout: () {
//               throw ('Timeout Exception');
//             },
//           );
//       return _processResponse(response);
//     } catch (e) {
//       throw Exception('Failed to make GET request: $e');
//     }
//   }

//   Future<Map<String, dynamic>> post({
//     required String endpoint,
//     required Map<String, dynamic> body,
//   }) async {
//     debugPrint('POST body: ${body.toString()}');
//     final headers = await _buildHeaders();
//     try {
//       final response = await http
//           .post(
//             Uri.parse(baseUrl + endpoint),
//             headers: headers,
//             body: json.encode(body),
//           )
//           .timeout(
//             const Duration(seconds: 50),
//             onTimeout: () {
//               throw ('Timeout Exception');
//             },
//           );
//       return _processResponse(response);
//     } on Exception {
//       rethrow;
//     } catch (e) {
//       throw Exception(e);
//     }
//   }

//   // New method for multipart requests with file uploads
//   Future<Map<String, dynamic>> postMultipart({
//     required String endpoint,
//     required Map<String, dynamic> fields,
//     required List<File> files,
//     required String fileField,
//     Function(double)? onProgress,
//   }) async {
//     try {
//       // Get headers but don't set Content-Type
//       final headers = await _buildHeaders(isMultipart: true);

//       final uri = Uri.parse(baseUrl + endpoint);
//       final request = http.MultipartRequest('POST', uri);

//       // Add all headers
//       request.headers.addAll(headers);

//       // Add text fields, including support for List values
//       fields.forEach((key, value) {
//         if (value is List) {
//           for (var item in value) {
//             request.fields['$key[]'] = item.toString();
//           }
//         } else {
//           request.fields[key] = value.toString();
//         }
//       });

//       debugPrint('Multipart fields: ${request.fields}');

//       // Add files
//       debugPrint('Uploading ${files.length} files for field: $fileField');
//       for (var file in files) {
//         final fileName = path.basename(file.path);
//         final extension = path.extension(fileName).toLowerCase();

//         // Determine content type
//         String contentType = 'application/octet-stream';
//         if (extension == '.jpg' || extension == '.jpeg') {
//           contentType = 'image/jpeg';
//         } else if (extension == '.png') {
//           contentType = 'image/png';
//         } else if (extension == '.pdf') {
//           contentType = 'application/pdf';
//         }

//         final multipartFile = await http.MultipartFile.fromPath(
//           fileField,
//           file.path,
//           filename: fileName,
//           contentType: MediaType.parse(contentType),
//         );

//         request.files.add(multipartFile);
//         debugPrint('Added file: ${file.path}');
//       }

//       // Send the request
//       debugPrint('Sending multipart request to: $uri');
//       final streamedResponse = await request.send().timeout(
//         const Duration(seconds: 180),
//         onTimeout: () {
//           throw ('Timeout Exception on file upload');
//         },
//       );

//       // Track progress if needed
//       if (onProgress != null) {
//         final totalBytes = streamedResponse.contentLength ?? 0;
//         int byteCount = 0;

//         Stream<List<int>> streamWithProgress = streamedResponse.stream
//             .transform(
//               StreamTransformer.fromHandlers(
//                 handleData: (data, sink) {
//                   byteCount += data.length;
//                   onProgress(totalBytes > 0 ? byteCount / totalBytes : 0);
//                   sink.add(data);
//                 },
//               ),
//             );

//         final response = await http.Response.fromStream(
//           http.StreamedResponse(
//             streamWithProgress,
//             streamedResponse.statusCode,
//             contentLength: streamedResponse.contentLength,
//             headers: streamedResponse.headers,
//             isRedirect: streamedResponse.isRedirect,
//             persistentConnection: streamedResponse.persistentConnection,
//             reasonPhrase: streamedResponse.reasonPhrase,
//             request: streamedResponse.request,
//           ),
//         );
//         return _processResponse(response);
//       } else {
//         final response = await http.Response.fromStream(streamedResponse);
//         return _processResponse(response);
//       }
//     } catch (e) {
//       debugPrint('Multipart request error: $e');
//       throw Exception('Failed to upload files: $e');
//     }
//   }

//   Future<Map<String, dynamic>> patch({
//     required String endpoint,
//     required Map<String, dynamic> body,
//   }) async {
//     final headers = await _buildHeaders();
//     debugPrint('PATCH body: ${body.toString()}');

//     try {
//       final response = await http
//           .patch(
//             Uri.parse(baseUrl + endpoint),
//             headers: headers,
//             body: json.encode(body),
//           )
//           .timeout(
//             const Duration(seconds: 50),
//             onTimeout: () {
//               throw ('Timeout Exception');
//             },
//           );
//       return _processResponse(response);
//     } on Exception {
//       rethrow;
//     } catch (e) {
//       throw Exception(e);
//     }
//   }

//   Future<Map<String, dynamic>> put({
//     required String endpoint,
//     required Map<String, dynamic> body,
//   }) async {
//     debugPrint('PUT body: ${body.toString()}');
//     final headers = await _buildHeaders();

//     try {
//       final response = await http
//           .put(
//             Uri.parse(baseUrl + endpoint),
//             headers: headers,
//             body: json.encode(body),
//           )
//           .timeout(
//             const Duration(seconds: 50),
//             onTimeout: () {
//               throw ('Timeout Exception');
//             },
//           );
//       return _processResponse(response);
//     } on Exception {
//       rethrow;
//     } catch (e) {
//       throw Exception(e);
//     }
//   }

//   Future<Map<String, dynamic>> delete({required String endpoint}) async {
//     final headers = await _buildHeaders();

//     try {
//       final response = await http
//           .delete(Uri.parse(baseUrl + endpoint), headers: headers)
//           .timeout(
//             const Duration(seconds: 50),
//             onTimeout: () {
//               throw ('Timeout Exception');
//             },
//           );
//       return _processResponse(response);
//     } on Exception {
//       rethrow;
//     } catch (e) {
//       throw Exception(e);
//     }
//   }

//   Map<String, dynamic> _processResponse(http.Response response) {
//     debugPrint('Status Code: ${response.statusCode}');
//     debugPrint('Raw Response Body: ${response.body}');

//     if (response.statusCode < 200 || response.statusCode >= 300) {
//       try {
//         final data = json.decode(response.body);
//         throw Exception(data['message'] ?? 'API Error: ${response.statusCode}');
//       } catch (e) {
//         throw Exception(
//           'Server error: ${response.statusCode} - ${response.body}',
//         );
//       }
//     }

//     if (response.body.isEmpty) {
//       throw Exception('Empty response body');
//     }

//     try {
//       final data = json.decode(response.body);
//       if (data is! Map<String, dynamic>) {
//         throw Exception('Unexpected response format: $data');
//       }
//       debugPrint('Decoded Data: $data');
//       return data;
//     } catch (e) {
//       debugPrint('JSON Decode Error: $e');
//       throw Exception('Failed to parse response: ${response.body}');
//     }
//   }
// }
