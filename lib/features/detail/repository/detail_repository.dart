import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:fpdart/fpdart.dart';
import 'package:grammar_test/core/failure/failure.dart';
import 'package:grammar_test/features/detail/model/topic_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';


part 'detail_repository.g.dart';

@riverpod
DetailRepository detailRepository(Ref ref) {
  return DetailRepository();
}

class DetailRepository {

  Future<Either<AppFailure, TopicModel>> loadTopic(String query) async {
    try {
      final Map<String, String> fileMap = {
        'noun': 'noun_json.json',
        'verb': 'verb_json.json',
        'adjective': 'adjective_json.json',
        'adverb': 'adverb_json.json',
        'pronoun': 'pronoun_json.json',
        'preposition': 'preposition_json.json',
        'conjunction': 'conjunction_json.json',
        'interjection': 'interjection_json.json',
        'article': 'article_json.json',
        'tense': 'tense_json.json',
      };

      final fileName = fileMap[query.toLowerCase()];
      if (fileName == null) {
        return left(AppFailure('Invalid topic type: $query'));
      }

      final jsonString =
          await rootBundle.loadString('assets/json_data/$fileName');
      final Map<String, dynamic> jsonData = jsonDecode(jsonString);
      debugPrint(jsonData.toString());
      return right(TopicModel.fromJson(jsonData));
    } catch (e) {
      return left(AppFailure('Failed to load topic: $e'));
    }
  }
}
