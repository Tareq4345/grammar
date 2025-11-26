import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:grammar_test/core/failure/failure.dart';
import 'package:grammar_test/features/detail/model/topic_model.dart';
import 'package:grammar_test/features/detail/repository/detail_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'detail_viewmodel.g.dart';

@riverpod
class DetailViewmodel extends _$DetailViewmodel {
  late final DetailRepository _detailRepository;

  @override
  AsyncValue<TopicModel>? build() {
    _detailRepository = ref.watch(detailRepositoryProvider);

    return null;
  }

  
  Future<void> loadTopic(String query) async {
    debugPrint("printQuery:$query");
    
    state = const AsyncValue.loading();

    final Either<AppFailure, TopicModel> result =
        await _detailRepository.loadTopic(query);

    result.match(
     
      (failure) {
        state = AsyncValue.error(failure.message, StackTrace.current);
      },
     
      (topic) {
        state = AsyncValue.data(topic);
      },
    );
  }
}
