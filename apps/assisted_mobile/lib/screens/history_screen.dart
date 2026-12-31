import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../l10n/app_localizations.dart';
import '../models/fall_event.dart';
import '../services/backend_api_service.dart';
import '../repositories/fall_events_repository.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key, required this.backend});

  final BackendApiService backend;

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  late final AppLifecycleListener _lifecycle;
  final _repo = FallEventsRepository();
  final _statuses = <String, Future<String?>>{};

  List<FallEvent> _events = [];
  bool _loading = true;

  Widget _eventTile(FallEvent event, AppLocalizations l10n) {
    final id = event.serverAlertId;
    if (id == null || event.status != FallEventStatus.alertSent) {
      return _EventTile(event: event, l10n: l10n);
    }
    // Only query visible rows. An offline or older record stays unconfirmed.
    return FutureBuilder<String?>(
      key: ValueKey(id),
      future: _statuses.putIfAbsent(
        id,
        () => widget.backend.fetchAlertStatus(id),
      ),
      builder: (_, snapshot) =>
          _EventTile(event: event, l10n: l10n, serverStatus: snapshot.data),
    );
  }

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _refreshStatuses);
    _load();
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  void _refreshStatuses() {
    setState(_statuses.clear);
  }

  Future<void> _load() async {
    try {
      final events = await _repo.getAll();
      if (!mounted) return;
      setState(() {
        _events = events;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.historyLoadFailed)));
    }
  }

  Future<void> _clearHistory() async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(l10n.clearHistoryTitle),
        content: Text(l10n.clearHistoryBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.clear, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await _repo.clear();
      await _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.historyTitle),
        actions: [
          if (_events.any((event) => event.serverAlertId != null))
            IconButton(
              tooltip: l10n.refreshStatuses,
              icon: const Icon(Icons.refresh),
              onPressed: _refreshStatuses,
            ),
          if (_events.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep),
              onPressed: _clearHistory,
            ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _events.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.history,
                    size: 72,
                    color: Theme.of(context).colorScheme.onSurfaceVariant
                        .withValues(alpha: 0.4),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.historyEmpty,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _events.length,
              itemBuilder: (_, i) => _eventTile(_events[i], l10n),
            ),
    );
  }
}

class _EventTile extends StatelessWidget {
  final FallEvent event;
  final AppLocalizations l10n;
  final String? serverStatus;
  const _EventTile({
    required this.event,
    required this.l10n,
    this.serverStatus,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final fmt = DateFormat('MMM d, yyyy — h:mm a');
    final (icon, color, label) = switch (event.status) {
      FallEventStatus.alertSent => switch (serverStatus) {
        'acknowledged' => (Icons.done_all, Colors.green, l10n.statusHandled),
        'sent' => (Icons.send, Colors.redAccent, l10n.statusAlertSent),
        'partially_sent' => (Icons.send, Colors.orange, l10n.statusPartial),
        'failed' => (
          Icons.error_outline,
          Colors.deepOrange,
          l10n.statusAlertFailed,
        ),
        'cancelled' => (Icons.cancel, Colors.green, l10n.statusCancelled),
        _ => (Icons.schedule, Colors.orange, l10n.statusUnconfirmed),
      },
      FallEventStatus.alertFailed => (
        Icons.error_outline,
        Colors.deepOrange,
        l10n.statusAlertFailed,
      ),
      FallEventStatus.cancelled => (
        Icons.cancel,
        Colors.green,
        l10n.statusCancelled,
      ),
      FallEventStatus.cancellationPending => (
        Icons.sync,
        Colors.orange,
        l10n.statusCancellationPending,
      ),
      FallEventStatus.timedOutNoSms => (
        Icons.timer_off,
        Colors.orangeAccent,
        l10n.statusTimedOut,
      ),
    };

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, color: color, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    label,

                    style: TextStyle(color: color, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  fmt.format(event.timestamp.toLocal()),
                  textAlign: TextAlign.right,
                  style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12),
                ),
              ],
            ),
            if (event.notifiedContacts.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                l10n.notifiedLabel(event.notifiedContacts.join(', ')),
                style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13),
              ),
            ],
            if (event.latitude != null && event.longitude != null) ...[
              const SizedBox(height: 4),
              Text(
                l10n.locationLabel(
                  '${event.latitude!.toStringAsFixed(5)}, '
                  '${event.longitude!.toStringAsFixed(5)}',
                ),
                style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
