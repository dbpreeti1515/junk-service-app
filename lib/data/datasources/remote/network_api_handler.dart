// import 'dart:async';
// import 'dart:convert';
// import 'dart:io';

// import 'package:http/http.dart' as http;
// import 'package:image_picker/image_picker.dart';
// import 'package:junk_removal_user/data/exception/app_exception.dart';
// import 'package:junk_removal_user/features/chat_module/view/widgets/chat_helper.dart';



// typedef MapSS = Map<String, String>;
// typedef ResponseType = Map<String, dynamic>;
// enum HttpMethod { get, post, put, delete }

// class NetworkApiServices {
//   //? -- Trilok Methods
//   // -- Method to build the full URL with query parameters
//   Future sendHttpRequestTrilok({
//     required Uri url,
//     required HttpMethod method,
//     MapSS? body,
//     Map<String, String>? queryParams,
//     String? id,
//   }) async {
//     // Append ID if provided
//     if (id != null) {
//       url = Uri.parse(url.toString() + id);
//     }

//     // Add query parameters if provided
//     if (queryParams != null && queryParams.isNotEmpty) {
//       url = url.replace(queryParameters: queryParams);
//     }

//     if (body != null) (body).log(url.path);

//     dynamic responseJson;
//     final getHeader = await UserPreferences().getHeader();

//     try {
//       // Create request based on HTTP method
//       final http.Request request = _createHttpRequest(
//         method: method,
//         url: url,
//         body: body,
//         headers: getHeader,
//       );

//       // Send the request
//       http.StreamedResponse streamedResponse =
//           await request.send().timeout(const Duration(seconds: 30));
//       http.Response response = await http.Response.fromStream(streamedResponse);

//       // Log the response status code and path
//       print(response.statusCode);
//       response.statusCode.log(response.request!.url.path.toString());

//       // Handle response
//       responseJson = _handleResponse(response);
//       print(responseJson);

//       return responseJson;
//     } on SocketException {
//       throw FetchDataException("No Internet Connection");
//     } on TimeoutException {
//       throw FetchDataException("Request timed out. Please try again later.");
//     } catch (e) {
//       // Log any other exceptions
//       print('Exception: $e'); // Log the exact error
//       // Log the type of error if possible
//       print("///////////////////////////////////////////");
//       if (e is FetchDataException) {
//         print(
//             'FetchDataException: ${e.message}'); // log the specific error message
//       }
//       throw FetchDataException("An error occurred: $e");
//     }
//   }

// // Helper function to create the request
//   http.Request _createHttpRequest({
//     required HttpMethod method,
//     required Uri url,
//     MapSS? body,
//     required Map<String, String> headers,
//   }) {
//     late final http.Request request;

//     switch (method) {
//       case HttpMethod.get:
//         request = http.Request('GET', url);
//         break;
//       case HttpMethod.post:
//         request = http.Request('POST', url);
//         if (body != null) {
//           request.bodyFields = body;
//         }
//         break;
//       case HttpMethod.put:
//         request = http.Request('PUT', url);
//         if (body != null) {
//           request.bodyFields = body;

//           // request.body = json.encode(body);
//         }
//         break;
//       case HttpMethod.delete:
//         request = http.Request('DELETE', url);
//         if (body != null) {
//           request.bodyFields = body;
//         }
//         break;
//     }

//     request.headers.addAll(headers);
//     return request;
//   }

// // Helper function to handle response
//   dynamic _handleResponse(http.Response response) {
//     // Check if response status code indicates success
//     if (response.statusCode >= 200 && response.statusCode < 500) {
//       return jsonDecode(response.body); // Assuming the response is JSON
//     } else {
//       // Handle error cases
//       _logError(response);

//       // Attempt to extract error message from response body (if present)
//       try {
//         final responseJson = jsonDecode(response.body);
//         // Check if the response contains a 'status' of 'error' and a 'message'
//         if (responseJson['status'] == 'error' &&
//             responseJson['message'] != null) {
//           // Throw an exception with the error message from the response
//           throw FetchDataException(responseJson['message']);
//         }
//       } catch (e) {
//         // If decoding fails or message is not present, fallback to generic error message
//         throw FetchDataException(
//             "Failed to fetch data. Status code: ${response.statusCode}");
//       }

//       // If no specific message is found, throw a default exception
//       throw FetchDataException(
//           "Failed to fetch data. Status code: ${response.statusCode}");
//     }
//   }

// // Log error response for debugging purposes
//   void _logError(http.Response response) {
//     print('Error response: ${response.statusCode}');
//     print('Response body: ${response.body}');
//   }

//   //? -- Rajat Methods
//   Future<Uri> buildUri(
//     Uri uri,
//     Map<String, String>? queryParams, {
//     String? id, // Optional ID to append to the path
//   }) async {
//     // Append the ID to the path if provided
//     if (id != null && id.isNotEmpty) {
//       final pathWithId = '${uri.path}/$id';
//       uri = uri.replace(path: pathWithId);
//     }

//     // Add query parameters if provided
//     if (queryParams != null && queryParams.isNotEmpty) {
//       return uri.replace(queryParameters: queryParams);
//     }

