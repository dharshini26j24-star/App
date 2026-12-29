import 'package:flutter/foundation.dart';
import '../models/cc_license.dart';
import '../models/legal_topic.dart';
import '../models/user_progress.dart';
import '../services/content_service.dart';
import '../services/storage_service.dart';
import '../utilities/constants.dart';

class LearningProvider extends ChangeNotifier {
  LearningProvider(this._content, this._storage);

  final ContentService _content;
  final StorageService _storage;

  late final List<LegalTopic> _topics = _content.getTopics();
  late final List<CcLicense> _licenses = _content.getLicenses();

  Set<String> _completedTopicIds = {};
  Set<String> _bookmarkedTopicIds = {};
  int _bestQuizScore = 0;
  int _quizzesTaken = 0;

  String _selectedCategory = AppConstants.categoryAll;
  String _searchQuery = '';
  bool _bookmarkedOnly = false;

  List<LegalTopic> get allTopics => _topics;
  List<CcLicense> get allLicenses => _licenses;
  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  bool get bookmarkedOnly => _bookmarkedOnly;

  UserProgress get progress => UserProgress(
        completedTopicIds: _completedTopicIds,
        bookmarkedTopicIds: _bookmarkedTopicIds,
        bestQuizScore: _bestQuizScore,
        quizzesTaken: _quizzesTaken,
      );

  List<String> get categories => const [
        AppConstants.categoryAll,
        AppConstants.categoryCopyright,
        AppConstants.categoryCreativeCommons,
        AppConstants.categoryOpenSource,
        AppConstants.categoryDigitalRights,
      ];

  List<LegalTopic> get filteredTopics {
    return _topics.where((topic) {
      if (_selectedCategory != AppConstants.categoryAll &&
          topic.category != _selectedCategory) {
        return false;
      }
      if (_bookmarkedOnly && !_bookmarkedTopicIds.contains(topic.id)) {
        return false;
      }
      if (_searchQuery.trim().isNotEmpty) {
        final q = _searchQuery.toLowerCase();
        return topic.title.toLowerCase().contains(q) ||
            topic.subtitle.toLowerCase().contains(q) ||
            topic.category.toLowerCase().contains(q) ||
            topic.overview.toLowerCase().contains(q);
      }
      return true;
    }).toList();
  }

  double get completionRatio {
    if (_topics.isEmpty) return 0;
    return _completedTopicIds.length / _topics.length;
  }

  bool isCompleted(String topicId) => _completedTopicIds.contains(topicId);
  bool isBookmarked(String topicId) => _bookmarkedTopicIds.contains(topicId);

  Future<void> load() async {
    _completedTopicIds = await _storage.loadCompletedTopics();
    _bookmarkedTopicIds = await _storage.loadBookmarkedTopics();
    _bestQuizScore = await _storage.loadBestQuizScore();
    _quizzesTaken = await _storage.loadQuizzesTaken();
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void toggleBookmarkedOnly() {
    _bookmarkedOnly = !_bookmarkedOnly;
    notifyListeners();
  }

  Future<void> toggleTopicCompleted(String topicId) async {
    if (_completedTopicIds.contains(topicId)) {
      _completedTopicIds = {..._completedTopicIds}..remove(topicId);
    } else {
      _completedTopicIds = {..._completedTopicIds, topicId};
    }
    notifyListeners();
    await _storage.saveCompletedTopics(_completedTopicIds);
  }

  Future<void> toggleTopicBookmarked(String topicId) async {
    if (_bookmarkedTopicIds.contains(topicId)) {
      _bookmarkedTopicIds = {..._bookmarkedTopicIds}..remove(topicId);
    } else {
      _bookmarkedTopicIds = {..._bookmarkedTopicIds, topicId};
    }
    notifyListeners();
    await _storage.saveBookmarkedTopics(_bookmarkedTopicIds);
  }

  Future<void> recordQuizResult(int score) async {
    _quizzesTaken += 1;
    if (score > _bestQuizScore) {
      _bestQuizScore = score;
    }
    notifyListeners();
    await _storage.saveQuizzesTaken(_quizzesTaken);
    await _storage.saveBestQuizScore(_bestQuizScore);
  }
}
