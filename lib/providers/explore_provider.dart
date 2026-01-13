import 'package:ezgigs/core/api/api_constants.dart';
import 'package:flutter/material.dart';
import '../core/api/api_service.dart';

class ExploreProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  List<dynamic> _games = [];
  bool _isLoading = false;
  bool _isFetchingMore = false;
  int _skip = 0;
  bool _hasMore = true;

  List<dynamic> get games => _games;
  bool get isLoading => _isLoading;
  bool get isFetchingMore => _isFetchingMore;
  bool get hasMore => _hasMore;

  Future<void> initExplore() async {
    if (_games.isNotEmpty) return;
    _skip = 0;
    _hasMore = true;
    _games = [];
    await fetchGames(isInitial: true);
  }

  Future<void> fetchGames({bool isInitial = false}) async {
    if (!isInitial) {
      if (_isFetchingMore || !_hasMore) return;
      _isFetchingMore = true;
    } else {
      _isLoading = true;
    }
    notifyListeners();

    try {
      final data = await _apiService.get(
        '${ApiEndpoints.getGames}?limit=10&skip=$_skip',
      );
      List newPosts = data['posts'];

      if (newPosts.length < 10) _hasMore = false;
      _games.addAll(newPosts);
      _skip += 10;
    } catch (e) {
      debugPrint("Explore Error: $e");
    } finally {
      _isLoading = false;
      _isFetchingMore = false;
      notifyListeners();
    }
  }
}
