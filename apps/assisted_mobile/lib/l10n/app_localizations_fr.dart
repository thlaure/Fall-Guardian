import 'app_localizations.dart';

class AppLocalizationsFr extends AppLocalizations {
  // ── Generic ──────────────────────────────────────────────────────────────
  @override
  String get appTitle => 'Fall Guardian';
  @override
  String get cancel => 'Annuler';
  @override
  String get save => 'Enregistrer';
  @override
  String get remove => 'Supprimer';
  @override
  String get required_ => 'Obligatoire';
  @override
  String get unitG => 'g';
  @override
  String get unitMs => 'ms';
  @override
  String get unitDeg => '°';

  // ── Home ─────────────────────────────────────────────────────────────────
  @override
  String get homeStatusTitle => 'Protégé';
  @override
  String get homeStatusBody =>
      'La détection de chutes est active.\n'
      'Une alerte de 30 secondes apparaîtra si une chute est détectée.';
  @override
  String get homeStatusUnlinkedTitle => 'Aucun aidant lié';
  @override
  String get homeStatusUnlinkedBody =>
      'La détection peut fonctionner, mais aucun aidant ne sera alerté pour le moment.\nAjoutez un aidant avant de compter sur la surveillance.';
  @override
  String get homeContactsTitle => 'Aidants';
  @override
  String homeCaregiverCount(int count) =>
      count == 1 ? '1 aidant' : '$count aidants';
  @override
  String get homeHistoryTitle => 'Historique des chutes';
  @override
  String get homeFootnote =>
      'Surveillance active sur votre montre.\n'
      'Gardez l\'application montre ouverte en arrière-plan.';
  @override
  String get repairRequiredTitle => 'Les aidants ne seront PAS prévenus';
  @override
  String get repairRequiredBody =>
      'Fall Guardian ne reconnaît plus ce téléphone : les alertes de chute ne '
      'peuvent pas atteindre vos aidants. Réassociez ce téléphone, puis '
      'envoyez une nouvelle invitation à chaque aidant depuis Aidants.';
  @override
  String get repairAction => 'Réassocier ce téléphone';
  @override
  String get repairSucceeded =>
      'Téléphone réassocié. Envoyez maintenant une nouvelle invitation à vos aidants.';
  @override
  String get repairFailed =>
      'Échec de la réassociation. Vérifiez votre connexion et réessayez.';

  // ── Contacts ─────────────────────────────────────────────────────────────
  @override
  String get contactsScreenTitle => 'Aidants';
  @override
  String get contactsEmpty => 'Aucun contact';
  @override
  String get contactsEmptyHint =>
      'Ajoutez les aidants à prévenir en cas de chute détectée.';
  @override
  String get addContact => 'Ajouter un contact';
  @override
  String get editContact => 'Modifier le contact';
  @override
  String get contactNameLabel => 'Nom';
  @override
  String get contactPhoneLabel => 'Numéro de téléphone';
  @override
  String get contactsSyncFailedBanner => 'Échec de la synchronisation backend';
  @override
  String get contactsSyncFailedHint =>
      'Ce contact est enregistré seulement sur cet appareil. Vérifiez que le backend fonctionne et est joignable.';
  @override
  String get contactsSavedLocallyOnly =>
      'Enregistré seulement sur cet appareil. Échec de la synchronisation backend.';

  // ── Fall Alert ────────────────────────────────────────────────────────────
  @override
  String get fallAlertTitle => 'Chute détectée !';
  @override
  String get fallAlertBody =>
      'Annulez si vous allez bien. L’événement restera visible dans l’historique.';
  @override
  String get gettingLocation => 'Récupération de votre position…';
  @override
  String get sendingAlert => "Envoi de l’alerte\u2026";
  @override
  String get alertSubmissionFailed =>
      'Échec de l’envoi de l’alerte. Contactez vos aidants manuellement maintenant.';
  @override
  String get alertSubmitted =>
      'Alerte enregistrée. Envoi aux aidants non confirmé.';
  @override
  String get confirmingCancellation => 'Confirmation de l’annulation…';
  @override
  String get cancellationUnconfirmed =>
      'Annulation non confirmée. Vos aidants peuvent encore être alertés.';
  @override
  String get cancelAlert => 'Je vais bien\nAnnuler l\'alerte';
  @override
  String get alertRepairRequired =>
      'Les aidants n’ont PAS été prévenus : ce téléphone n’est plus associé '
      'à Fall Guardian. Réassociez-le depuis l’écran d’accueil.';
  @override
  String get caregiversBeingNotified =>
      'Délai d’annulation écoulé.';

  // ── History ──────────────────────────────────────────────────────────────
  @override
  String get historyTitle => 'Historique des chutes';
  @override
  String get clearHistoryTitle => 'Effacer l\'historique ?';
  @override
  String get clearHistoryBody =>
      'Cela supprimera définitivement tous les enregistrements de chutes.';
  @override
  String get clear => 'Effacer';
  @override
  String get historyEmpty => 'Aucune chute enregistrée';
  @override
  String get historyLoadFailed =>
      'Impossible de charger l’historique des chutes.';
  @override
  String get refreshStatuses => 'Actualiser les statuts des alertes';
  @override
  String get statusUnconfirmed => 'Envoi non confirmé';
  @override
  String get statusPartial => 'Envoi partiel aux aidants';
  @override
  String get statusHandled => 'Alerte prise en charge';
  @override
  String get statusAlertSent => 'Alerte envoyée aux aidants';
  @override
  String get statusAlertFailed => 'Alerte échouée';
  @override
  String get statusCancelled => 'Annulée par la personne protégée';
  @override
  String get statusCancellationPending =>
      'Confirmation de l’annulation en attente';
  @override
  String get statusTimedOut => 'Délai expiré';
  @override
  String notifiedLabel(String names) => 'Destinataires de l’alerte : $names';
  @override
  String locationLabel(String coords) => 'Position : $coords';

  // ── Settings ─────────────────────────────────────────────────────────────
  @override
  String get settingsTitle => 'Paramètres';
  @override
  String get settingsSaved => 'Paramètres enregistrés';
  @override
  String get thresholdsSection => 'Seuils de détection de chutes';
  @override
  String get thresholdsInfo =>
      'Une chute nécessite une phase de faible accélération suivie d’un impact, '
      'd’un changement d’orientation important et d’immobilité. Les quatre '
      'conditions doivent être réunies.';
  @override
  String get freeFallLabel => 'Seuil de chute libre';
  @override
  String get freeFallDesc =>
      '‖accel‖ doit descendre en dessous pour détecter la chute libre';
  @override
  String get impactLabel => 'Seuil d\'impact';
  @override
  String get impactDesc =>
      'Le pic ‖accel‖ doit dépasser ce seuil pour détecter l\'impact';
  @override
  String get tiltLabel => 'Changement d’orientation';
  @override
  String get tiltDesc =>
      'Changement minimal du poignet par rapport à avant l’impact';
  @override
  String get freeFallDurationLabel => 'Durée min. de chute libre';
  @override
  String get freeFallDurationDesc =>
      'Durée minimale de la phase de chute libre';
  @override
  String get resetDefaults => 'Réinitialiser les valeurs par défaut';

  // ── Notifications ─────────────────────────────────────────────────────────
  @override
  String get notifTitle => '⚠️ Chute détectée';
  @override
  String get notifBody =>
      'Ouvrez l\'app pour annuler ou envoyer une alerte dans 30 secondes';
}
