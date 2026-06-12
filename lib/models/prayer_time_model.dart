class PrayerTime {
  final String name;
  final String time;
  final String icon;
  final bool isCurrentPrayer;

  PrayerTime({
    required this.name,
    required this.time,
    required this.icon,
    this.isCurrentPrayer = false,
  });

  factory PrayerTime.fromJson(Map<String, dynamic> json, String name, {bool isCurrent = false}) {
    return PrayerTime(
      name: name,
      time: json[name] ?? '--:--',
      icon: _getIcon(name),
      isCurrentPrayer: isCurrent,
    );
  }

  static String _getIcon(String name) {
    switch (name.toLowerCase()) {
      case 'imsak':
        return '🌙';
      case 'fajr':
      case 'subuh':
        return '🌅';
      case 'dhuhr':
      case 'dzuhur':
        return '☀️';
      case 'asr':
      case 'ashar':
        return '🌤️';
      case 'maghrib':
        return '🌇';
      case 'isha':
      case 'isya':
        return '🌙';
      default:
        return '🕌';
    }
  }
}

class PrayerSchedule {
  final String date;
  final String hijriDate;
  final String location;
  final List<PrayerTime> prayers;

  PrayerSchedule({
    required this.date,
    required this.hijriDate,
    required this.location,
    required this.prayers,
  });
}
