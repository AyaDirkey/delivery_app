 String getFormattedDate(DateTime date) {
    final now = DateTime.now();

    // Check if the date is today
    if (isSameDay(now, date)) {
      // Return only the time if today
      return "${date.hour}:${date.minute < 10 ? '0' : ''}${date.minute}";
    }
    // Check if the date is yesterday
    else if (isSameDay(now.subtract(const Duration(days: 1)), date)) {
      return 'Yesterday';
    }
    // For dates in earlier months/years
    else {
      // Return month and year for any other date
      return "${_getMonthName(date.month)} ${date.year}";
    }
  }

  bool isSameDay(DateTime day1, DateTime day2) {
    return day1.year == day2.year &&
        day1.month == day2.month &&
        day1.day == day2.day;
  }

  String _getMonthName(int month) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months[month - 1];
  }