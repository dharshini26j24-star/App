import 'package:flutter/foundation.dart';
import '../models/quiz_question.dart';
import '../services/content_service.dart';
import '../utilities/constants.dart';

class QuizProvider extends ChangeNotifier {
  QuizProvider(this._content) {
    _questions = _content.getQuizQuestions();
  }

  final ContentService _content;
  late List<QuizQuestion> _questions;

  String _selectedCategory = AppConstants.categoryAll;
  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOptionIndex;
  bool _isCompleted = false;

  List<QuizQuestion> get questions => _questions;
  String get selectedCategory => _selectedCategory;
  int get currentIndex => _currentIndex;
  int get score => _score;
  int? get selectedOptionIndex => _selectedOptionIndex;
  bool get isAnswered => _selectedOptionIndex != null;
  bool get isCompleted => _isCompleted;
  QuizQuestion get currentQuestion => _questions[_currentIndex];

  void startQuiz({String category = AppConstants.categoryAll}) {
    _selectedCategory = category;
    final all = _content.getQuizQuestions();
    _questions = category == AppConstants.categoryAll
        ? all
        : all.where((q) => q.category == category).toList();
    if (_questions.isEmpty) {
      _questions = all;
      _selectedCategory = AppConstants.categoryAll;
    }
    _currentIndex = 0;
    _score = 0;
    _selectedOptionIndex = null;
    _isCompleted = false;
    notifyListeners();
  }

  void selectOption(int index) {
    if (_selectedOptionIndex != null || _isCompleted) return;
    _selectedOptionIndex = index;
    if (index == currentQuestion.correctIndex) {
      _score += 1;
    }
    notifyListeners();
  }

  bool nextQuestion() {
    if (_currentIndex + 1 < _questions.length) {
      _currentIndex += 1;
      _selectedOptionIndex = null;
      notifyListeners();
      return false;
    } else {
      _isCompleted = true;
      notifyListeners();
      return true;
    }
  }
}
