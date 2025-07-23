// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get cancel => 'Cancel';

  @override
  String get exit => 'Exit';

  @override
  String get ok => 'OK';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get settings => 'Settings';

  @override
  String get warning => 'Warning';

  @override
  String get delete_plant_question => 'Are you sure you want to delete this plant? This is irreversable!';

  @override
  String get delete_rule_question => 'Are you sure you want to delete this care rule? This is irreversable!';

  @override
  String get username => 'Username';

  @override
  String get username_hint => 'Enter username...';

  @override
  String get password => 'Password';

  @override
  String get password_hint => 'Enter password...';

  @override
  String get repeat_password => 'Repeat password';

  @override
  String get repeat_password_hint => 'Repeat password...';

  @override
  String get recent_activities => 'Your last activities';

  @override
  String get no_account_yet => 'Don\'t have an account?';

  @override
  String get have_account_already => 'Already have an account?';

  @override
  String get sign_in => 'Sign in!';

  @override
  String get sign_up => 'Sign up!';

  @override
  String get read_our => 'Read our';

  @override
  String get privacy_notice => 'Privacy notice!';

  @override
  String get groups => 'Groups';

  @override
  String get group_star => 'Group*';

  @override
  String get plants => 'Plants';

  @override
  String get homes => 'Homes';

  @override
  String get home_name_label => 'Home name';

  @override
  String get home_name_hint => 'Enter home name...';

  @override
  String get home_description_label => 'Home description';

  @override
  String get home_description_hint => 'Enter description of the home...';

  @override
  String get task_done_title => 'Task Done?';

  @override
  String task_done_confirmation(Object rule, Object plant) {
    return 'Have you really completed the task \"$rule\" for the plant \"$plant\"?';
  }

  @override
  String get task_done_confirm_button => 'Of course!';

  @override
  String get set_language => 'Set your language';

  @override
  String get change_theme => 'Change your theme';

  @override
  String get task_overview_tasks => 'These are your tasks today!';

  @override
  String get task_overview_check => 'Just tap the icon after completing a task!';

  @override
  String get add_plant_plant => 'Plant';

  @override
  String get add_plant_care => 'Care';

  @override
  String get add_plant_confirm => 'Confirm';

  @override
  String get add_plant_name => 'Name';

  @override
  String get add_plant_name_hint => 'Add plant name...';

  @override
  String get add_plant_name_description => 'The plant will be saved under this name in the app';

  @override
  String get add_plant_scientific_name => 'Scientific Name';

  @override
  String get add_plant_scientific_name_hint => 'Select scientific name...';

  @override
  String get create_plant => 'Create a new plant';

  @override
  String get add_plant_scientific_name_description => 'Additional information is loaded based on the scientific name';

  @override
  String get add_plant_group => 'Group';

  @override
  String get create_new_group => 'Create a new group';

  @override
  String get add_plant_group_description => 'The group determines where the plant can be found in the app';

  @override
  String get add_plant_description => 'Description';

  @override
  String get add_plant_description_hint => 'Add description...';

  @override
  String get add_plant_description_description => 'The description allows you to include additional information about the plant';

  @override
  String get add_plant_care_schedule => 'Configure care schedule';

  @override
  String get add_plant_care_schedule_type => 'Type';

  @override
  String get add_plant_care_schedule_type_water => 'Water';

  @override
  String get add_plant_care_schedule_type_prune => 'Prune';

  @override
  String get add_plant_care_schedule_type_light => 'Light';

  @override
  String get add_plant_care_schedule_type_custom => 'Custom';

  @override
  String get add_plant_care_schedule_name => 'Name';

  @override
  String get add_plant_care_schedule_instruction => 'Instruction';

  @override
  String get add_plant_care_schedule_amount => 'Amount';

  @override
  String get add_plant_care_schedule_duration => 'Duration';

  @override
  String get add_plant_care_schedule_description => 'Description';

  @override
  String get add_plant_care_schedule_schedule => 'Schedule';

  @override
  String get add_plant_care_schedule_repeat => 'Repeat every';

  @override
  String get add_plant_care_schedule_week => 'week';

  @override
  String get add_plant_care_schedule_weeks => 'weeks';

  @override
  String get add_plant_prune_amount_little => 'A little';

  @override
  String get add_plant_prune_amount_more => 'More';

  @override
  String get add_plant_prune_amount_lot => 'Much';

  @override
  String get add_plant_no_care_schedule_set => 'No plant care rules set yet...';

  @override
  String get add_plant_care_schedule_minutes => 'minutes';

  @override
  String get group_overview_no_plants => 'No plants were found.';

  @override
  String get add_care_rule_warning => 'Add at least one care rule.';

  @override
  String get enter_name_hint => 'Enter name...';

  @override
  String get enter_instruction_hint => 'Enter instruction...';

  @override
  String get type_label => 'Type';

  @override
  String schedule_description(Object scheduledDays, num interval) {
    String _temp0 = intl.Intl.pluralLogic(
      interval,
      locale: localeName,
      other: 'weeks',
      one: 'week',
    );
    return '$scheduledDays - every $interval $_temp0';
  }

  @override
  String get home_greeting => 'Good Morning,';

  @override
  String get home_greeting_suffix => '!';

  @override
  String home_tasks_today(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'tasks',
      one: 'task',
    );
    return 'You have $count $_temp0 today';
  }

  @override
  String get home_no_tasks_today => 'No tasks left for today!';

  @override
  String get group_name_label => 'Group name';

  @override
  String get group_name_hint => 'Enter group name...';

  @override
  String get group_description_label => 'Group description';

  @override
  String get group_description_hint => 'Enter description...';

  @override
  String get group_upload_image_label => 'Upload an Image';

  @override
  String get activity_history_label => 'Activity history';
}
