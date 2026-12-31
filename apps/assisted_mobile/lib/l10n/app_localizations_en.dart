import 'app_localizations.dart';

class AppLocalizationsEn extends AppLocalizations {
  // ── Generic ──────────────────────────────────────────────────────────────
  @override
  String get appTitle => 'Fall Guardian';
  @override
  String get cancel => 'Cancel';
  @override
  String get save => 'Save';
  @override
  String get remove => 'Remove';
  @override
  String get required_ => 'Required';
  @override
  String get unitG => 'g';
  @override
  String get unitMs => 'ms';
  @override
  String get unitDeg => '°';

  // ── Home ─────────────────────────────────────────────────────────────────
  @override
  String get homeStatusTitle => 'Protected';
  @override
  String get homeStatusBody =>
      'Fall detection is active.\nA 30-second alert will appear if a fall is detected.';
  @override
  String get homeStatusUnlinkedTitle => 'No caregiver linked';
  @override
  String get homeStatusUnlinkedBody =>
      'Fall detection can run, but no caregiver will be alerted yet.\nAdd a caregiver before relying on monitoring.';
  @override
  String get homeContactsTitle => 'Caregivers';
  @override
  String homeCaregiverCount(int count) =>
      count == 1 ? '1 caregiver' : '$count caregivers';
  @override
  String get homeHistoryTitle => 'Fall History';
  @override
  String get homeFootnote =>
      'Monitoring active on your watch.\nKeep the watch app running in the background.';
  @override
  String get repairRequiredTitle => 'Caregivers will NOT be notified';
  @override
  String get repairRequiredBody =>
      'Fall Guardian no longer recognises this phone, so fall alerts cannot '
      'reach your caregivers. Re-pair this phone, then send each caregiver a '
      'new invitation from Caregivers.';
  @override
  String get repairAction => 'Re-pair this phone';
  @override
  String get repairSucceeded =>
      'Phone re-paired. Now send your caregivers a new invitation.';
  @override
  String get repairFailed =>
      'Re-pairing failed. Check your connection and try again.';

  // ── Contacts ─────────────────────────────────────────────────────────────
  @override
  String get contactsScreenTitle => 'Caregivers';
  @override
  String get contactsEmpty => 'No contacts yet';
  @override
  String get contactsEmptyHint => 'Add caregivers to notify on fall detection.';
  @override
  String get addContact => 'Add Contact';
  @override
  String get editContact => 'Edit Contact';
  @override
  String get contactNameLabel => 'Name';
  @override
  String get contactPhoneLabel => 'Phone Number';
  @override
  String get contactsSyncFailedBanner => 'Backend sync failed';
  @override
  String get contactsSyncFailedHint =>
      'This contact is saved on this device only. Check that the backend is running and reachable.';
  @override
  String get contactsSavedLocallyOnly =>
      'Saved on this device only. Backend sync failed.';

  // ── Fall Alert ────────────────────────────────────────────────────────────
  @override
  String get fallAlertTitle => 'Fall Detected!';
  @override
  String get fallAlertBody =>
      'Cancel if you are OK. The event will still be saved in history.';
  @override
  String get gettingLocation => 'Getting your location…';
  @override
  String get sendingAlert => 'Sending alert…';
  @override
  String get alertSubmissionFailed =>
      'Alert submission failed. Contact your caregivers manually now.';
  @override
  String get alertSubmitted =>
      'Alert recorded. Delivery to caregivers is unconfirmed.';
  @override
  String get confirmingCancellation => 'Confirming cancellation…';
  @override
  String get cancellationUnconfirmed =>
      'Cancellation was not confirmed. Caregivers may still be alerted.';
  @override
  String get cancelAlert => "I'm OK\nCancel Alert";
  @override
  String get alertRepairRequired =>
      'Caregivers were NOT notified: this phone is no longer linked to '
      'Fall Guardian. Re-pair it from the home screen.';
  @override
  String get caregiversBeingNotified =>
      'Cancellation window closed.';

  // ── History ──────────────────────────────────────────────────────────────
  @override
  String get historyTitle => 'Fall History';
  @override
  String get clearHistoryTitle => 'Clear history?';
  @override
  String get clearHistoryBody =>
      'This will permanently delete all fall event records.';
  @override
  String get clear => 'Clear';
  @override
  String get historyEmpty => 'No fall events recorded';
  @override
  String get historyLoadFailed => 'Failed to load fall history.';
  @override
  String get refreshStatuses => 'Refresh alert statuses';
  @override
  String get statusUnconfirmed => 'Delivery unconfirmed';
  @override
  String get statusPartial => 'Sent to some caregivers';
  @override
  String get statusHandled => 'Acknowledged by a caregiver';
  @override
  String get statusAlertSent => 'Alert sent to caregivers';
  @override
  String get statusAlertFailed => 'Alert Failed';
  @override
  String get statusCancelled => 'Cancelled by protected person';
  @override
  String get statusCancellationPending => 'Cancellation confirmation pending';
  @override
  String get statusTimedOut => 'Timed Out';
  @override
  String notifiedLabel(String names) => 'Alert recipients: $names';
  @override
  String locationLabel(String coords) => 'Location: $coords';

  // ── Settings ─────────────────────────────────────────────────────────────
  @override
  String get settingsTitle => 'Settings';
  @override
  String get settingsSaved => 'Settings saved';
  @override
  String get thresholdsSection => 'Fall Detection Thresholds';
  @override
  String get thresholdsInfo =>
      'A fall requires low acceleration followed by an impact, a significant '
      'orientation change and stillness. All four conditions must be met.';
  @override
  String get freeFallLabel => 'Free-fall threshold';
  @override
  String get freeFallDesc =>
      '‖accel‖ must drop below this to detect free-fall phase';
  @override
  String get impactLabel => 'Impact threshold';
  @override
  String get impactDesc => '‖accel‖ spike must exceed this to detect impact';
  @override
  String get tiltLabel => 'Orientation change';
  @override
  String get tiltDesc =>
      'Minimum wrist-orientation change from before the impact';
  @override
  String get freeFallDurationLabel => 'Min free-fall duration';
  @override
  String get freeFallDurationDesc => 'Minimum duration of free-fall phase';
  @override
  String get resetDefaults => 'Reset to defaults';

  // ── Notifications ─────────────────────────────────────────────────────────
  @override
  String get notifTitle => '⚠️ Fall Detected';
  @override
  String get notifBody => 'Open app to cancel or send alert in 30 seconds';
}
