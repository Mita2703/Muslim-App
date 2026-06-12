import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TasbihViewModel extends ChangeNotifier {
  int _count = 0;
  int _totalCount = 0;
  int _target = 33;
  int _completedSets = 0;
  int _selectedDzikirIndex = 0;
  
  List<Map<String, String>> _dzikirList = [
    {
      'title': 'Subhanallah',
      'arabic': 'سُبْحَانَ اللَّهِ',
      'meaning': 'Subhanallah — Maha Suci Allah',
    },
    {
      'title': 'Alhamdulillah', 
      'arabic': 'الْحَمْدُ لِلَّهِ',
      'meaning': 'Alhamdulillah — Segala Puji Bagi Allah',
    },
    {
      'title': 'Allahu Akbar',
      'arabic': 'اللَّهُ أَكْبَرُ',
      'meaning': 'Allahu Akbar — Allah Maha Besar',
    },
  ];

  int get count => _count;
  int get totalCount => _totalCount;
  int get target => _target;
  int get completedSets => _completedSets;
  int get selectedDzikirIndex => _selectedDzikirIndex;
  List<Map<String, String>> get dzikirList => _dzikirList;
  Map<String, String> get currentDzikir => _dzikirList[_selectedDzikirIndex];

  TasbihViewModel() {
    _loadSavedData();
  }

  Future<void> _loadSavedData() async {
    final prefs = await SharedPreferences.getInstance();
    _totalCount = prefs.getInt('tasbih_total') ?? 0;
    _completedSets = prefs.getInt('tasbih_sets') ?? 0;
    _target = prefs.getInt('tasbih_target') ?? 33;
    notifyListeners();
  }

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('tasbih_total', _totalCount);
    await prefs.setInt('tasbih_sets', _completedSets);
    await prefs.setInt('tasbih_target', _target);
  }

  void increment() {
    _count++;
    _totalCount++;
    
    if (_count >= _target) {
      _completedSets++;
      _count = 0;
      // Auto move to next dzikir
      if (_selectedDzikirIndex < _dzikirList.length - 1) {
        _selectedDzikirIndex++;
      }
    }
    
    _saveData();
    notifyListeners();
  }

  void reset() {
    _count = 0;
    _selectedDzikirIndex = 0;
    notifyListeners();
  }

  void resetAll() {
    _count = 0;
    _totalCount = 0;
    _completedSets = 0;
    _selectedDzikirIndex = 0;
    _saveData();
    notifyListeners();
  }

  void selectDzikir(int index) {
    _selectedDzikirIndex = index;
    _count = 0;
    notifyListeners();
  }

  void setTarget(int newTarget) {
    _target = newTarget;
    _saveData();
    notifyListeners();
  }

  void addCustomDzikir(String title, String arabic, String meaning) {
    _dzikirList.add({
      'title': title,
      'arabic': arabic,
      'meaning': meaning,
    });
    _selectedDzikirIndex = _dzikirList.length - 1;
    _count = 0;
    notifyListeners();
  }
}
