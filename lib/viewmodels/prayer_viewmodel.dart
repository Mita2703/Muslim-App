import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:hijri/hijri_calendar.dart';
import '../models/prayer_time_model.dart';

class PrayerViewModel extends ChangeNotifier {
  PrayerSchedule? _schedule;
  bool _isLoading = true;
  String _error = '';
  bool _notificationEnabled = true;
  String _selectedSound = 'Makkah';
  String _calculationMethod = 'Kemenag RI';
  String _nextPrayer = '';
  DateTime? _nextPrayerTime;

  PrayerSchedule? get schedule => _schedule;
  bool get isLoading => _isLoading;
  String get error => _error;
  bool get notificationEnabled => _notificationEnabled;
  String get selectedSound => _selectedSound;
  String get calculationMethod => _calculationMethod;
  String get nextPrayer => _nextPrayer;
  DateTime? get nextPrayerTime => _nextPrayerTime;

  PrayerViewModel() {
    fetchPrayerTimes();
  }

  Future<void> fetchPrayerTimes() async {
    _isLoading = true;
    notifyListeners();

    try {
      final now = DateTime.now();
      final year = now.year;
      final month = now.month.toString().padLeft(2, '0');
      final day = now.day.toString().padLeft(2, '0');
      
      final response = await http.get(
        Uri.parse('https://api.myquran.com/v2/sholat/jadwal/1206/$year/$month/$day'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final jadwal = data['data']['jadwal'];
        
        final hijri = HijriCalendar.now();
        final hijriDate = '${hijri.hDay} ${_getHijriMonth(hijri.hMonth)} ${hijri.hYear}';
        final gregorianDay = '${_getIndonesianDay(now.weekday)}, ${now.day} ${_getIndonesianMonth(now.month)} ${now.year}';

        // Determine current prayer
        String currentPrayerName = _getCurrentPrayer(jadwal);
        
        final prayers = [
          PrayerTime(name: 'Imsak', time: jadwal['imsak'] ?? '--:--', icon: '🟫', isCurrentPrayer: currentPrayerName == 'Imsak'),
          PrayerTime(name: 'Subuh', time: jadwal['subuh'] ?? '--:--', icon: '🌅', isCurrentPrayer: currentPrayerName == 'Subuh'),
          PrayerTime(name: 'Dzuhur', time: jadwal['dzuhur'] ?? '--:--', icon: '☀️', isCurrentPrayer: currentPrayerName == 'Dzuhur'),
          PrayerTime(name: 'Ashar', time: jadwal['ashar'] ?? '--:--', icon: '🌤️', isCurrentPrayer: currentPrayerName == 'Ashar'),
          PrayerTime(name: 'Maghrib', time: jadwal['maghrib'] ?? '--:--', icon: '🌇', isCurrentPrayer: currentPrayerName == 'Maghrib'),
          PrayerTime(name: 'Isya', time: jadwal['isya'] ?? '--:--', icon: '🌙', isCurrentPrayer: currentPrayerName == 'Isya'),
        ];

        _schedule = PrayerSchedule(
          date: gregorianDay,
          hijriDate: hijriDate,
          location: 'Cianjur, Jawa Barat',
          prayers: prayers,
        );

        _calculateNextPrayer(jadwal);
        _error = '';
      } else {
        _loadDefaultTimes(now);
      }
    } catch (e) {
      _loadDefaultTimes(DateTime.now());
    }

    _isLoading = false;
    notifyListeners();
  }

  void _loadDefaultTimes(DateTime now) {
    final hijri = HijriCalendar.now();
    final gregorianDay = '${_getIndonesianDay(now.weekday)}, ${now.day} ${_getIndonesianMonth(now.month)} ${now.year}';
    final hijriDate = '${hijri.hDay} ${_getHijriMonth(hijri.hMonth)} ${hijri.hYear}';

    final defaultJadwal = {
      'imsak': '04:25',
      'subuh': '04:35',
      'dzuhur': '11:51',
      'ashar': '15:12',
      'maghrib': '17:45',
      'isya': '18:57',
    };

    String currentPrayerName = _getCurrentPrayer(defaultJadwal);

    _schedule = PrayerSchedule(
      date: gregorianDay,
      hijriDate: hijriDate,
      location: 'Cianjur, Jawa Barat (Offline)',
      prayers: [
        PrayerTime(name: 'Imsak', time: defaultJadwal['imsak']!, icon: '🟫', isCurrentPrayer: currentPrayerName == 'Imsak'),
        PrayerTime(name: 'Subuh', time: defaultJadwal['subuh']!, icon: '🌅', isCurrentPrayer: currentPrayerName == 'Subuh'),
        PrayerTime(name: 'Dzuhur', time: defaultJadwal['dzuhur']!, icon: '☀️', isCurrentPrayer: currentPrayerName == 'Dzuhur'),
        PrayerTime(name: 'Ashar', time: defaultJadwal['ashar']!, icon: '🌤️', isCurrentPrayer: currentPrayerName == 'Ashar'),
        PrayerTime(name: 'Maghrib', time: defaultJadwal['maghrib']!, icon: '🌇', isCurrentPrayer: currentPrayerName == 'Maghrib'),
        PrayerTime(name: 'Isya', time: defaultJadwal['isya']!, icon: '🌙', isCurrentPrayer: currentPrayerName == 'Isya'),
      ],
    );

    _calculateNextPrayer(defaultJadwal);
  }

  String _getCurrentPrayer(Map<String, dynamic> timings) {
    final now = DateTime.now();
    final times = {
      'Isya': timings['isya'],
      'Maghrib': timings['maghrib'],
      'Ashar': timings['ashar'],
      'Dzuhur': timings['dzuhur'],
      'Subuh': timings['subuh'],
      'Imsak': timings['imsak'],
    };

    for (var entry in times.entries) {
      final parts = entry.value.toString().split(':');
      if (parts.length == 2) {
        final prayerTime = DateTime(now.year, now.month, now.day, 
          int.parse(parts[0]), int.parse(parts[1]));
        if (now.isAfter(prayerTime)) {
          return entry.key;
        }
      }
    }
    return 'Isya';
  }

  void _calculateNextPrayer(Map<String, dynamic> timings) {
    final now = DateTime.now();
    final prayerOrder = [
      {'name': 'Subuh', 'key': 'subuh'},
      {'name': 'Dzuhur', 'key': 'dzuhur'},
      {'name': 'Ashar', 'key': 'ashar'},
      {'name': 'Maghrib', 'key': 'maghrib'},
      {'name': 'Isya', 'key': 'isya'},
    ];

    for (var prayer in prayerOrder) {
      final timeStr = timings[prayer['key']].toString();
      final parts = timeStr.split(':');
      if (parts.length == 2) {
        final prayerTime = DateTime(now.year, now.month, now.day,
          int.parse(parts[0]), int.parse(parts[1]));
        if (prayerTime.isAfter(now)) {
          _nextPrayer = prayer['name']!;
          _nextPrayerTime = prayerTime;
          return;
        }
      }
    }
    
    // If all prayers passed, next is Subuh tomorrow
    _nextPrayer = 'Subuh';
    final fajrStr = timings['subuh'].toString();
    final parts = fajrStr.split(':');
    if (parts.length == 2) {
      final tomorrow = now.add(const Duration(days: 1));
      _nextPrayerTime = DateTime(tomorrow.year, tomorrow.month, tomorrow.day,
        int.parse(parts[0]), int.parse(parts[1]));
    }
  }

  String _getHijriMonth(int month) {
    const months = [
      '', 'Muharram', 'Safar', 'Rabiul Awal', 'Rabiul Akhir',
      'Jumadil Awal', 'Jumadil Akhir', 'Rajab', 'Syaban',
      'Ramadhan', 'Syawal', 'Dzulqaidah', 'Dzulhijjah'
    ];
    return months[month];
  }

  void toggleNotification(bool value) {
    _notificationEnabled = value;
    notifyListeners();
  }

  void setSound(String sound) {
    _selectedSound = sound;
    notifyListeners();
  }

  void setCalculationMethod(String method) {
    _calculationMethod = method;
    notifyListeners();
  }

  String _getIndonesianDay(int weekday) {
    const days = ['', 'Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu'];
    return days[weekday];
  }

  String _getIndonesianMonth(int month) {
    const months = [
      '', 'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
      'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
    ];
    return months[month];
  }

  String formatCountdown() {
    if (_nextPrayerTime == null) return '00:00:00';
    final now = DateTime.now();
    if (now.isAfter(_nextPrayerTime!)) {
      // Reload automatically if time has passed
      WidgetsBinding.instance.addPostFrameCallback((_) {
        fetchPrayerTimes();
      });
      return '00:00:00';
    }
    
    final diff = _nextPrayerTime!.difference(now);
    final hours = diff.inHours.toString().padLeft(2, '0');
    final minutes = (diff.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (diff.inSeconds % 60).toString().padLeft(2, '0');
    return '$hours:$minutes:$seconds';
  }
}
