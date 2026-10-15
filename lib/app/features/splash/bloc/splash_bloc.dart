import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:srp/app/features/splash/bloc/splash_event.dart';
import 'package:srp/app/features/splash/bloc/splash_state.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/core/shared_preferences_manager/shared_preferences_manager.dart';
import 'package:srp/core/singletons/store_manager.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final String graphqlEndpoint;
  late final GraphQLClient _client;

  SplashBloc({required this.graphqlEndpoint}) : super(SplashInitial()) {
    _client = _getClient();
    on<FetchStoreList>(_onFetchStoreList);
  }

  GraphQLClient _getClient() {
    final HttpLink httpLink = HttpLink(graphqlEndpoint);

    return GraphQLClient(
      link: httpLink,
      cache: GraphQLCache(),
    );
  }

  Future<void> _onFetchStoreList(
    FetchStoreList event,
    Emitter<SplashState> emit,
  ) async {
    if (AppState.isLoggedIn) {
      emit(SplashLoading());

      try {
        const String query = '''
        query GetManyStoreList(\$input: GetManyInput!) {
          getManyStoreList(input: \$input) {
            data {
              id
              storeName
              phoneNumber
              socialMedia {
                youtubeUrl
                twitterUrl
                instagramUrl
                facebookUrl
              }
              email
              address
            }
          }
        }
      ''';

        final QueryOptions options = QueryOptions(
          document: gql(query),
          variables: const {'input': {}},
          context: Context.fromList([
            HttpLinkHeaders(
              headers: {
                'Accept': 'application/graphql-response+json',
                'Content-Type': 'application/json',
                'Authorization':
                    "Bearer ${SharedPreferencesManager.getString(tokenKey) ?? emptyString}"
              },
            ),
          ]),
        );

        final QueryResult result = await _client.query(options);

        if (result.hasException) {
          emit(SplashError(result.exception.toString()));
          return;
        }

        final storeId = result.data?['getManyStoreList']?['data']?[0]?['id'];

        if (storeId != null) {
          await SharedPreferencesManager.addString('storeId', storeId);
          StoreManager.instance.storeName =
              result.data?['getManyStoreList']?['data']?[0]?['storeName'];
          StoreManager.instance.storeAddress =
              result.data?['getManyStoreList']?['data']?[0]?['address'];
          StoreManager.instance.storeEmailAddress =
              result.data?['getManyStoreList']?['data']?[0]?['email'];
          StoreManager.instance.phoneNumber =
              result.data?['getManyStoreList']?['data']?[0]?['phoneNumber'];
          emit(SplashLoaded(storeId));
        } else {
          emit(SplashError('No store ID found'));
        }
      } catch (e) {
        emit(SplashError(e.toString()));
      }
    }
  }
}
