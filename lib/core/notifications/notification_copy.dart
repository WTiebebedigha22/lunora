/// Lock-screen-safe notification copy.
///
/// Keep notification text generic: notification previews can be visible to
/// people nearby or on a locked device. Sensitive context belongs inside the
/// app, not in the notification title or body.
class LunoraNotificationCopy {
  LunoraNotificationCopy._();

  static const genericTitle = 'A reminder from Lunora';
  static const genericBody = 'You have a reminder. Open Lunora to view it.';
}
