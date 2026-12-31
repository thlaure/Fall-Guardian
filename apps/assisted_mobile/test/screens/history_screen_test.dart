import 'dart:convert';

import 'package:fall_guardian/l10n/app_localizations.dart';
import 'package:fall_guardian/models/fall_event.dart';
import 'package:fall_guardian/screens/history_screen.dart';
import 'package:fall_guardian/services/backend_api_service.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('open history retries offline and pending statuses', (
    tester,
  ) async {
    final event = FallEvent(
      id: 'local',
      serverAlertId: 'server',
      timestamp: DateTime.utc(2026, 12, 31),
      status: FallEventStatus.alertSent,
    );
    const channel = MethodChannel('fall_guardian/secure_storage');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      channel,
      (_) async => jsonEncode([jsonEncode(event.toJson())]),
    );

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [AppLocalizations.delegate],
        supportedLocales: AppLocalizations.supportedLocales,
        home: HistoryScreen(backend: _Backend()),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Delivery unconfirmed'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pumpAndSettle();
    expect(find.text('Delivery unconfirmed'), findsOneWidget);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(find.text('Acknowledged by a caregiver'), findsOneWidget);
  });
}

class _Backend extends BackendApiService {
  int attempts = 0;

  @override
  Future<String?> fetchAlertStatus(String alertId) async {
    attempts++;
    if (attempts == 1) throw StateError('offline');
    return attempts == 2 ? 'received' : 'acknowledged';
  }
}