//     return uri;
//   }

//   // SEND HTTP REQUEST WITH HEADER
//   Future sendHttpRequest({
//     required Uri url,
//     required HttpMethod method,
//     MapSS? body,
//     Map<String, String>? queryParams,
//   }) async {
//     final uri = url;
//     print(uri);
//     if (body != null) (body).log(uri.path);
//     dynamic responseJson;
//     final getHeader = await UserPreferences().getHeader();
//     try {
//       late final http.Request request;
//       switch (method) {
//         case HttpMethod.get:
//           request = http.Request('GET', uri);
//           request.headers.addAll(getHeader);
//           break;
//         case HttpMethod.post:
//           request = http.Request('POST', uri);
//           if (body != null) {
//             request.bodyFields = body;
//           }
//           request.headers.addAll(getHeader);
//           break;
//         case HttpMethod.put:
//           request = http.Request('PUT', uri);
//           request.body = json.encode(body);
//           request.headers.addAll(getHeader);
//           break;
//         case HttpMethod.delete:
//           request = http.Request('DELETE', uri);
//           if (body != null) {
//             request.bodyFields = body;
//           }
//           request.headers.addAll(getHeader);
//           break;
//       }
//       request.headers.log("Header");
//       http.StreamedResponse streamedResponse =
//           await request.send().timeout(const Duration(seconds: 30));
//       http.Response response = await http.Response.fromStream(streamedResponse);
//       response.body.log(uri.path);
//       responseJson = errorHandling(response);
//       (response.statusCode).log(response.request!.url.path.toString());
//       print(responseJson);
//       return responseJson;
//     } on SocketException {
//       throw FetchDataException("No Internet Connection");
//     } on TimeoutException {
//       throw FetchDataException("Request timed out. Please try again later.");
//     }
//   }

// // SEND HTTP REQUEST WITHOUT HEADER
//   Future sendHttpRequestWithoutToken({
//     required Uri url,
//     required HttpMethod method,
//     MapSS? body,
//   }) async {
//     final uri = url;
//     if (body != null) (body).log(uri.path);
//     dynamic responseJson;
//     try {
//       late final http.Request request;
//       switch (method) {
//         case HttpMethod.get:
//           request = http.Request('GET', uri);
//           break;
//         case HttpMethod.post:
//           request = http.Request('POST', uri);
//           if (body != null) {
//             request.bodyFields = body;
//           }
//           break;
//         case HttpMethod.put:
//           request = http.Request('PUT', uri);
//           request.body = json.encode(body);
//           break;
//         case HttpMethod.delete:
//           request = http.Request('DELETE', uri);
//           if (body != null) {
//             request.bodyFields = body;
//           }
//           break;
//       }
//       request.headers.addAll({'Accept': 'application/json'});
//       http.StreamedResponse streamedResponse = await request.send();
//       http.Response response = await http.Response.fromStream(streamedResponse);
//       response.body.log();
//       (response.statusCode).log(response.request!.url.path.toString());
//       //return _handleResponse(response);
//       responseJson = errorHandling(response);
//       return responseJson;
//     } on SocketException {
//       throw FetchDataException("No Internet Connection");
//     }
//   }

//   // Method to send a multipart request with both data and a file
//   Future<Map<String, dynamic>> sendMultipartRequest({
//     required Uri url,
//     Map<String, XFile>? file,
//     Map<String, String>? data,
//     bool includeHeader = true,
//   }) async {
//     if (data != null) (data).toString().log(url.path);
//     final request = http.MultipartRequest("POST", url);

//     if (data != null) {
//       request.fields.addAll(data);
//     }

//     // Add headers
//     if (includeHeader) {
//       final getHeader = await UserPreferences().getHeader();
//       request.headers.addAll(getHeader);
//     }

//     if (file != null) {
//       for (var entries in file.entries) {
//         var data = entries.value;
//         final fileStream = http.ByteStream(data.openRead());
//         final fileLength = await data.length();
//         final multipartFile = http.MultipartFile(
//           entries.key,
//           fileStream,
//           fileLength,
//           filename: data.path.split('/').last,
//         );
//         request.files.add(multipartFile);
//       }
//     }

//     try {
//       final streamedResponse = await request.send();
//       final response = await http.Response.fromStream(streamedResponse);
//       //response.body.log();
//       final responseJson = errorHandling(response);
//       response.statusCode.log(response.request!.url.path.toString());
//       return responseJson;
//     } on SocketException {
//       throw FetchDataException("No Internet Connection");
//     }
//   }

//   // ERROR HANDLING
//   Map<String, dynamic> errorHandling(http.Response response) {
//     final code = response.statusCode;
//     dynamic responseJson = code != 500 ? jsonDecode(response.body) : null;
//     switch (response.statusCode) {
//       case 200:
//         return responseJson;
//       case 201:
//         return responseJson;
//       case 400:
//       case 401:
//       case 404:
//         throw ApiException(responseJson['message']);
//       case 500:
//         throw InternalSeverException("");
//       default:
//         throw Exception('Failed to load data: ${response.statusCode}');
//     }
//   }
// }

