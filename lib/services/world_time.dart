import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class WorldTime {
  WorldTime({required this.location, required this.flag, required this.url});

  final String location; // city name shown in the UI
  final String flag; // two-letter country code, e.g. 'gb'
  final String url; // time zone name, e.g. 'Europe/London'

  String time = '';
  bool isDaytime = true;

  /// Flag image from flagcdn.com, so the app needs no local image files.
  String get flagUrl => 'https://flagcdn.com/w80/$flag.png';

  Future<void> getTime() async {
    try {
      final DateTime now = await _fetchLocalTime();
      isDaytime = now.hour >= 6 && now.hour < 20;
      time = DateFormat.Hm().format(now);
    } catch (e) {
      time = 'No connection';
    }
  }

  // Tries worldtimeapi.org first, then timeapi.io as a backup.
  // Both return the local wall-clock time as an ISO string; the first
  // 19 characters (yyyy-MM-ddTHH:mm:ss) are the local date and time.
  Future<DateTime> _fetchLocalTime() async {
    try {
      final res = await http
          .get(Uri.parse('https://worldtimeapi.org/api/timezone/$url'))
          .timeout(const Duration(seconds: 8));
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body) as Map<String, dynamic>;
        return DateTime.parse((data['datetime'] as String).substring(0, 19));
      }
    } catch (_) {
      // fall through to the backup API
    }

    final res = await http
        .get(Uri.parse('https://timeapi.io/api/time/current/zone?timeZone=$url'))
        .timeout(const Duration(seconds: 8));
    final data = jsonDecode(res.body) as Map<String, dynamic>;
    return DateTime.parse((data['dateTime'] as String).substring(0, 19));
  }

  Map<String, dynamic> toArgs() => {
        'location': location,
        'flagUrl': flagUrl,
        'time': time,
        'isDaytime': isDaytime,
      };
}
