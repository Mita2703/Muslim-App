import 'package:flutter/material.dart';

class SuasanaHatiViewModel extends ChangeNotifier {
  String? _selectedMood;
  String _responseMessage = '';
  String _quoteAyat = '';
  String _dailyAdvice = '';
  bool _hasResponded = false;

  String? get selectedMood => _selectedMood;
  String get responseMessage => _responseMessage;
  String get quoteAyat => _quoteAyat;
  String get dailyAdvice => _dailyAdvice;
  bool get hasResponded => _hasResponded;

  final List<Map<String, dynamic>> moods = [
    {'name': 'Bahagia', 'emoji': '😊', 'color': const Color(0xFFFFD93D)},
    {'name': 'Sedih', 'emoji': '😢', 'color': const Color(0xFF6C9BD2)},
    {'name': 'Cemas', 'emoji': '😰', 'color': const Color(0xFFFFA07A)},
    {'name': 'Marah', 'emoji': '😠', 'color': const Color(0xFFFF6B6B)},
    {'name': 'Lelah', 'emoji': '😩', 'color': const Color(0xFFD4A373)},
    {'name': 'Syukur', 'emoji': '🤲', 'color': const Color(0xFF95D5B2)},
  ];

  void selectMood(String mood) {
    _selectedMood = mood;
    _generateResponse(mood);
    notifyListeners();
  }

  void _generateResponse(String mood) {
    _hasResponded = true;
    
    switch (mood) {
      case 'Bahagia':
        _responseMessage = 'Wah, kamu lagi bahagia ya? Alhamdulillah!\n\nRasa syukur itu indah sekali. Kebahagiaan yang kamu rasakan adalah nikmat dari Allah. Jangan lupa jadikan kebahagiaan ini untuk orang-orang di sekitarmu!';
        _quoteAyat = '📖 "Sesungguhnya jika kamu bersyukur, niscaya Aku akan menambah nikmat kepadamu." — QS. Ibrahim: 7';
        _dailyAdvice = '🌟 Perbanyak Alhamdulillah dan syukur hari ini. Sedekah kecil juga bisa jadi ungkapan syukur yang luar biasa.';
        break;
      case 'Sedih':
        _responseMessage = 'Tidak apa-apa merasa sedih. Allah selalu dekat dengan hamba-Nya yang bersedih.\n\nIngatlah bahwa setiap kesulitan pasti ada kemudahan. Luapkan perasaanmu dalam doa kepada Allah.';
        _quoteAyat = '📖 "Sesungguhnya bersama kesulitan ada kemudahan." — QS. Al-Insyirah: 6';
        _dailyAdvice = '🤲 Sholat dan berdoa adalah obat terbaik untuk hati yang sedih. Ceritakan semuanya pada Allah.';
        break;
      case 'Cemas':
        _responseMessage = 'Rasa cemas itu wajar. Tapi ingat, Allah Maha Mengatur segala sesuatu.\n\nSerahkan kecemasanmu pada Allah dan bertawakkallah. Dia akan memberikan jalan terbaik untukmu.';
        _quoteAyat = '📖 "Dan barangsiapa yang bertawakkal kepada Allah, niscaya Allah akan mencukupinya." — QS. At-Talaq: 3';
        _dailyAdvice = '🌿 Tarik nafas dalam-dalam, baca Istighfar 100x, dan rasakan ketenangan dari Allah.';
        break;
      case 'Marah':
        _responseMessage = 'Marah itu manusiawi. Tapi Rasulullah mengajarkan kita untuk menahan amarah.\n\nCoba ambil wudhu dan duduk jika sedang berdiri. Insya Allah hatimu akan lebih tenang.';
        _quoteAyat = '📖 "Dan orang-orang yang menahan amarahnya dan memaafkan orang lain. Dan Allah mencintai orang-orang yang berbuat kebaikan." — QS. Ali Imran: 134';
        _dailyAdvice = '💧 Segera ambil wudhu, baca ta\'awudz, dan istirahatkan pikiranmu sejenak.';
        break;
      case 'Lelah':
        _responseMessage = 'Istirahat itu penting. Allah tidak membebani seseorang melainkan sesuai dengan kemampuannya.\n\nJangan lupa istirahat dan jaga kesehatanmu. Tubuhmu juga punya hak atas dirimu.';
        _quoteAyat = '📖 "Allah tidak membebani seseorang melainkan sesuai dengan kesanggupannya." — QS. Al-Baqarah: 286';
        _dailyAdvice = '😴 Istirahatlah yang cukup. Tidur siang (qailulah) sunnah Rasulullah dan sangat menyehatkan.';
        break;
      case 'Syukur':
        _responseMessage = 'Mashaa Allah, hatimu penuh syukur!\n\nSyukur adalah kunci kebahagiaan sejati. Teruslah bersyukur dan Allah akan menambahkan nikmat-Nya kepadamu.';
        _quoteAyat = '📖 "Dan Tuhanmu berfirman: Berdoalah kepada-Ku, niscaya akan Ku-perkenankan bagimu." — QS. Ghafir: 60';
        _dailyAdvice = '🌟 Sujud syukur dan sedekah adalah cara terindah mengungkapkan rasa syukurmu. Lakukan hari ini!';
        break;
    }
    notifyListeners();
  }

  void reset() {
    _selectedMood = null;
    _responseMessage = '';
    _quoteAyat = '';
    _dailyAdvice = '';
    _hasResponded = false;
    notifyListeners();
  }
}
