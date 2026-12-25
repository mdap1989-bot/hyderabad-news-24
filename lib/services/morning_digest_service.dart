/// Manages the daily 7:00 AM Morning Digest notification preference
/// and computes the next scheduled run time.
///
/// To deliver native OS push alerts on physical devices, wire this with
/// `flutter_local_notifications` (local 7 AM alarm) or `firebase_messaging`
/// (topic: `hyderabad_morning_digest`).
class MorningDigestService {
  static const int digestHour = 7;
  static const int digestMinute = 0;

  bool isEnabled;

  MorningDigestService({this.isEnabled = true});

  DateTime nextScheduledTime([DateTime? now]) {
    final current = now ?? DateTime.now();
    final todayDigest = DateTime(
      current.year,
      current.month,
      current.day,
      digestHour,
      digestMinute,
    );
    if (current.isBefore(todayDigest)) {
      return todayDigest;
    }
    return todayDigest.add(const Duration(days: 1));
  }

  String statusLabel() {
    if (!isEnabled) return 'Paused';
    final next = nextScheduledTime();
    final dayLabel = next.day == DateTime.now().day ? 'Aaj' : 'Kal';
    return '$dayLabel 7:00 AM IST';
  }
}
