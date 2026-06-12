import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/doa_model.dart';

class DoaViewModel extends ChangeNotifier {
  List<Doa> _doaList = [];
  List<Doa> _filteredDoaList = [];
  bool _isLoading = true;
  String _error = '';
  String _searchQuery = '';

  List<Doa> get doaList => _filteredDoaList.isEmpty && _searchQuery.isEmpty ? _doaList : _filteredDoaList;
  bool get isLoading => _isLoading;
  String get error => _error;

  DoaViewModel() {
    fetchDoas();
  }

  Future<void> fetchDoas() async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse('https://doa-doa-api-ahmadramadhan.fly.dev/api'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        _doaList = data.map((d) => Doa.fromJson(d)).toList();
        _filteredDoaList = _doaList;
        _error = '';
      } else {
        _error = 'Gagal memuat doa';
      }
    } catch (e) {
      _error = 'Terjadi kesalahan: $e';
    }

    _isLoading = false;
    notifyListeners();
  }

  void searchDoa(String query) {
    _searchQuery = query;
    if (query.isEmpty) {
      _filteredDoaList = _doaList;
    } else {
      _filteredDoaList = _doaList.where((d) =>
        d.title.toLowerCase().contains(query.toLowerCase()) ||
        d.translation.toLowerCase().contains(query.toLowerCase())
      ).toList();
    }
    notifyListeners();
  }
}
