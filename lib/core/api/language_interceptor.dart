import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../localization/locale_provider.dart';

class LanguageInterceptor extends Interceptor {
  final Ref ref;

  LanguageInterceptor(this.ref);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final locale = ref.read(localeProvider);
    options.headers['Accept-Language'] = locale.languageCode;
    super.onRequest(options, handler);
  }
}
