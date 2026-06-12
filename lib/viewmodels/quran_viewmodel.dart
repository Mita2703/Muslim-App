import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:math' as dart_math;
import 'package:http/http.dart' as http;
import '../models/quran_model.dart';

class QuranViewModel extends ChangeNotifier {
  List<Surah> _surahs = [];
  List<Ayah> _ayahs = [];
  List<Surah> _filteredSurahs = [];
  bool _isLoading = true;
  bool _isLoadingAyahs = false;
  String _error = '';
  int _selectedTab = 0;
  Surah? _selectedSurah;
  String _searchQuery = '';

  List<Surah> get surahs => _filteredSurahs.isEmpty && _searchQuery.isEmpty ? _surahs : _filteredSurahs;
  List<Ayah> get ayahs => _ayahs;
  bool get isLoading => _isLoading;
  bool get isLoadingAyahs => _isLoadingAyahs;
  String get error => _error;
  int get selectedTab => _selectedTab;
  Surah? get selectedSurah => _selectedSurah;

  QuranViewModel() {
    fetchSurahs();
  }

  Future<void> fetchSurahs() async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse('https://equran.id/api/v2/surat'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> surahList = data['data'];
        _surahs = surahList.map((s) => Surah.fromJson(s)).toList();
        _filteredSurahs = _surahs;
        _error = '';
      } else {
        _loadDefaultSurahs();
      }
    } catch (e) {
      _loadDefaultSurahs();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchAyahs(int surahNumber) async {
    _isLoadingAyahs = true;
    _selectedSurah = _surahs.firstWhere((s) => s.number == surahNumber);
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse('https://equran.id/api/v2/surat/$surahNumber'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> ayahsData = data['data']['ayat'];
        
        _ayahs = ayahsData.map((a) => Ayah.fromJson(a)).toList();
        _error = '';
      }
    } catch (e) {
      _error = 'Gagal memuat ayat. Periksa koneksi internet.';
    }

    _isLoadingAyahs = false;
    notifyListeners();
  }

  void searchSurah(String query) {
    _searchQuery = query;
    if (query.isEmpty) {
      _filteredSurahs = _surahs;
    } else {
      _filteredSurahs = _surahs.where((s) =>
        s.englishName.toLowerCase().contains(query.toLowerCase()) ||
        s.name.contains(query) ||
        s.number.toString() == query
      ).toList();
    }
    notifyListeners();
  }

  void setTab(int index) {
    _selectedTab = index;
    notifyListeners();
  }

  List<int> _favoriteSurahNumbers = [];
  bool isFavorite(int number) => _favoriteSurahNumbers.contains(number);
  
  void toggleFavorite(int number) {
    if (_favoriteSurahNumbers.contains(number)) {
      _favoriteSurahNumbers.remove(number);
    } else {
      _favoriteSurahNumbers.add(number);
    }
    notifyListeners();
  }

  void clearSelectedSurah() {
    _selectedSurah = null;
    _ayahs = [];
    notifyListeners();
  }

  Ayah? _randomAyah;
  Surah? _randomAyahSurah;
  Ayah? get randomAyah => _randomAyah;
  Surah? get randomAyahSurah => _randomAyahSurah;

  Future<void> fetchRandomAyah() async {
    try {
      final random = dart_math.Random();
      final surahNumber = random.nextInt(114) + 1;
      
      final response = await http.get(
        Uri.parse('https://equran.id/api/v2/surat/$surahNumber'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final surahData = data['data'];
        _randomAyahSurah = Surah.fromJson(surahData);
        
        final List<dynamic> ayahsData = surahData['ayat'];
        if (ayahsData.isNotEmpty) {
          final randomAyahIndex = random.nextInt(ayahsData.length);
          _randomAyah = Ayah.fromJson(ayahsData[randomAyahIndex]);
          notifyListeners();
        }
      }
    } catch (e) {
      // Handle error gracefully
    }
  }

  void _loadDefaultSurahs() {
    _surahs = [
      Surah(number: 1, name: 'سُورَةُ ٱلْفَاتِحَةِ', arabicName: 'الفاتحة', englishName: 'Al-Fatihah', revelationType: 'Meccan', numberOfAyahs: 7),
      Surah(number: 2, name: 'سُورَةُ البَقَرَةِ', arabicName: 'البقرة', englishName: 'Al-Baqarah', revelationType: 'Medinan', numberOfAyahs: 286),
      Surah(number: 3, name: 'سُورَةُ آلِ عِمۡرَانَ', arabicName: 'آل عمران', englishName: 'Ali Imran', revelationType: 'Medinan', numberOfAyahs: 200),
      Surah(number: 4, name: 'سُورَةُ النِّسَاءِ', arabicName: 'النساء', englishName: 'An-Nisa', revelationType: 'Medinan', numberOfAyahs: 176),
      Surah(number: 5, name: 'سُورَةُ المَائـِدَةِ', arabicName: 'المائدة', englishName: 'Al-Ma\'idah', revelationType: 'Medinan', numberOfAyahs: 120),
      Surah(number: 36, name: 'سُورَةُ يسٓ', arabicName: 'يس', englishName: 'Yasin', revelationType: 'Meccan', numberOfAyahs: 83),
      Surah(number: 67, name: 'سُورَةُ المُلۡكِ', arabicName: 'الملك', englishName: 'Al-Mulk', revelationType: 'Meccan', numberOfAyahs: 30),
      Surah(number: 112, name: 'سُورَةُ الإِخۡلَاصِ', arabicName: 'الإخلاص', englishName: 'Al-Ikhlas', revelationType: 'Meccan', numberOfAyahs: 4),
      Surah(number: 113, name: 'سُورَةُ الفَلَقِ', arabicName: 'الفلق', englishName: 'Al-Falaq', revelationType: 'Meccan', numberOfAyahs: 5),
      Surah(number: 114, name: 'سُورَةُ النَّاسِ', arabicName: 'الناس', englishName: 'An-Nas', revelationType: 'Meccan', numberOfAyahs: 6),
    ];
    _filteredSurahs = _surahs;
  }
}
