import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en')
  ];

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @exit.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get exit;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @warning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get warning;

  /// No description provided for @delete_plant_question.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this plant? This is irreversable!'**
  String get delete_plant_question;

  /// No description provided for @delete_rule_question.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this care rule? This is irreversable!'**
  String get delete_rule_question;

  /// No description provided for @username.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// No description provided for @username_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter username...'**
  String get username_hint;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @password_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter password...'**
  String get password_hint;

  /// No description provided for @repeat_password.
  ///
  /// In en, this message translates to:
  /// **'Repeat password'**
  String get repeat_password;

  /// No description provided for @repeat_password_hint.
  ///
  /// In en, this message translates to:
  /// **'Repeat password...'**
  String get repeat_password_hint;

  /// No description provided for @recent_activities.
  ///
  /// In en, this message translates to:
  /// **'Your last activities'**
  String get recent_activities;

  /// No description provided for @no_account_yet.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get no_account_yet;

  /// No description provided for @have_account_already.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get have_account_already;

  /// No description provided for @sign_in.
  ///
  /// In en, this message translates to:
  /// **'Sign in!'**
  String get sign_in;

  /// No description provided for @sign_up.
  ///
  /// In en, this message translates to:
  /// **'Sign up!'**
  String get sign_up;

  /// No description provided for @read_our.
  ///
  /// In en, this message translates to:
  /// **'Read our'**
  String get read_our;

  /// No description provided for @privacy_notice.
  ///
  /// In en, this message translates to:
  /// **'Privacy notice!'**
  String get privacy_notice;

  /// No description provided for @groups.
  ///
  /// In en, this message translates to:
  /// **'Groups'**
  String get groups;

  /// No description provided for @group_star.
  ///
  /// In en, this message translates to:
  /// **'Group*'**
  String get group_star;

  /// No description provided for @plants.
  ///
  /// In en, this message translates to:
  /// **'Plants'**
  String get plants;

  /// No description provided for @homes.
  ///
  /// In en, this message translates to:
  /// **'Homes'**
  String get homes;

  /// No description provided for @home_name_label.
  ///
  /// In en, this message translates to:
  /// **'Home name'**
  String get home_name_label;

  /// No description provided for @home_name_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter home name...'**
  String get home_name_hint;

  /// No description provided for @home_description_label.
  ///
  /// In en, this message translates to:
  /// **'Home description'**
  String get home_description_label;

  /// No description provided for @home_description_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter description of the home...'**
  String get home_description_hint;

  /// No description provided for @task_done_title.
  ///
  /// In en, this message translates to:
  /// **'Task Done?'**
  String get task_done_title;

  /// Confirmation question asking if the user finished the task for a plant
  ///
  /// In en, this message translates to:
  /// **'Have you really completed the task \"{rule}\" for the plant \"{plant}\"?'**
  String task_done_confirmation(Object rule, Object plant);

  /// No description provided for @task_done_confirm_button.
  ///
  /// In en, this message translates to:
  /// **'Of course!'**
  String get task_done_confirm_button;

  /// No description provided for @set_language.
  ///
  /// In en, this message translates to:
  /// **'Set your language'**
  String get set_language;

  /// No description provided for @change_theme.
  ///
  /// In en, this message translates to:
  /// **'Change your theme'**
  String get change_theme;

  /// No description provided for @task_overview_tasks.
  ///
  /// In en, this message translates to:
  /// **'These are your tasks today!'**
  String get task_overview_tasks;

  /// No description provided for @task_overview_check.
  ///
  /// In en, this message translates to:
  /// **'Just tap the icon after completing a task!'**
  String get task_overview_check;

  /// No description provided for @add_plant_plant.
  ///
  /// In en, this message translates to:
  /// **'Plant'**
  String get add_plant_plant;

  /// No description provided for @add_plant_care.
  ///
  /// In en, this message translates to:
  /// **'Care'**
  String get add_plant_care;

  /// No description provided for @add_plant_confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get add_plant_confirm;

  /// No description provided for @add_plant_name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get add_plant_name;

  /// No description provided for @add_plant_name_hint.
  ///
  /// In en, this message translates to:
  /// **'Add plant name...'**
  String get add_plant_name_hint;

  /// No description provided for @add_plant_name_description.
  ///
  /// In en, this message translates to:
  /// **'The plant will be saved under this name in the app'**
  String get add_plant_name_description;

  /// No description provided for @add_plant_scientific_name.
  ///
  /// In en, this message translates to:
  /// **'Scientific Name'**
  String get add_plant_scientific_name;

  /// No description provided for @add_plant_scientific_name_hint.
  ///
  /// In en, this message translates to:
  /// **'Select scientific name...'**
  String get add_plant_scientific_name_hint;

  /// No description provided for @create_plant.
  ///
  /// In en, this message translates to:
  /// **'Create a new plant'**
  String get create_plant;

  /// No description provided for @add_plant_scientific_name_description.
  ///
  /// In en, this message translates to:
  /// **'Additional information is loaded based on the scientific name'**
  String get add_plant_scientific_name_description;

  /// No description provided for @add_plant_group.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get add_plant_group;

  /// No description provided for @create_new_group.
  ///
  /// In en, this message translates to:
  /// **'Create a new group'**
  String get create_new_group;

  /// No description provided for @add_plant_group_description.
  ///
  /// In en, this message translates to:
  /// **'The group determines where the plant can be found in the app'**
  String get add_plant_group_description;

  /// No description provided for @add_plant_description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get add_plant_description;

  /// No description provided for @add_plant_description_hint.
  ///
  /// In en, this message translates to:
  /// **'Add description...'**
  String get add_plant_description_hint;

  /// No description provided for @add_plant_description_description.
  ///
  /// In en, this message translates to:
  /// **'The description allows you to include additional information about the plant'**
  String get add_plant_description_description;

  /// No description provided for @add_plant_care_schedule.
  ///
  /// In en, this message translates to:
  /// **'Configure care schedule'**
  String get add_plant_care_schedule;

  /// No description provided for @add_plant_care_schedule_type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get add_plant_care_schedule_type;

  /// No description provided for @add_plant_care_schedule_type_water.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get add_plant_care_schedule_type_water;

  /// No description provided for @add_plant_care_schedule_type_prune.
  ///
  /// In en, this message translates to:
  /// **'Prune'**
  String get add_plant_care_schedule_type_prune;

  /// No description provided for @add_plant_care_schedule_type_light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get add_plant_care_schedule_type_light;

  /// No description provided for @add_plant_care_schedule_type_custom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get add_plant_care_schedule_type_custom;

  /// No description provided for @add_plant_care_schedule_name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get add_plant_care_schedule_name;

  /// No description provided for @add_plant_care_schedule_instruction.
  ///
  /// In en, this message translates to:
  /// **'Instruction'**
  String get add_plant_care_schedule_instruction;

  /// No description provided for @add_plant_care_schedule_amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get add_plant_care_schedule_amount;

  /// No description provided for @add_plant_care_schedule_duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get add_plant_care_schedule_duration;

  /// No description provided for @add_plant_care_schedule_description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get add_plant_care_schedule_description;

  /// No description provided for @add_plant_care_schedule_schedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get add_plant_care_schedule_schedule;

  /// No description provided for @add_plant_care_schedule_repeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat every'**
  String get add_plant_care_schedule_repeat;

  /// No description provided for @add_plant_care_schedule_week.
  ///
  /// In en, this message translates to:
  /// **'week'**
  String get add_plant_care_schedule_week;

  /// No description provided for @add_plant_care_schedule_weeks.
  ///
  /// In en, this message translates to:
  /// **'weeks'**
  String get add_plant_care_schedule_weeks;

  /// No description provided for @add_plant_prune_amount_little.
  ///
  /// In en, this message translates to:
  /// **'A little'**
  String get add_plant_prune_amount_little;

  /// No description provided for @add_plant_prune_amount_more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get add_plant_prune_amount_more;

  /// No description provided for @add_plant_prune_amount_lot.
  ///
  /// In en, this message translates to:
  /// **'Much'**
  String get add_plant_prune_amount_lot;

  /// No description provided for @add_plant_no_care_schedule_set.
  ///
  /// In en, this message translates to:
  /// **'No plant care rules set yet...'**
  String get add_plant_no_care_schedule_set;

  /// No description provided for @add_plant_care_schedule_minutes.
  ///
  /// In en, this message translates to:
  /// **'minutes'**
  String get add_plant_care_schedule_minutes;

  /// No description provided for @group_overview_no_plants.
  ///
  /// In en, this message translates to:
  /// **'No plants were found.'**
  String get group_overview_no_plants;

  /// No description provided for @add_care_rule_warning.
  ///
  /// In en, this message translates to:
  /// **'Add at least one care rule.'**
  String get add_care_rule_warning;

  /// No description provided for @enter_name_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter name...'**
  String get enter_name_hint;

  /// No description provided for @enter_instruction_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter instruction...'**
  String get enter_instruction_hint;

  /// No description provided for @type_label.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type_label;

  /// Shows schedule like 'Mon - every 1 week' or 'Mon - every 2 weeks'
  ///
  /// In en, this message translates to:
  /// **'{scheduledDays} - every {interval} {interval, plural, one {week} other {weeks}}'**
  String schedule_description(Object scheduledDays, num interval);

  /// No description provided for @home_greeting.
  ///
  /// In en, this message translates to:
  /// **'Good Morning,'**
  String get home_greeting;

  /// No description provided for @home_greeting_suffix.
  ///
  /// In en, this message translates to:
  /// **'!'**
  String get home_greeting_suffix;

  /// No description provided for @home_tasks_today.
  ///
  /// In en, this message translates to:
  /// **'You have {count} {count, plural, one {task} other {tasks}} today'**
  String home_tasks_today(num count);

  /// No description provided for @home_no_tasks_today.
  ///
  /// In en, this message translates to:
  /// **'No tasks left for today!'**
  String get home_no_tasks_today;

  /// No description provided for @group_name_label.
  ///
  /// In en, this message translates to:
  /// **'Group name'**
  String get group_name_label;

  /// No description provided for @group_name_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter group name...'**
  String get group_name_hint;

  /// No description provided for @group_description_label.
  ///
  /// In en, this message translates to:
  /// **'Group description'**
  String get group_description_label;

  /// No description provided for @group_description_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter description...'**
  String get group_description_hint;

  /// No description provided for @group_upload_image_label.
  ///
  /// In en, this message translates to:
  /// **'Upload an Image'**
  String get group_upload_image_label;

  /// No description provided for @activity_history_label.
  ///
  /// In en, this message translates to:
  /// **'Activity history'**
  String get activity_history_label;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return AppLocalizationsDe();
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
