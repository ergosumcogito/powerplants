// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get cancel => 'Abbrechen';

  @override
  String get exit => 'Verlassen';

  @override
  String get ok => 'Ok';

  @override
  String get save => 'Speichern';

  @override
  String get delete => 'Löschen';

  @override
  String get settings => 'Einstellungen';

  @override
  String get warning => 'Obacht';

  @override
  String get delete_plant_question => 'Bist du sicher, dass du diese Pflanze löschen willst? Dies kann nicht rückgängig gemacht werden!';

  @override
  String get delete_rule_question => 'Bist du sicher, dass du diese Pflege-Regel löschen willst? Dies kann nicht rückgängig gemacht werden!';

  @override
  String get username => 'Benutzername';

  @override
  String get username_hint => 'Benutzernamen eingeben...';

  @override
  String get password => 'Passwort';

  @override
  String get password_hint => 'Passwort eingeben...';

  @override
  String get repeat_password => 'Passwort wiederholen';

  @override
  String get repeat_password_hint => 'Passwort wiederholen...';

  @override
  String get recent_activities => 'Deine letzten Aktivitäten';

  @override
  String get no_account_yet => 'Noch keinen Account?';

  @override
  String get have_account_already => 'Hast du schon einen Account?';

  @override
  String get sign_in => 'Logg dich ein!';

  @override
  String get sign_up => 'Registriere dich!';

  @override
  String get read_our => 'Lies unsere';

  @override
  String get privacy_notice => 'Datenschutzerklärung!';

  @override
  String get groups => 'Gruppen';

  @override
  String get group_star => 'Gruppe*';

  @override
  String get plants => 'Pflanzen';

  @override
  String get homes => 'Umgebungen';

  @override
  String get home_name_label => 'Umgebungsname';

  @override
  String get home_name_hint => 'Name für die Umgebung eingeben...';

  @override
  String get home_description_label => 'Beschreibung';

  @override
  String get home_description_hint => 'Beschreibung für die Umgebung (Haus/Wohunng...) eingeben...';

  @override
  String get task_done_title => 'Aufgabe erledigt?';

  @override
  String task_done_confirmation(Object rule, Object plant) {
    return 'Hast du die Aufgabe „$rule“ für die Pflanze „$plant“ wirklich erledigt?';
  }

  @override
  String get task_done_confirm_button => 'Natürlich!';

  @override
  String get set_language => 'Sprache wählen';

  @override
  String get change_theme => 'Theme ändern';

  @override
  String get task_overview_tasks => 'Das sind deine heutigen Aufgaben!';

  @override
  String get task_overview_check => 'Tippe auf den Button, wenn du die Aufgabe erledigt hast!';

  @override
  String get add_plant_plant => 'Pflanze';

  @override
  String get add_plant_care => 'Pflege';

  @override
  String get add_plant_confirm => 'Bestätigen';

  @override
  String get add_plant_name => 'Name';

  @override
  String get add_plant_name_hint => 'Pflanzennamen hinzufügen...';

  @override
  String get add_plant_name_description => 'Die Pflanze wird unter diesem Namen in der App gespeichert';

  @override
  String get add_plant_scientific_name => 'Wissenschaftlicher Name';

  @override
  String get add_plant_scientific_name_hint => 'Wissenschaftlichen Namen wählen...';

  @override
  String get create_plant => 'Neue Pflanze erstellen';

  @override
  String get add_plant_scientific_name_description => 'Anhand des wissenschaftlichen Namens werden zusätzliche Informationen geladen';

  @override
  String get add_plant_group => 'Gruppe';

  @override
  String get create_new_group => 'Neue Gruppe erstellen';

  @override
  String get add_plant_group_description => 'Die Gruppe legt fest, wo die Pflanze in der App gefunden werden kann';

  @override
  String get add_plant_description => 'Beschreibung';

  @override
  String get add_plant_description_hint => 'Beschreibung hinzufügen...';

  @override
  String get add_plant_description_description => 'Die Beschreibung bietet Ihnen die Möglichkeit, der Pflanze zusätzliche Informationen beizufügen';

  @override
  String get add_plant_care_schedule => 'Pflegeplan konfigurieren';

  @override
  String get add_plant_care_schedule_type => 'Typ';

  @override
  String get add_plant_care_schedule_type_water => 'Wasser';

  @override
  String get add_plant_care_schedule_type_prune => 'Trimmen';

  @override
  String get add_plant_care_schedule_type_light => 'Licht';

  @override
  String get add_plant_care_schedule_type_custom => 'Eigen';

  @override
  String get add_plant_care_schedule_name => 'Name';

  @override
  String get add_plant_care_schedule_instruction => 'Anweisung';

  @override
  String get add_plant_care_schedule_amount => 'Menge';

  @override
  String get add_plant_care_schedule_duration => 'Dauer';

  @override
  String get add_plant_care_schedule_description => 'Beschreibung';

  @override
  String get add_plant_care_schedule_schedule => 'Zeitplan';

  @override
  String get add_plant_care_schedule_repeat => 'Alle wiederholen';

  @override
  String get add_plant_care_schedule_week => 'Woche';

  @override
  String get add_plant_care_schedule_weeks => 'Wochen';

  @override
  String get add_plant_prune_amount_little => 'Ein wenig';

  @override
  String get add_plant_prune_amount_more => 'Mittel';

  @override
  String get add_plant_prune_amount_lot => 'Viel';

  @override
  String get add_plant_no_care_schedule_set => 'Es wurden noch keine Pflegeregeln hinzugefügt...';

  @override
  String get add_plant_care_schedule_minutes => 'Minuten';

  @override
  String get group_overview_no_plants => 'Keine Pflanzen gefunden.';

  @override
  String get add_care_rule_warning => 'Bitte füge mindestens eine Pflegeregel hinzu.';

  @override
  String get enter_name_hint => 'Namen hinzufügen...';

  @override
  String get enter_instruction_hint => 'Anweisung hinzufügen...';

  @override
  String get type_label => 'Typ';

  @override
  String schedule_description(Object scheduledDays, num interval) {
    String _temp0 = intl.Intl.pluralLogic(
      interval,
      locale: localeName,
      other: 'Wochen',
      one: 'Woche',
    );
    return '$scheduledDays - alle $interval $_temp0';
  }

  @override
  String get home_greeting => 'Guten Morgen,';

  @override
  String get home_greeting_suffix => '!';

  @override
  String home_tasks_today(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aufgaben',
      one: 'Aufgabe',
    );
    return 'Du hast heute $count $_temp0';
  }

  @override
  String get home_no_tasks_today => 'Für heute stehen keine Aufgaben mehr an!';

  @override
  String get group_name_label => 'Gruppenname';

  @override
  String get group_name_hint => 'Gruppennamen eingeben...';

  @override
  String get group_description_label => 'Gruppenbeschreibung';

  @override
  String get group_description_hint => 'Beschreibung eingeben...';

  @override
  String get group_upload_image_label => 'Bild hochladen';

  @override
  String get activity_history_label => 'Aktivitätsverlauf';
}
