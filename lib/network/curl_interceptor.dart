import 'package:dio/dio.dart';

class CurlInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final buffer = StringBuffer();

    buffer.write("curl --location '${options.uri}'");

    options.headers.forEach((key, value) {
      buffer.write(" --header '$key: $value'");
    });

    if (options.data != null &&
        options.data.toString().isNotEmpty &&
        options.data.toString() != '{}') {
      buffer.write(" --data-raw '${options.data}'");
    }

    final curlCommand = buffer.toString();

    // ✅ Print as a single line to avoid I/flutter prefix per line
    print("\n📡 CURL: $curlCommand\n");

    handler.next(options);
  }
}
