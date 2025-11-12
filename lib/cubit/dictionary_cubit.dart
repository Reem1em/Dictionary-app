import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'dictionary_state.dart';

class DictionaryCubit extends Cubit<DictionaryState> {
  DictionaryCubit() : super(DictionaryInitial());

  Future<void> getWord(String word) async {
    emit(DictionaryLoading());
    try {
      final dio = Dio();
      final response = await dio.get("https://api.dictionaryapi.dev/api/v2/entries/en/$word");

      if (response.statusCode == 200 &&
          response.data is List &&
          response.data.isNotEmpty) {
        final data = response.data[0];
        final meanings = data['meanings'] as List<dynamic>;
        String meaningText = "";
        String exampleText = "";

        if (meanings.isNotEmpty) {
          final definitions = meanings[0]['definitions'] as List<dynamic>;
          if (definitions.isNotEmpty) {
            meaningText = definitions[0]['definition'] ?? "No meaning found";
            exampleText = definitions[0]['example'] ?? "No example available";
          }
        }

        emit(DictionarySuccess(word, meaningText, exampleText));
      } else {
        emit(DictionaryFailure("No results found."));
      }
    } catch (e) {
      emit(DictionaryFailure("Error: $e"));
    }
  }
}