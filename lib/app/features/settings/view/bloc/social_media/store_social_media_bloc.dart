import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:srp/app/features/settings/view/bloc/social_media/store_social_media_event.dart';
import 'package:srp/app/features/settings/view/bloc/social_media/store_social_media_state.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/core/shared_preferences_manager/shared_preferences_manager.dart';

class SocialMediaLinksBloc
    extends Bloc<SocialMediaLinksEvent, SocialMediaLinksState> {
  final String graphqlEndpoint;
  late final GraphQLClient _client;

  /// TextEditingControllers
  final TextEditingController facebookController = TextEditingController();
  final TextEditingController instagramController = TextEditingController();
  final TextEditingController youtubeController = TextEditingController();
  final TextEditingController twitterController = TextEditingController();

  /// FocusNodes
  final FocusNode facebookFocusNode = FocusNode();
  final FocusNode instagramFocusNode = FocusNode();
  final FocusNode youtubeFocusNode = FocusNode();
  final FocusNode twitterFocusNode = FocusNode();

  SocialMediaLinksBloc({required this.graphqlEndpoint})
      : super(const SocialMediaLinksInitial()) {
    _client = _getClient();
    on<FetchSocialMediaLinksEvent>(_onFetchSocialMediaLinks);
    on<UpdateSocialMediaLinksEvent>(_onUpdateSocialMediaLinks);
  }

  GraphQLClient _getClient() {
    final HttpLink httpLink = HttpLink(graphqlEndpoint);

    return GraphQLClient(
      link: httpLink,
      cache: GraphQLCache(),
    );
  }

  Future<void> _onFetchSocialMediaLinks(
    FetchSocialMediaLinksEvent event,
    Emitter<SocialMediaLinksState> emit,
  ) async {
    if (state is SocialMediaLinksLoaded) {
      final currentState = state as SocialMediaLinksLoaded;
      emit(currentState.copyWith(isLoading: true, clearError: true));
    } else {
      emit(const SocialMediaLinksLoading());
    }

    try {
      const String query = '''
        query GetManyStoreList(\$input: GetManyInput!) {
          getManyStoreList(input: \$input) {
            data {
              id
              storeName
              socialMedia {
                youtubeUrl
                twitterUrl
                instagramUrl
                facebookUrl
              }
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
        final currentState = state is SocialMediaLinksLoaded
            ? state as SocialMediaLinksLoaded
            : const SocialMediaLinksLoaded();
        emit(currentState.copyWith(
          isLoading: false,
          errorMessage: result.exception.toString(),
        ));
        return;
      }

      final storeData = result.data?['getManyStoreList']?['data']?[0];

      if (storeData != null) {
        final socialMedia = storeData['socialMedia'];

        // Populate text controllers with API data
        facebookController.text = socialMedia?['facebookUrl'] ?? '';
        instagramController.text = socialMedia?['instagramUrl'] ?? '';
        youtubeController.text = socialMedia?['youtubeUrl'] ?? '';
        twitterController.text = socialMedia?['twitterUrl'] ?? '';

        emit(const SocialMediaLinksLoaded(isLoading: false));
      } else {
        final currentState = state is SocialMediaLinksLoaded
            ? state as SocialMediaLinksLoaded
            : const SocialMediaLinksLoaded();
        emit(currentState.copyWith(
          isLoading: false,
          errorMessage: 'No store data found',
        ));
      }
    } catch (e) {
      final currentState = state is SocialMediaLinksLoaded
          ? state as SocialMediaLinksLoaded
          : const SocialMediaLinksLoaded();
      emit(currentState.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onUpdateSocialMediaLinks(
    UpdateSocialMediaLinksEvent event,
    Emitter<SocialMediaLinksState> emit,
  ) async {
    if (state is SocialMediaLinksLoaded) {
      final currentState = state as SocialMediaLinksLoaded;
      emit(currentState.copyWith(isLoading: true, clearError: true));

      try {
        final storeId = SharedPreferencesManager.getString('storeId');

        if (storeId == null || storeId.isEmpty) {
          emit(currentState.copyWith(
            isLoading: false,
            errorMessage: 'Store ID not found',
          ));
          return;
        }

        const String mutation = '''
          mutation UpdateSocialMedia(\$input: UpdateSocialMediaInput!, \$storeId: String!) {
            updateSocialMedia(input: \$input, storeId: \$storeId) {
              id
            }
          }
        ''';

        final MutationOptions options = MutationOptions(
          document: gql(mutation),
          variables: {
            'input': {
              'twitterUrl': twitterController.text.trim(),
              'youtubeUrl': youtubeController.text.trim(),
              'instagramUrl': instagramController.text.trim(),
              'facebookUrl': facebookController.text.trim(),
            },
            'storeId': storeId,
          },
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

        final QueryResult result = await _client.mutate(options);

        if (result.hasException) {
          emit(currentState.copyWith(
            isLoading: false,
            errorMessage: result.exception.toString(),
          ));
          return;
        }

        // Success - show success message via state
        emit(currentState.copyWith(
          isLoading: false,
          clearError: true,
          successMessage: 'Social media links updated successfully',
        ));
      } catch (e) {
        emit(currentState.copyWith(
          isLoading: false,
          errorMessage: e.toString(),
        ));
      }
    }
  }

  @override
  Future<void> close() {
    // Dispose controllers
    facebookController.dispose();
    instagramController.dispose();
    youtubeController.dispose();
    twitterController.dispose();

    // Dispose focus nodes
    facebookFocusNode.dispose();
    instagramFocusNode.dispose();
    youtubeFocusNode.dispose();
    twitterFocusNode.dispose();

    return super.close();
  }
}
