import 'package:ezgigs/core/api/api_constants.dart';
import 'package:ezgigs/core/api/api_service.dart';
import 'package:ezgigs/data/talent_model.dart';
import 'package:flutter/material.dart';

class HomeProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  static const int _pageSize = 10;

  List<Talent> _talents = [];
  bool _isLoading = false;
  bool _isFetchingMore = false;
  bool _hasMore = true;
  int _skip = 0;
  String? _errorMessage;

  List<Talent> get talents => _talents;
  bool get isLoading => _isLoading;
  bool get isFetchingMore => _isFetchingMore;
  bool get hasMore => _hasMore;
  String? get errorMessage => _errorMessage;

  Future<void> loadHomeData({bool refresh = false}) async {
    if (_isLoading) return;
    if (refresh) {
      _resetPagination();
    } else if (_talents.isNotEmpty) {
      return;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    await _fetchTalents();

    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchMoreTalents() async {
    if (_isFetchingMore || _isLoading || !_hasMore) return;

    _isFetchingMore = true;
    notifyListeners();

    await _fetchTalents();

    _isFetchingMore = false;
    notifyListeners();
  }

  Future<void> _fetchTalents() async {
    try {
      final List<dynamic> data = await _apiService.fetchTalents(
        endpoint: ApiEndpoints.getTalents,
        limit: _pageSize,
        skip: _skip,
      );

      final newTalents = data.map((json) => Talent.fromJson(json)).toList();
      _talents.addAll(newTalents);
      _skip += newTalents.length;

      if (newTalents.length < _pageSize) {
        _hasMore = false;
      }
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception:', '');
    }
  }

  void _resetPagination() {
    _talents = [];
    _skip = 0;
    _hasMore = true;
    _errorMessage = null;
  }
}
