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
  /// **'Keine Pflanzen gefunden.'**
  String get group_overview_no_plants;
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
