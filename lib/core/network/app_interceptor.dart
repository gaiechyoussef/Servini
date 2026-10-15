import 'dart:convert';
import 'dart:developer' as developer;
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/core/shared_preferences_manager/shared_preferences_manager.dart';

class GraphQLInterceptorLink extends Link {
  final Link _link;
  final void Function(Request request)? onRequest;
  final void Function(Response response)? onResponse;
  final void Function(dynamic error)? onError;
  final bool showLoading;

  GraphQLInterceptorLink({
    required Link link,
    this.onRequest,
    this.onResponse,
    this.onError,
    this.showLoading = true,
  }) : _link = link;

  /// 🔑 Getter that fetches the token from SharedPreferencesManager
  Future<String?> get _token async {
    final token = SharedPreferencesManager.getString(tokenKey);
    return token;
  }

  /// 🔑 Getter that fetches the storeID from SharedPreferencesManager
  Future<String?> get _storeId async {
    final storeId = SharedPreferencesManager.getString(storeIdKey);
    return storeId;
  }

  String _prettyJson(dynamic json) {
    try {
      return const JsonEncoder.withIndent('  ').convert(json);
    } catch (e) {
      return json.toString();
    }
  }

  void _log(String message) {
    // Use dart:developer log to avoid ANSI codes
    developer.log(message, name: 'GraphQL');
  }

  @override
  Stream<Response> request(Request request, [NextLink? forward]) async* {
    final operationName = request.operation.operationName ?? 'UnnamedOperation';
    final timestamp = DateTime.now().toString().split('.')[0];

    // Show loading indicator if enabled
    if (showLoading) {
      EasyLoading.show();
    }

    if (onRequest != null) {
      onRequest!(request);
    }

    // Fetch credentials
    final token = await _token;
    final storeID = await _storeId;

    // Build headers for the actual request
    final actualHeaders = {
      'Accept': 'application/graphql-response+json',
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
      if (storeID != null) 'x-store-id': storeID,
    };

    // Log REQUEST
    final requestLog = StringBuffer();
    requestLog.writeln('');
    requestLog.writeln('🚀 [$timestamp] $operationName');
    requestLog.writeln('━' * 80);

    // Headers (truncated for security)
    requestLog.writeln('📋 Headers:');
    requestLog.writeln(
        '  • Authorization: ${token != null ? "Bearer ${token.substring(0, 20)}..." : "None"}');
    requestLog.writeln('  • Store ID: ${storeID ?? "None"}');

    // Variables
    if (request.variables.isNotEmpty) {
      requestLog.writeln('🔢 Variables: ${_prettyJson(request.variables)}');
    }

    // Query (extract the actual GraphQL string)
    final queryString = request.operation.document
        .toString()
        .replaceAll(RegExp(r'\x1B\[[0-9;]*[a-zA-Z]'), '') // Remove ANSI
        .replaceAll(RegExp(r'\s+'), ' ') // Collapse whitespace
        .trim();
    requestLog.writeln(
        '📝 Query: ${queryString.substring(0, queryString.length > 100 ? 100 : queryString.length)}${queryString.length > 100 ? "..." : ""}');

    _log(requestLog.toString());

    final modifiedRequest = request.updateContextEntry<HttpLinkHeaders>(
      (existingHeaders) => HttpLinkHeaders(
        headers: {
          ...actualHeaders,
          ...?existingHeaders?.headers,
        },
      ),
    );

    try {
      await for (final response in _link.request(modifiedRequest, forward)) {
        // Dismiss loading indicator if enabled
        if (showLoading) {
          EasyLoading.dismiss();
        }

        if (onResponse != null) {
          onResponse!(response);
        }

        // Log RESPONSE
        final responseLog = StringBuffer();
        responseLog.writeln('✅ [$timestamp] $operationName');
        responseLog.writeln('━' * 80);

        // Check for errors
        if (response.errors != null && response.errors!.isNotEmpty) {
          responseLog.writeln('❌ Errors (${response.errors!.length}):');
          for (var i = 0; i < response.errors!.length; i++) {
            final error = response.errors![i];
            responseLog.writeln('  ${i + 1}. ${error.message}');
            if (error.path != null) {
              responseLog.writeln('     Path: ${error.path!.join(" > ")}');
            }
          }

          if (onError != null) {
            onError!(response.errors);
          }
        } else {
          responseLog.writeln('✨ Success');
        }

        // Response data
        if (response.data != null) {
          final dataKeys = (response.data as Map)
              .keys
              .where((k) => k != '__typename')
              .toList();
          responseLog.writeln('📦 Data fields: ${dataKeys.join(", ")}');
          responseLog.writeln('📦 Response:\n${_prettyJson(response.data)}');
        }

        responseLog.writeln('━' * 80);
        responseLog.writeln('');

        _log(responseLog.toString());

        yield response;
      }
    } catch (error, stackTrace) {
      // Dismiss loading indicator on error if enabled
      if (showLoading) {
        EasyLoading.dismiss();
      }

      // Log ERROR
      final errorLog = StringBuffer();
      errorLog.writeln('💥 [$timestamp] $operationName FAILED');
      errorLog.writeln('━' * 80);
      errorLog.writeln('❌ ${error.runtimeType}: $error');

      // Show first 3 lines of stack trace
      final stackLines = stackTrace.toString().split('\n').take(3);
      for (var line in stackLines) {
        errorLog.writeln('   $line');
      }
      errorLog.writeln('━' * 80);
      errorLog.writeln('');

      _log(errorLog.toString());

      if (onError != null) {
        onError!(error);
      }
      rethrow;
    }
  }
}

class GraphQLClientFactory {
  static GraphQLClient createClient({
    void Function(Request request)? onRequest,
    void Function(Response response)? onResponse,
    void Function(dynamic error)? onError,
    bool showLoading = true,
  }) {
    developer.log('🏗️ Creating GraphQL client', name: 'GraphQL');

    final httpLink = HttpLink('https://api.srvni.com/graphql');
    final interceptorLink = GraphQLInterceptorLink(
      link: httpLink,
      onRequest: onRequest,
      onResponse: onResponse,
      onError: onError,
      showLoading: showLoading,
    );

    final client = GraphQLClient(
      link: interceptorLink,
      cache: GraphQLCache(store: InMemoryStore()),
    );

    developer.log('✅ Client ready', name: 'GraphQL');
    return client;
  }
}
