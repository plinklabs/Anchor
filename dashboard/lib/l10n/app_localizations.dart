import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_nl.dart';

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
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('nl'),
  ];

  /// No description provided for @actionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// No description provided for @actionDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get actionDelete;

  /// No description provided for @actionRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get actionRemove;

  /// No description provided for @actionAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get actionAdd;

  /// No description provided for @actionSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get actionSave;

  /// No description provided for @actionCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get actionCreate;

  /// No description provided for @actionImport.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get actionImport;

  /// No description provided for @actionClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get actionClose;

  /// No description provided for @actionRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get actionRetry;

  /// No description provided for @actionLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get actionLoadMore;

  /// No description provided for @actionApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get actionApprove;

  /// No description provided for @actionDeny.
  ///
  /// In en, this message translates to:
  /// **'Deny'**
  String get actionDeny;

  /// No description provided for @badgeLive.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get badgeLive;

  /// No description provided for @badgeEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get badgeEnded;

  /// No description provided for @badgeArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get badgeArchived;

  /// No description provided for @statusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get statusActive;

  /// No description provided for @statusInactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get statusInactive;

  /// No description provided for @commonLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get commonLoading;

  /// No description provided for @commonNone.
  ///
  /// In en, this message translates to:
  /// **'(none)'**
  String get commonNone;

  /// No description provided for @loginEyebrow.
  ///
  /// In en, this message translates to:
  /// **'Anchor for teachers'**
  String get loginEyebrow;

  /// No description provided for @loginHeadline.
  ///
  /// In en, this message translates to:
  /// **'Ready when your class is.'**
  String get loginHeadline;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your school account to start a focus session for a class.'**
  String get loginSubtitle;

  /// No description provided for @loginSignInButton.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Microsoft'**
  String get loginSignInButton;

  /// No description provided for @loginTimeoutError.
  ///
  /// In en, this message translates to:
  /// **'Signing in is taking longer than expected. Please try again.'**
  String get loginTimeoutError;

  /// No description provided for @loginError.
  ///
  /// In en, this message translates to:
  /// **'Could not sign you in. Please try again.'**
  String get loginError;

  /// No description provided for @shellNavHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get shellNavHome;

  /// No description provided for @shellNavClasses.
  ///
  /// In en, this message translates to:
  /// **'Classes'**
  String get shellNavClasses;

  /// No description provided for @shellNavHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get shellNavHistory;

  /// No description provided for @shellNavAdmin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get shellNavAdmin;

  /// App-bar sign-out label. Stored pre-uppercased to match the source treatment.
  ///
  /// In en, this message translates to:
  /// **'SIGN OUT'**
  String get shellSignOut;

  /// Link to the source code of the running version, on the sign-in page and in the shared chrome. AGPL-3.0 is the license name; keep it as is.
  ///
  /// In en, this message translates to:
  /// **'Source code · AGPL-3.0'**
  String get sourceCodeLink;

  /// No description provided for @shellSectionPastSessions.
  ///
  /// In en, this message translates to:
  /// **'Past sessions'**
  String get shellSectionPastSessions;

  /// No description provided for @shellSectionLiveSession.
  ///
  /// In en, this message translates to:
  /// **'Live session'**
  String get shellSectionLiveSession;

  /// No description provided for @shellSectionPastSession.
  ///
  /// In en, this message translates to:
  /// **'Past session'**
  String get shellSectionPastSession;

  /// No description provided for @adminNavBundles.
  ///
  /// In en, this message translates to:
  /// **'Bundles'**
  String get adminNavBundles;

  /// No description provided for @adminNavAdmins.
  ///
  /// In en, this message translates to:
  /// **'Admins'**
  String get adminNavAdmins;

  /// No description provided for @adminNavSchools.
  ///
  /// In en, this message translates to:
  /// **'Schools'**
  String get adminNavSchools;

  /// Shown when an authenticated user lacks the Teacher role (a 403).
  ///
  /// In en, this message translates to:
  /// **'Your account isn\'t set up as a teacher yet. Ask an administrator to grant access.'**
  String get apiError403;

  /// Shown on an admin page when the API refuses the signed-in user admin access (a 403).
  ///
  /// In en, this message translates to:
  /// **'Your account doesn\'t have admin access. Ask an administrator to grant it.'**
  String get apiError403Admin;

  /// No description provided for @homeLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load start-session data. Please try again.'**
  String get homeLoadError;

  /// No description provided for @homeStartError.
  ///
  /// In en, this message translates to:
  /// **'Failed to start session. Please try again.'**
  String get homeStartError;

  /// No description provided for @homeEndError.
  ///
  /// In en, this message translates to:
  /// **'Failed to end session. Please try again.'**
  String get homeEndError;

  /// No description provided for @homeActiveSessionFallback.
  ///
  /// In en, this message translates to:
  /// **'Active session'**
  String get homeActiveSessionFallback;

  /// No description provided for @homeStillRunning.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Still running} other{Still running — {count} sessions}}'**
  String homeStillRunning(int count);

  /// No description provided for @homeHeadline.
  ///
  /// In en, this message translates to:
  /// **'Start a focus session.'**
  String get homeHeadline;

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a class and start. Students join with the code shown on the session screen.'**
  String get homeSubtitle;

  /// No description provided for @homeNoClasses.
  ///
  /// In en, this message translates to:
  /// **'No classes assigned to you yet.'**
  String get homeNoClasses;

  /// No description provided for @homeYourDepartment.
  ///
  /// In en, this message translates to:
  /// **'YOUR DEPARTMENT · {department}'**
  String homeYourDepartment(String department);

  /// No description provided for @homeClassLabel.
  ///
  /// In en, this message translates to:
  /// **'Class'**
  String get homeClassLabel;

  /// No description provided for @homeSelectClass.
  ///
  /// In en, this message translates to:
  /// **'Select a class'**
  String get homeSelectClass;

  /// No description provided for @homeStartSessionFor.
  ///
  /// In en, this message translates to:
  /// **'Start session for {name}'**
  String homeStartSessionFor(String name);

  /// No description provided for @homeStartedAt.
  ///
  /// In en, this message translates to:
  /// **'STARTED {time}'**
  String homeStartedAt(String time);

  /// No description provided for @homeResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get homeResume;

  /// No description provided for @homeEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get homeEnd;

  /// Label of the start form's choice of when the session ends (#447).
  ///
  /// In en, this message translates to:
  /// **'Session ends'**
  String get homeEndLabel;

  /// No description provided for @homeEndThisPeriod.
  ///
  /// In en, this message translates to:
  /// **'At the end of this period ({time})'**
  String homeEndThisPeriod(String time);

  /// No description provided for @homeEndNextPeriod.
  ///
  /// In en, this message translates to:
  /// **'At the end of the next period ({time})'**
  String homeEndNextPeriod(String time);

  /// No description provided for @homeEndSpecificTime.
  ///
  /// In en, this message translates to:
  /// **'At a time I pick'**
  String get homeEndSpecificTime;

  /// No description provided for @homeEndTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'End time'**
  String get homeEndTimeLabel;

  /// No description provided for @homeEndTimeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Use a time like 11:30.'**
  String get homeEndTimeInvalid;

  /// No description provided for @homeEndTimeTooLate.
  ///
  /// In en, this message translates to:
  /// **'Pick a time no later than {time}.'**
  String homeEndTimeTooLate(String time);

  /// No description provided for @homeEndPeriodChanged.
  ///
  /// In en, this message translates to:
  /// **'The lesson period has changed in the meantime. Check when the session ends, then start it again.'**
  String get homeEndPeriodChanged;

  /// No description provided for @classesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load classes. Please try again.'**
  String get classesLoadError;

  /// No description provided for @classesLoadSchoolsError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load schools. The selector may be incomplete.'**
  String get classesLoadSchoolsError;

  /// No description provided for @classesLoadRosterError.
  ///
  /// In en, this message translates to:
  /// **'Could not load roster. Please try again.'**
  String get classesLoadRosterError;

  /// No description provided for @classesDeleteClass.
  ///
  /// In en, this message translates to:
  /// **'Delete class'**
  String get classesDeleteClass;

  /// No description provided for @classesDeleteClassBody.
  ///
  /// In en, this message translates to:
  /// **'Delete {name} ({year})? This removes the class and its roster.'**
  String classesDeleteClassBody(String name, String year);

  /// No description provided for @classesDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete class. Please try again.'**
  String get classesDeleteError;

  /// The delete dialog for a class with sessions (#395).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{name} ({year}) has 1 session. Deleting the class deletes it too, and with it the students\' activity data. This can\'t be undone.} other{{name} ({year}) has {count} sessions. Deleting the class deletes them too, and with them the students\' activity data. This can\'t be undone.}}'**
  String classesDeleteWithSessionsBody(int count, String name, String year);

  /// No description provided for @classesDeleteArchiveInstead.
  ///
  /// In en, this message translates to:
  /// **'Only want it out of your lists? Archive it instead: its sessions stay, and you can restore it later.'**
  String get classesDeleteArchiveInstead;

  /// No description provided for @classesDeleteTypeName.
  ///
  /// In en, this message translates to:
  /// **'Type {name} to confirm'**
  String classesDeleteTypeName(String name);

  /// No description provided for @classesDeleteWithSessions.
  ///
  /// In en, this message translates to:
  /// **'Delete class and sessions'**
  String get classesDeleteWithSessions;

  /// No description provided for @classesDeleteRunningError.
  ///
  /// In en, this message translates to:
  /// **'A session of this class is still running. End it, then delete the class.'**
  String get classesDeleteRunningError;

  /// No description provided for @classesDeleteHasSessionsError.
  ///
  /// In en, this message translates to:
  /// **'A session was started for this class since the page loaded. Reload the page and try again.'**
  String get classesDeleteHasSessionsError;

  /// No description provided for @classesArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get classesArchive;

  /// No description provided for @classesArchiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Archive class?'**
  String get classesArchiveTitle;

  /// No description provided for @classesArchiveBody.
  ///
  /// In en, this message translates to:
  /// **'{name} ({year}) leaves your class list and the class picker on Home, and no session can start for it. Its roster and past sessions stay. You can restore it under Archived, above the class list.'**
  String classesArchiveBody(String name, String year);

  /// No description provided for @classesArchiveError.
  ///
  /// In en, this message translates to:
  /// **'Could not archive the class. Please try again.'**
  String get classesArchiveError;

  /// No description provided for @classesRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get classesRestore;

  /// No description provided for @classesRestoreError.
  ///
  /// In en, this message translates to:
  /// **'Could not restore the class. Please try again.'**
  String get classesRestoreError;

  /// No description provided for @classesShowArchived.
  ///
  /// In en, this message translates to:
  /// **'Show archived classes'**
  String get classesShowArchived;

  /// No description provided for @classesSaveCodesError.
  ///
  /// In en, this message translates to:
  /// **'Could not save school + code. Please try again.'**
  String get classesSaveCodesError;

  /// No description provided for @classesAddMemberError.
  ///
  /// In en, this message translates to:
  /// **'Failed to add member. Please try again.'**
  String get classesAddMemberError;

  /// No description provided for @classesRemoveMemberTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove member'**
  String get classesRemoveMemberTitle;

  /// No description provided for @classesRemoveMemberBody.
  ///
  /// In en, this message translates to:
  /// **'Remove {name} from {className}? They will stop receiving session broadcasts on the next session start.'**
  String classesRemoveMemberBody(String name, String className);

  /// No description provided for @classesRemoveMemberError.
  ///
  /// In en, this message translates to:
  /// **'Failed to remove member. Please try again.'**
  String get classesRemoveMemberError;

  /// No description provided for @classesCsvNoRows.
  ///
  /// In en, this message translates to:
  /// **'No valid rows in CSV.'**
  String get classesCsvNoRows;

  /// No description provided for @classesImportError.
  ///
  /// In en, this message translates to:
  /// **'Import failed. Please try again.'**
  String get classesImportError;

  /// No description provided for @classesGraphImportError.
  ///
  /// In en, this message translates to:
  /// **'Populate from Graph failed. Please try again.'**
  String get classesGraphImportError;

  /// No description provided for @classesPickClass.
  ///
  /// In en, this message translates to:
  /// **'Pick a class on the left.'**
  String get classesPickClass;

  /// No description provided for @classesListHeader.
  ///
  /// In en, this message translates to:
  /// **'Classes'**
  String get classesListHeader;

  /// No description provided for @classesNewClass.
  ///
  /// In en, this message translates to:
  /// **'New class'**
  String get classesNewClass;

  /// No description provided for @classesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No classes you teach. Create one with \"New class\".'**
  String get classesEmpty;

  /// No description provided for @classesSetScopeFirst.
  ///
  /// In en, this message translates to:
  /// **'Set school + code first'**
  String get classesSetScopeFirst;

  /// No description provided for @classesImportCsv.
  ///
  /// In en, this message translates to:
  /// **'Import CSV'**
  String get classesImportCsv;

  /// No description provided for @classesPopulateFromGraph.
  ///
  /// In en, this message translates to:
  /// **'Populate from Graph'**
  String get classesPopulateFromGraph;

  /// No description provided for @classesSchoolLabel.
  ///
  /// In en, this message translates to:
  /// **'School'**
  String get classesSchoolLabel;

  /// No description provided for @classesClassCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Class code'**
  String get classesClassCodeLabel;

  /// No description provided for @classesHint3A.
  ///
  /// In en, this message translates to:
  /// **'e.g. 3A'**
  String get classesHint3A;

  /// No description provided for @classesNoMembers.
  ///
  /// In en, this message translates to:
  /// **'No members yet.'**
  String get classesNoMembers;

  /// No description provided for @classesDisplayName.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get classesDisplayName;

  /// No description provided for @classesRole.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get classesRole;

  /// No description provided for @classesImportAdded.
  ///
  /// In en, this message translates to:
  /// **'{count} added'**
  String classesImportAdded(int count);

  /// No description provided for @classesImportAlready.
  ///
  /// In en, this message translates to:
  /// **'{count} already member'**
  String classesImportAlready(int count);

  /// No description provided for @classesImportUnresolved.
  ///
  /// In en, this message translates to:
  /// **'{count} unresolved'**
  String classesImportUnresolved(int count);

  /// No description provided for @classesImportWrongSchool.
  ///
  /// In en, this message translates to:
  /// **'{count} wrong school'**
  String classesImportWrongSchool(int count);

  /// No description provided for @classesBlank.
  ///
  /// In en, this message translates to:
  /// **'(blank)'**
  String get classesBlank;

  /// No description provided for @classesCreateError.
  ///
  /// In en, this message translates to:
  /// **'Could not create class. Please try again.'**
  String get classesCreateError;

  /// No description provided for @classesCreateArchivedClash.
  ///
  /// In en, this message translates to:
  /// **'{name} ({year}) already exists and is archived. Restore it instead: switch on Archived above the class list.'**
  String classesCreateArchivedClash(String name, String year);

  /// No description provided for @classesNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get classesNameLabel;

  /// No description provided for @classesSchoolYearLabel.
  ///
  /// In en, this message translates to:
  /// **'School year'**
  String get classesSchoolYearLabel;

  /// No description provided for @classesSchoolYearHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 2025-2026'**
  String get classesSchoolYearHint;

  /// No description provided for @classesSchoolOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'School (optional)'**
  String get classesSchoolOptionalLabel;

  /// No description provided for @classesClassCodeOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Class code (optional)'**
  String get classesClassCodeOptionalLabel;

  /// No description provided for @classesCsvDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Import roster from CSV'**
  String get classesCsvDialogTitle;

  /// No description provided for @classesCsvDialogBody.
  ///
  /// In en, this message translates to:
  /// **'Paste a CSV with a header row. Required column: upn (the user principal name, e.g. student@school.be). Names are looked up in the directory automatically.'**
  String get classesCsvDialogBody;

  /// No description provided for @classesCsvHint.
  ///
  /// In en, this message translates to:
  /// **'upn\nalice@school.be\nbob@school.be\n...'**
  String get classesCsvHint;

  /// No description provided for @classesCsvEmpty.
  ///
  /// In en, this message translates to:
  /// **'CSV is empty.'**
  String get classesCsvEmpty;

  /// No description provided for @classesCsvHeaderMissing.
  ///
  /// In en, this message translates to:
  /// **'Header must include upn.'**
  String get classesCsvHeaderMissing;

  /// No description provided for @sessionUpdateBundlesError.
  ///
  /// In en, this message translates to:
  /// **'Could not update the allowed bundles. Please try again.'**
  String get sessionUpdateBundlesError;

  /// No description provided for @sessionApproveError.
  ///
  /// In en, this message translates to:
  /// **'Could not approve the request. Please try again.'**
  String get sessionApproveError;

  /// No description provided for @sessionDenyError.
  ///
  /// In en, this message translates to:
  /// **'Could not deny the request. Please try again.'**
  String get sessionDenyError;

  /// No description provided for @sessionCopiedCode.
  ///
  /// In en, this message translates to:
  /// **'Copied {code}'**
  String sessionCopiedCode(String code);

  /// No description provided for @sessionConnectError.
  ///
  /// In en, this message translates to:
  /// **'Could not connect to the live feed for this session. Reload the page to try again.'**
  String get sessionConnectError;

  /// No description provided for @sessionEndError.
  ///
  /// In en, this message translates to:
  /// **'Failed to end session. Please try again.'**
  String get sessionEndError;

  /// No description provided for @sessionLeaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave this session?'**
  String get sessionLeaveTitle;

  /// No description provided for @sessionLeaveBody.
  ///
  /// In en, this message translates to:
  /// **'This session is still running and students stay enforced. End it for everyone, or leave it running and come back to it later from the home screen?'**
  String get sessionLeaveBody;

  /// No description provided for @sessionLeaveRunning.
  ///
  /// In en, this message translates to:
  /// **'Leave running'**
  String get sessionLeaveRunning;

  /// No description provided for @sessionEndSession.
  ///
  /// In en, this message translates to:
  /// **'End session'**
  String get sessionEndSession;

  /// No description provided for @sessionTitleFallback.
  ///
  /// In en, this message translates to:
  /// **'Session'**
  String get sessionTitleFallback;

  /// No description provided for @sessionTitleSpec.
  ///
  /// In en, this message translates to:
  /// **'Session {datetime}'**
  String sessionTitleSpec(String datetime);

  /// The planned end of a live session, after its start in the header (#447).
  ///
  /// In en, this message translates to:
  /// **'ends {time}'**
  String sessionEndsAt(String time);

  /// No description provided for @sessionHeadlineFallback.
  ///
  /// In en, this message translates to:
  /// **'Live session'**
  String get sessionHeadlineFallback;

  /// No description provided for @sessionConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting to the live feed…'**
  String get sessionConnecting;

  /// No description provided for @sessionReconnecting.
  ///
  /// In en, this message translates to:
  /// **'Connection lost — reconnecting. Live updates are paused.'**
  String get sessionReconnecting;

  /// No description provided for @sessionDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Disconnected — live updates are paused.'**
  String get sessionDisconnected;

  /// No description provided for @sessionReconnect.
  ///
  /// In en, this message translates to:
  /// **'Reconnect'**
  String get sessionReconnect;

  /// No description provided for @sessionActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get sessionActivity;

  /// No description provided for @sessionLeaveTooltip.
  ///
  /// In en, this message translates to:
  /// **'Leave session'**
  String get sessionLeaveTooltip;

  /// No description provided for @sessionEndedBanner.
  ///
  /// In en, this message translates to:
  /// **'Session ended — event stream stopped.'**
  String get sessionEndedBanner;

  /// No description provided for @sessionWaitingEvents.
  ///
  /// In en, this message translates to:
  /// **'Waiting for events…'**
  String get sessionWaitingEvents;

  /// Switch above the live session's activity feed (#491). Off (the default), the feed shows only what needs the teacher's attention; on, everything, joins included.
  ///
  /// In en, this message translates to:
  /// **'Show all activity'**
  String get feedShowAll;

  /// In the live activity feed when events came in but none needs the teacher's attention, so with 'Show all activity' off they are all hidden (#491).
  ///
  /// In en, this message translates to:
  /// **'Nothing that needs your attention yet'**
  String get feedNothingNeedsAttention;

  /// No description provided for @feedSessionStarted.
  ///
  /// In en, this message translates to:
  /// **'Session started.'**
  String get feedSessionStarted;

  /// No description provided for @feedSessionStartedCode.
  ///
  /// In en, this message translates to:
  /// **'Session started, code {code}.'**
  String feedSessionStartedCode(String code);

  /// Live feed sentence for a session starting (#491). {apps} is feedApps, {sites} is feedSites.
  ///
  /// In en, this message translates to:
  /// **'Session started, code {code}: {apps} and {sites} allowed.'**
  String feedSessionStartedAllowed(String code, String apps, String sites);

  /// No description provided for @feedApps.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{no apps} =1{1 app} other{{count} apps}}'**
  String feedApps(int count);

  /// No description provided for @feedSites.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{no websites} =1{1 website} other{{count} websites}}'**
  String feedSites(int count);

  /// No description provided for @feedSessionEnded.
  ///
  /// In en, this message translates to:
  /// **'Session ended.'**
  String get feedSessionEnded;

  /// Live feed sentences about a student (#491): 'who' is 'named' when the student's name is known, anything else when it isn't.
  ///
  /// In en, this message translates to:
  /// **'{who, select, named{{name} joined.} other{A student joined.}}'**
  String feedJoined(String who, String name);

  /// No description provided for @feedLeft.
  ///
  /// In en, this message translates to:
  /// **'{who, select, named{{name} left the session.} other{A student left the session.}}'**
  String feedLeft(String who, String name);

  /// No description provided for @feedDeclined.
  ///
  /// In en, this message translates to:
  /// **'{who, select, named{{name} declined the session.} other{A student declined the session.}}'**
  String feedDeclined(String who, String name);

  /// No description provided for @feedNotJoined.
  ///
  /// In en, this message translates to:
  /// **'{who, select, named{{name} hasn\'t joined yet.} other{A student hasn\'t joined yet.}}'**
  String feedNotJoined(String who, String name);

  /// The student joined, but their agent never sent a heartbeat, so apps aren't blocked on their laptop (#444).
  ///
  /// In en, this message translates to:
  /// **'{who, select, named{{name}\'s agent hasn\'t reported in.} other{A student\'s agent hasn\'t reported in.}}'**
  String feedAgentMissing(String who, String name);

  /// No description provided for @feedAgentStopped.
  ///
  /// In en, this message translates to:
  /// **'{who, select, named{{name}\'s agent stopped reporting.} other{A student\'s agent stopped reporting.}}'**
  String feedAgentStopped(String who, String name);

  /// No description provided for @feedAgentBack.
  ///
  /// In en, this message translates to:
  /// **'{who, select, named{{name} is connected again.} other{A student is connected again.}}'**
  String feedAgentBack(String who, String name);

  /// A student's live state changed to one the dashboard has no sentence for.
  ///
  /// In en, this message translates to:
  /// **'{who, select, named{{name}\'s status changed.} other{A student\'s status changed.}}'**
  String feedStateChanged(String who, String name);

  /// No description provided for @feedAsks.
  ///
  /// In en, this message translates to:
  /// **'{who, select, named{{name} asks for access to {host}.} other{A student asks for access to {host}.}}'**
  String feedAsks(String who, String name, String host);

  /// Stands in for the site in feedAsks when an access request names none.
  ///
  /// In en, this message translates to:
  /// **'a website'**
  String get feedSomeSite;

  /// Tamper report extension_disabled: the agent saw the Edge extension go away.
  ///
  /// In en, this message translates to:
  /// **'{who, select, named{{name}\'s Anchor extension was switched off or removed.} other{A student\'s Anchor extension was switched off or removed.}}'**
  String feedTamperExtensionDisabled(String who, String name);

  /// Tamper report extension_not_connected (#556): the Anchor extension is installed in the student's open Edge profile, but its link to the agent never came up, not even after the agent woke it; the agent paused Edge. The student switched nothing off.
  ///
  /// In en, this message translates to:
  /// **'{who, select, named{{name}\'s Anchor extension isn\'t connected to Anchor, so Edge is paused.} other{A student\'s Anchor extension isn\'t connected to Anchor, so Edge is paused.}}'**
  String feedTamperExtensionNotConnected(String who, String name);

  /// Tamper report extension_silent: the extension stopped reporting (Edge closed, or the extension stopped).
  ///
  /// In en, this message translates to:
  /// **'{who, select, named{{name}\'s Anchor extension is off or not responding.} other{A student\'s Anchor extension is off or not responding.}}'**
  String feedTamperExtensionSilent(String who, String name);

  /// No description provided for @feedTamperInPrivate.
  ///
  /// In en, this message translates to:
  /// **'{who, select, named{{name} opened an InPrivate window.} other{A student opened an InPrivate window.}}'**
  String feedTamperInPrivate(String who, String name);

  /// Tamper report host_permission_revoked: the extension's site access was turned down from 'On all sites'.
  ///
  /// In en, this message translates to:
  /// **'{who, select, named{{name} limited the Anchor extension\'s access to websites.} other{A student limited the Anchor extension\'s access to websites.}}'**
  String feedTamperSiteAccess(String who, String name);

  /// Tamper report outside_school_profile (#525): during a session a window of another Edge profile or a Guest window stayed open, paused, after the student was asked to close it.
  ///
  /// In en, this message translates to:
  /// **'{who, select, named{{name} kept an Edge window open outside the school profile.} other{A student kept an Edge window open outside the school profile.}}'**
  String feedTamperOutsideSchoolProfile(String who, String name);

  /// Tamper report school_profile_missing (#525): during a session no Edge profile was signed in with the student's school account (Edge stays paused), and the student did not sign in in time.
  ///
  /// In en, this message translates to:
  /// **'{who, select, named{{name} is not signed in to Edge with their school account.} other{A student is not signed in to Edge with their school account.}}'**
  String feedTamperSchoolProfileMissing(String who, String name);

  /// Tamper report school_profile_without_extension (#536): during a session the student was signed in to Edge with their school account, but in a profile without the Anchor extension (Edge stays paused, its button opens the store listing in that profile), and the student did not add the extension in time.
  ///
  /// In en, this message translates to:
  /// **'{who, select, named{{name} hasn\'t added Anchor to their school profile in Edge.} other{A student hasn\'t added Anchor to their school profile in Edge.}}'**
  String feedTamperSchoolProfileWithoutExtension(String who, String name);

  /// Test phase only (#515). UnfilteredSite (#526): during a session the student's agent saw an off-list website open in Edge (the school profile's window in front) that the extension did not block. Live feed and past session's event log. {host} is the site's host only.
  ///
  /// In en, this message translates to:
  /// **'{who, select, named{{name} had {host} open in Edge, which isn\'t allowed, and it wasn\'t blocked.} other{A student had {host} open in Edge, which isn\'t allowed, and it wasn\'t blocked.}}'**
  String feedUnfilteredSite(String who, String name, String host);

  /// A tamper report of a kind the dashboard has no sentence for.
  ///
  /// In en, this message translates to:
  /// **'{who, select, named{Tampering detected on {name}\'s computer.} other{Tampering detected on a student\'s computer.}}'**
  String feedTamperOther(String who, String name);

  /// Live feed sentence for an event the dashboard doesn't know (#491): never the raw event.
  ///
  /// In en, this message translates to:
  /// **'Something happened in the session.'**
  String get feedOther;

  /// Stands in for the app in feedSwitchedApp and feedAppBlocked when an app switch names none (#498).
  ///
  /// In en, this message translates to:
  /// **'an app'**
  String get feedSomeApp;

  /// Past session's event log (#498): the student brought an app to the front. {app} is the app's program name as Windows knows it (msedge, WINWORD).
  ///
  /// In en, this message translates to:
  /// **'{who, select, named{{name} switched to {app}.} other{A student switched to {app}.}}'**
  String feedSwitchedApp(String who, String name, String app);

  /// Past session's event log (#498): the agent kept an app that isn't allowed from the front.
  ///
  /// In en, this message translates to:
  /// **'{who, select, named{{name} tried to open {app}, which isn\'t allowed.} other{A student tried to open {app}, which isn\'t allowed.}}'**
  String feedAppBlocked(String who, String name, String app);

  /// Past session's event log (#498): the extension blocked a website.
  ///
  /// In en, this message translates to:
  /// **'{who, select, named{{name} tried to open {host}, which isn\'t allowed.} other{A student tried to open {host}, which isn\'t allowed.}}'**
  String feedSiteBlocked(String who, String name, String host);

  /// Past session's event log (#498): the teacher approved a student's access request for that student.
  ///
  /// In en, this message translates to:
  /// **'{who, select, named{Access to {host} was approved for {name}.} other{Access to {host} was approved for a student.}}'**
  String feedApprovedFor(String who, String name, String host);

  /// Past session's event log (#498): the teacher approved an access request for the whole class.
  ///
  /// In en, this message translates to:
  /// **'Access to {host} was approved for the whole class.'**
  String feedApprovedForClass(String host);

  /// Past session's event log (#523): the teacher denied a student's access request. The student may have asked again after it.
  ///
  /// In en, this message translates to:
  /// **'{who, select, named{Access to {host} was denied for {name}.} other{Access to {host} was denied for a student.}}'**
  String feedDeniedFor(String who, String name, String host);

  /// No description provided for @sessionStateStale.
  ///
  /// In en, this message translates to:
  /// **'Agent stopped reporting'**
  String get sessionStateStale;

  /// Live roster state of a student who joined, but whose agent never sent a heartbeat: usually only the Edge extension joined, so apps aren't blocked on that laptop (#444).
  ///
  /// In en, this message translates to:
  /// **'Agent not connected'**
  String get sessionStateAgentMissing;

  /// Tooltip on the 'Agent not connected' roster state, saying what it means for the teacher (#444).
  ///
  /// In en, this message translates to:
  /// **'Only the browser extension joined. Apps aren\'t being blocked on this laptop.'**
  String get sessionStateAgentMissingTooltip;

  /// Live roster state of a class member whose laptop still hasn't joined the session 30 seconds after it started: no working Anchor on it, or the student is absent (#493).
  ///
  /// In en, this message translates to:
  /// **'Not connected'**
  String get sessionStateNotConnected;

  /// Tooltip on the 'Not connected' roster state, saying what it means for the teacher (#493).
  ///
  /// In en, this message translates to:
  /// **'This laptop hasn\'t joined the session. Nothing is being blocked for this student, or they\'re absent.'**
  String get sessionStateNotConnectedTooltip;

  /// No description provided for @sessionStateLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get sessionStateLeft;

  /// No description provided for @sessionStateDeclined.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get sessionStateDeclined;

  /// No description provided for @sessionStateNotJoined.
  ///
  /// In en, this message translates to:
  /// **'Not joined'**
  String get sessionStateNotJoined;

  /// No description provided for @sessionStateInSession.
  ///
  /// In en, this message translates to:
  /// **'In session'**
  String get sessionStateInSession;

  /// No description provided for @sessionStateUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get sessionStateUnknown;

  /// No description provided for @sessionStudentsCount.
  ///
  /// In en, this message translates to:
  /// **'Students ({joined}/{total} in session)'**
  String sessionStudentsCount(int joined, int total);

  /// No description provided for @sessionTamperTooltip.
  ///
  /// In en, this message translates to:
  /// **'Tampering detected'**
  String get sessionTamperTooltip;

  /// No description provided for @sessionPendingRequests.
  ///
  /// In en, this message translates to:
  /// **'Pending requests'**
  String get sessionPendingRequests;

  /// No description provided for @sessionMoreApprovalOptions.
  ///
  /// In en, this message translates to:
  /// **'More approval options'**
  String get sessionMoreApprovalOptions;

  /// Shown on a live or past session page when the session belongs to another teacher, so the API refuses it with a 403 (#369, #382).
  ///
  /// In en, this message translates to:
  /// **'This session isn\'t available to you. Only the teacher who started it can open it.'**
  String get sessionNotYours;

  /// No description provided for @sessionApproveWholeClass.
  ///
  /// In en, this message translates to:
  /// **'Approve for whole class'**
  String get sessionApproveWholeClass;

  /// No description provided for @sessionSummary.
  ///
  /// In en, this message translates to:
  /// **'Session summary'**
  String get sessionSummary;

  /// No description provided for @sessionAllowedBundles.
  ///
  /// In en, this message translates to:
  /// **'Allowed bundles'**
  String get sessionAllowedBundles;

  /// No description provided for @sessionNoBundles.
  ///
  /// In en, this message translates to:
  /// **'No bundles available yet.'**
  String get sessionNoBundles;

  /// No description provided for @sessionJoinCode.
  ///
  /// In en, this message translates to:
  /// **'Join code'**
  String get sessionJoinCode;

  /// No description provided for @sessionCopyCode.
  ///
  /// In en, this message translates to:
  /// **'Copy code'**
  String get sessionCopyCode;

  /// Under the join code on the live session page. The teacher isn't held to their own session; to take part, they join with this code from the agent's join dialog, titled 'Join by code' (#410).
  ///
  /// In en, this message translates to:
  /// **'Taking part yourself? Use \'Join by code\' in the agent.'**
  String get sessionTakePartHint;

  /// Title of the dialog that sets up live-session alerts, and the tooltip of the bell that opens it, in the app bar and in the live session header (#454).
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get alertsTitle;

  /// No description provided for @alertsIntro.
  ///
  /// In en, this message translates to:
  /// **'During a live session, the dashboard tells you when something needs you, also while it\'s in a background tab: it plays a short sound, the tab\'s title counts what you haven\'t seen yet, and pop-ups, if you turn them on, show it on top of other apps.'**
  String get alertsIntro;

  /// No description provided for @alertsSound.
  ///
  /// In en, this message translates to:
  /// **'Play a sound'**
  String get alertsSound;

  /// Label above the switches for each kind of alert; each switch label continues the sentence.
  ///
  /// In en, this message translates to:
  /// **'Alert me when'**
  String get alertsCategoriesLabel;

  /// No description provided for @alertsAccessRequest.
  ///
  /// In en, this message translates to:
  /// **'A student asks for access to a site'**
  String get alertsAccessRequest;

  /// No description provided for @alertsStudentLeft.
  ///
  /// In en, this message translates to:
  /// **'A student leaves or declines the session'**
  String get alertsStudentLeft;

  /// No description provided for @alertsAgentLost.
  ///
  /// In en, this message translates to:
  /// **'A student\'s agent stops reporting'**
  String get alertsAgentLost;

  /// No description provided for @alertsTamper.
  ///
  /// In en, this message translates to:
  /// **'Tampering is detected'**
  String get alertsTamper;

  /// No description provided for @alertsKeptInBrowser.
  ///
  /// In en, this message translates to:
  /// **'These settings are kept in this browser.'**
  String get alertsKeptInBrowser;

  /// Button in the Notifications dialog that plays the alert sound once and, while pop-ups are on, shows a sample pop-up (#455).
  ///
  /// In en, this message translates to:
  /// **'Test'**
  String get alertsTest;

  /// Calm line on the live session page while the browser doesn't let the page play sound yet: after a reload, until the teacher clicks the page (#454).
  ///
  /// In en, this message translates to:
  /// **'Click anywhere to turn on sound.'**
  String get alertsSoundBlocked;

  /// Switch in the Notifications dialog for system pop-ups (browser notifications) on live-session alerts (#455). Turning it on is when the browser asks for permission.
  ///
  /// In en, this message translates to:
  /// **'Show pop-ups'**
  String get alertsPopups;

  /// Under the pop-ups switch while the browser hasn't asked the teacher for notification permission yet.
  ///
  /// In en, this message translates to:
  /// **'Your browser asks for permission when you turn them on.'**
  String get alertsPopupsNotAsked;

  /// Under the pop-ups switch while the browser's notification permission is granted.
  ///
  /// In en, this message translates to:
  /// **'Allowed in this browser.'**
  String get alertsPopupsAllowed;

  /// Under the pop-ups switch while the browser's notification permission is denied: only the teacher can allow it again, in the browser's site settings.
  ///
  /// In en, this message translates to:
  /// **'Blocked in this browser.'**
  String get alertsPopupsBlocked;

  /// No description provided for @alertsPopupsUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This browser can\'t show pop-ups.'**
  String get alertsPopupsUnsupported;

  /// Above the steps to allow notifications again once they are blocked.
  ///
  /// In en, this message translates to:
  /// **'To allow pop-ups in Edge or Chrome:'**
  String get alertsPopupsHowToAllow;

  /// No description provided for @alertsPopupsStepIcon.
  ///
  /// In en, this message translates to:
  /// **'1. Click the icon left of the address bar.'**
  String get alertsPopupsStepIcon;

  /// 'Notifications' and 'Allow' are the browser's own labels in its site settings.
  ///
  /// In en, this message translates to:
  /// **'2. Set Notifications to Allow.'**
  String get alertsPopupsStepAllow;

  /// No description provided for @alertsPopupsStepReload.
  ///
  /// In en, this message translates to:
  /// **'3. Reload the page.'**
  String get alertsPopupsStepReload;

  /// Hint under the pop-ups switch: Windows can turn a browser's notifications off on its own. 'Settings → System → Notifications' is the path in the Windows Settings app.
  ///
  /// In en, this message translates to:
  /// **'Still no pop-ups? Check that notifications for your browser are on in Windows: Settings → System → Notifications.'**
  String get alertsPopupsWindows;

  /// No description provided for @alertsPopupNames.
  ///
  /// In en, this message translates to:
  /// **'Show student names and sites in pop-ups'**
  String get alertsPopupNames;

  /// No description provided for @alertsPopupNamesHint.
  ///
  /// In en, this message translates to:
  /// **'Off, a pop-up only says what happened, in case your screen is projected.'**
  String get alertsPopupNamesHint;

  /// Title of the pop-up for access requests; count is how many came in since the teacher last looked at the live page.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{New access request} other{New access requests ({count})}}'**
  String alertsPopupAccessRequest(int count);

  /// Title of the pop-up for students leaving or declining the session.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{A student left the session} other{Students left the session ({count})}}'**
  String alertsPopupStudentLeft(int count);

  /// Title of the pop-up for students' agents that stopped reporting.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{A student\'s agent stopped reporting} other{Agents stopped reporting ({count})}}'**
  String alertsPopupAgentLost(int count);

  /// Title of the pop-up for tamper attempts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Tampering detected} other{Tampering detected ({count})}}'**
  String alertsPopupTamper(int count);

  /// Pop-up text with names on: the student and the site of the latest access request.
  ///
  /// In en, this message translates to:
  /// **'{name} asks for access to {host}'**
  String alertsPopupAsks(String name, String host);

  /// No description provided for @alertsPopupLeft.
  ///
  /// In en, this message translates to:
  /// **'{name} left the session'**
  String alertsPopupLeft(String name);

  /// No description provided for @alertsPopupDeclined.
  ///
  /// In en, this message translates to:
  /// **'{name} declined the session'**
  String alertsPopupDeclined(String name);

  /// No description provided for @alertsPopupAgentLostOf.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s agent stopped reporting'**
  String alertsPopupAgentLostOf(String name);

  /// No description provided for @alertsPopupTamperOf.
  ///
  /// In en, this message translates to:
  /// **'Tampering detected on {name}\'s computer'**
  String alertsPopupTamperOf(String name);

  /// No description provided for @alertsPopupTestTitle.
  ///
  /// In en, this message translates to:
  /// **'Test pop-up'**
  String get alertsPopupTestTitle;

  /// Text of the sample pop-up the Test button shows.
  ///
  /// In en, this message translates to:
  /// **'Alerts from a live session show up like this.'**
  String get alertsPopupTestBody;

  /// No description provided for @bundlesLoadListError.
  ///
  /// In en, this message translates to:
  /// **'Could not load bundles. Please try again.'**
  String get bundlesLoadListError;

  /// No description provided for @bundlesLoadOneError.
  ///
  /// In en, this message translates to:
  /// **'Could not load this bundle. Please try again.'**
  String get bundlesLoadOneError;

  /// No description provided for @bundlesNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Name is required.'**
  String get bundlesNameRequired;

  /// No description provided for @bundlesEntryValueRequired.
  ///
  /// In en, this message translates to:
  /// **'Every entry must have a value.'**
  String get bundlesEntryValueRequired;

  /// No description provided for @bundlesEntryAtLeastOne.
  ///
  /// In en, this message translates to:
  /// **'At least one entry is required.'**
  String get bundlesEntryAtLeastOne;

  /// No description provided for @bundlesSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save the bundle. Please try again.'**
  String get bundlesSaveError;

  /// No description provided for @bundlesNameTaken.
  ///
  /// In en, this message translates to:
  /// **'A bundle with that name already exists. Choose another name.'**
  String get bundlesNameTaken;

  /// No description provided for @bundlesArchiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Archive bundle?'**
  String get bundlesArchiveTitle;

  /// No description provided for @bundlesArchiveBody.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" will be hidden from the picker. Past sessions referencing it stay intact. You can restore it later by editing.'**
  String bundlesArchiveBody(String name);

  /// No description provided for @bundlesArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get bundlesArchive;

  /// No description provided for @bundlesArchiveError.
  ///
  /// In en, this message translates to:
  /// **'Could not archive the bundle. Please try again.'**
  String get bundlesArchiveError;

  /// No description provided for @bundlesDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete bundle?'**
  String get bundlesDeleteTitle;

  /// No description provided for @bundlesDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" will be permanently removed. This cannot be undone. Available because no session has ever used this bundle.'**
  String bundlesDeleteBody(String name);

  /// No description provided for @bundlesDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the bundle. Please try again.'**
  String get bundlesDeleteError;

  /// No description provided for @bundlesDeleteUsedError.
  ///
  /// In en, this message translates to:
  /// **'A session has used this bundle, so it can\'t be deleted. Archive it instead.'**
  String get bundlesDeleteUsedError;

  /// Starts a notice for a Save that failed after the admin opened another bundle (#386); a reason sentence follows.
  ///
  /// In en, this message translates to:
  /// **'Could not save \"{name}\".'**
  String bundlesSaveFailedFor(String name);

  /// Starts a notice for an Archive that failed after the admin opened another bundle (#386); a reason sentence follows.
  ///
  /// In en, this message translates to:
  /// **'Could not archive \"{name}\".'**
  String bundlesArchiveFailedFor(String name);

  /// Starts a notice for a Delete that failed after the admin opened another bundle (#386); a reason sentence follows.
  ///
  /// In en, this message translates to:
  /// **'Could not delete \"{name}\".'**
  String bundlesDeleteFailedFor(String name);

  /// No description provided for @bundlesTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Please try again.'**
  String get bundlesTryAgain;

  /// No description provided for @bundlesNameTakenBy.
  ///
  /// In en, this message translates to:
  /// **'Another bundle is already called \"{name}\".'**
  String bundlesNameTakenBy(String name);

  /// No description provided for @bundlesUsedArchiveInstead.
  ///
  /// In en, this message translates to:
  /// **'A session has used it. Archive it instead.'**
  String get bundlesUsedArchiveInstead;

  /// Puts a draft whose Save failed after the admin moved on back in the editor (#386).
  ///
  /// In en, this message translates to:
  /// **'Reopen'**
  String get bundlesReopen;

  /// No description provided for @bundlesTestNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No entry matches \"{probe}\".'**
  String bundlesTestNoMatch(String probe);

  /// No description provided for @bundlesTestMatch.
  ///
  /// In en, this message translates to:
  /// **'Matches \"{value}\" ({kind} / {matchType}).'**
  String bundlesTestMatch(String value, String kind, String matchType);

  /// No description provided for @bundlesNothingToExport.
  ///
  /// In en, this message translates to:
  /// **'Nothing to export — the catalogue is empty.'**
  String get bundlesNothingToExport;

  /// No description provided for @bundlesExported.
  ///
  /// In en, this message translates to:
  /// **'Exported {count, plural, =1{1 bundle} other{{count} bundles}}.'**
  String bundlesExported(int count);

  /// No description provided for @bundlesExportError.
  ///
  /// In en, this message translates to:
  /// **'Could not export the bundles. Please try again.'**
  String get bundlesExportError;

  /// No description provided for @bundlesImported.
  ///
  /// In en, this message translates to:
  /// **'Imported {count, plural, =1{1 bundle} other{{count} bundles}} ({created} created, {updated} updated).'**
  String bundlesImported(int count, int created, int updated);

  /// No description provided for @bundlesImportedWithFailures.
  ///
  /// In en, this message translates to:
  /// **'Imported with {count, plural, =1{1 failure} other{{count} failures}} ({created} created, {updated} updated)'**
  String bundlesImportedWithFailures(int count, int created, int updated);

  /// No description provided for @bundlesImportError.
  ///
  /// In en, this message translates to:
  /// **'Could not import the bundles. Please try again.'**
  String get bundlesImportError;

  /// No description provided for @bundlesImportOneError.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" could not be saved.'**
  String bundlesImportOneError(String name);

  /// No description provided for @bundlesImportRejected.
  ///
  /// In en, this message translates to:
  /// **'Import rejected'**
  String get bundlesImportRejected;

  /// Opens the list of what an import could not do (the bundles it could not save, or why its file was rejected), from the notice shown when the import finished after the admin left the Bundles page (#392).
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get bundlesImportDetails;

  /// No description provided for @bundlesAdminRequired.
  ///
  /// In en, this message translates to:
  /// **'Admin access required.'**
  String get bundlesAdminRequired;

  /// No description provided for @bundlesCatalogue.
  ///
  /// In en, this message translates to:
  /// **'Catalogue'**
  String get bundlesCatalogue;

  /// No description provided for @bundlesShowArchived.
  ///
  /// In en, this message translates to:
  /// **'Show archived bundles'**
  String get bundlesShowArchived;

  /// No description provided for @bundlesNewBundle.
  ///
  /// In en, this message translates to:
  /// **'New bundle'**
  String get bundlesNewBundle;

  /// No description provided for @bundlesExportAll.
  ///
  /// In en, this message translates to:
  /// **'Export all'**
  String get bundlesExportAll;

  /// No description provided for @bundlesNoBundles.
  ///
  /// In en, this message translates to:
  /// **'No bundles.'**
  String get bundlesNoBundles;

  /// No description provided for @bundlesSelectOrNew.
  ///
  /// In en, this message translates to:
  /// **'Select a bundle, or start a new one.'**
  String get bundlesSelectOrNew;

  /// No description provided for @bundlesNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get bundlesNameLabel;

  /// No description provided for @bundlesDomains.
  ///
  /// In en, this message translates to:
  /// **'Domains'**
  String get bundlesDomains;

  /// No description provided for @bundlesApps.
  ///
  /// In en, this message translates to:
  /// **'Apps'**
  String get bundlesApps;

  /// No description provided for @bundlesExportTooltip.
  ///
  /// In en, this message translates to:
  /// **'Download this bundle as a JSON file.'**
  String get bundlesExportTooltip;

  /// No description provided for @bundlesExport.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get bundlesExport;

  /// No description provided for @bundlesEditsFooter.
  ///
  /// In en, this message translates to:
  /// **'Edits take effect at the next session start.'**
  String get bundlesEditsFooter;

  /// No description provided for @bundlesDeleteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete — this bundle has never been used in a session.'**
  String get bundlesDeleteTooltip;

  /// No description provided for @bundlesArchiveTooltip.
  ///
  /// In en, this message translates to:
  /// **'Hide from the picker. Hard delete is not possible because this bundle has been used in past sessions.'**
  String get bundlesArchiveTooltip;

  /// No description provided for @bundlesTest.
  ///
  /// In en, this message translates to:
  /// **'Test'**
  String get bundlesTest;

  /// No description provided for @bundlesTestHint.
  ///
  /// In en, this message translates to:
  /// **'Paste a URL or process name to see whether the current draft matches.'**
  String get bundlesTestHint;

  /// No description provided for @bundlesTestFieldHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. https://www.geogebra.org/calc'**
  String get bundlesTestFieldHint;

  /// No description provided for @bundlesCheck.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get bundlesCheck;

  /// No description provided for @bundlesValSignedPublisherDomain.
  ///
  /// In en, this message translates to:
  /// **'SignedPublisher is not valid for a domain.'**
  String get bundlesValSignedPublisherDomain;

  /// No description provided for @bundlesValInvalidDomain.
  ///
  /// In en, this message translates to:
  /// **'\"{value}\" is not a valid domain.'**
  String bundlesValInvalidDomain(String value);

  /// No description provided for @bundlesValMatchTypeApp.
  ///
  /// In en, this message translates to:
  /// **'{matchType} is not valid for an app.'**
  String bundlesValMatchTypeApp(String matchType);

  /// No description provided for @bundlesValProcessPath.
  ///
  /// In en, this message translates to:
  /// **'Process name \"{value}\" must not include a path.'**
  String bundlesValProcessPath(String value);

  /// No description provided for @bundlesValProcessExe.
  ///
  /// In en, this message translates to:
  /// **'Process name \"{value}\" must not include the .exe suffix.'**
  String bundlesValProcessExe(String value);

  /// No description provided for @bundlesKindDomain.
  ///
  /// In en, this message translates to:
  /// **'Domain'**
  String get bundlesKindDomain;

  /// No description provided for @bundlesKindApp.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get bundlesKindApp;

  /// No description provided for @bundlesMatchExact.
  ///
  /// In en, this message translates to:
  /// **'Exact'**
  String get bundlesMatchExact;

  /// No description provided for @bundlesMatchWildcard.
  ///
  /// In en, this message translates to:
  /// **'Wildcard'**
  String get bundlesMatchWildcard;

  /// No description provided for @bundlesMatchSuffix.
  ///
  /// In en, this message translates to:
  /// **'Suffix'**
  String get bundlesMatchSuffix;

  /// No description provided for @bundlesMatchSignedPublisher.
  ///
  /// In en, this message translates to:
  /// **'SignedPublisher'**
  String get bundlesMatchSignedPublisher;

  /// No description provided for @bundlesNoDomainEntries.
  ///
  /// In en, this message translates to:
  /// **'No domains entries.'**
  String get bundlesNoDomainEntries;

  /// No description provided for @bundlesNoAppEntries.
  ///
  /// In en, this message translates to:
  /// **'No apps entries.'**
  String get bundlesNoAppEntries;

  /// No description provided for @bundlesDomainHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. *.geogebra.org'**
  String get bundlesDomainHint;

  /// No description provided for @bundlesAppHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. msedge'**
  String get bundlesAppHint;

  /// No description provided for @bundlesRemoveEntry.
  ///
  /// In en, this message translates to:
  /// **'Remove entry'**
  String get bundlesRemoveEntry;

  /// No description provided for @addStudentSearchUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Directory search unavailable.'**
  String get addStudentSearchUnavailable;

  /// No description provided for @addStudentLabel.
  ///
  /// In en, this message translates to:
  /// **'Add student'**
  String get addStudentLabel;

  /// No description provided for @addStudentSearchDisabled.
  ///
  /// In en, this message translates to:
  /// **'Search disabled'**
  String get addStudentSearchDisabled;

  /// No description provided for @addStudentSearchByName.
  ///
  /// In en, this message translates to:
  /// **'Search by name'**
  String get addStudentSearchByName;

  /// No description provided for @addStudentNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No matches.'**
  String get addStudentNoMatches;

  /// No description provided for @adminsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load admins. Please try again.'**
  String get adminsLoadError;

  /// No description provided for @adminsSearchError.
  ///
  /// In en, this message translates to:
  /// **'Search failed. Please try again.'**
  String get adminsSearchError;

  /// No description provided for @adminsPromoteError.
  ///
  /// In en, this message translates to:
  /// **'Could not promote {name}. Please try again.'**
  String adminsPromoteError(String name);

  /// No description provided for @adminsRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove admin?'**
  String get adminsRemoveTitle;

  /// No description provided for @adminsRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" will lose admin access and return to a regular teacher/student role. They keep their account; you can promote them again later.'**
  String adminsRemoveBody(String name);

  /// No description provided for @adminsLastAdminError.
  ///
  /// In en, this message translates to:
  /// **'Can’t remove the last admin. Promote another user first.'**
  String get adminsLastAdminError;

  /// No description provided for @adminsRemoveError.
  ///
  /// In en, this message translates to:
  /// **'Could not remove {name}. Please try again.'**
  String adminsRemoveError(String name);

  /// No description provided for @adminsCurrentAdmins.
  ///
  /// In en, this message translates to:
  /// **'Current admins'**
  String get adminsCurrentAdmins;

  /// No description provided for @adminsAddAdmin.
  ///
  /// In en, this message translates to:
  /// **'Add admin'**
  String get adminsAddAdmin;

  /// No description provided for @adminsAddHint.
  ///
  /// In en, this message translates to:
  /// **'Search a user who has signed in to the dashboard, then promote them.'**
  String get adminsAddHint;

  /// No description provided for @adminsSearchByName.
  ///
  /// In en, this message translates to:
  /// **'Search by name'**
  String get adminsSearchByName;

  /// No description provided for @adminsSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching…'**
  String get adminsSearching;

  /// No description provided for @adminsNoCandidates.
  ///
  /// In en, this message translates to:
  /// **'No signed-in user matches. They must sign in to the dashboard at least once before they can be promoted.'**
  String get adminsNoCandidates;

  /// No description provided for @adminsNoAdmins.
  ///
  /// In en, this message translates to:
  /// **'No admins.'**
  String get adminsNoAdmins;

  /// No description provided for @schoolsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load schools. Please try again.'**
  String get schoolsLoadError;

  /// No description provided for @schoolsUpdateError.
  ///
  /// In en, this message translates to:
  /// **'Could not update {name}. Please try again.'**
  String schoolsUpdateError(String name);

  /// No description provided for @schoolsHeader.
  ///
  /// In en, this message translates to:
  /// **'Schools'**
  String get schoolsHeader;

  /// No description provided for @schoolsIntro.
  ///
  /// In en, this message translates to:
  /// **'Active schools appear in the Classes school selector for teachers. Deactivate the ones your teachers don’t need.'**
  String get schoolsIntro;

  /// No description provided for @schoolsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No schools found. Schools come from your directory; once teachers belong to one, it will appear here.'**
  String get schoolsEmpty;

  /// No description provided for @schoolsLessonPeriodCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No lesson periods} =1{1 lesson period} other{{count} lesson periods}}'**
  String schoolsLessonPeriodCount(int count);

  /// No description provided for @schoolsEditLessonPeriods.
  ///
  /// In en, this message translates to:
  /// **'Lesson periods'**
  String get schoolsEditLessonPeriods;

  /// No description provided for @schoolsLessonPeriodsTitle.
  ///
  /// In en, this message translates to:
  /// **'Lesson periods · {name}'**
  String schoolsLessonPeriodsTitle(String name);

  /// No description provided for @schoolsLessonPeriodsIntro.
  ///
  /// In en, this message translates to:
  /// **'One timetable for every school day, in school time. Teachers of this school can then end a session at the end of the current or the next period.'**
  String get schoolsLessonPeriodsIntro;

  /// No description provided for @schoolsLessonPeriodNumber.
  ///
  /// In en, this message translates to:
  /// **'Period {number}'**
  String schoolsLessonPeriodNumber(int number);

  /// No description provided for @schoolsLessonPeriodStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get schoolsLessonPeriodStart;

  /// No description provided for @schoolsLessonPeriodEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get schoolsLessonPeriodEnd;

  /// No description provided for @schoolsAddLessonPeriod.
  ///
  /// In en, this message translates to:
  /// **'Add period'**
  String get schoolsAddLessonPeriod;

  /// No description provided for @schoolsRemoveLessonPeriod.
  ///
  /// In en, this message translates to:
  /// **'Remove period'**
  String get schoolsRemoveLessonPeriod;

  /// No description provided for @schoolsLessonPeriodsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No lesson periods yet. Teachers of this school pick an end time for each session.'**
  String get schoolsLessonPeriodsEmpty;

  /// No description provided for @schoolsLessonPeriodInvalidTime.
  ///
  /// In en, this message translates to:
  /// **'Use a time like 08:25.'**
  String get schoolsLessonPeriodInvalidTime;

  /// No description provided for @schoolsLessonPeriodEndBeforeStart.
  ///
  /// In en, this message translates to:
  /// **'A period has to end after it starts.'**
  String get schoolsLessonPeriodEndBeforeStart;

  /// No description provided for @schoolsLessonPeriodsOverlap.
  ///
  /// In en, this message translates to:
  /// **'This period overlaps another one.'**
  String get schoolsLessonPeriodsOverlap;

  /// No description provided for @schoolsLessonPeriodsSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save the lesson periods of {name}. Please try again.'**
  String schoolsLessonPeriodsSaveError(String name);

  /// No description provided for @historyLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load past sessions. Please try again.'**
  String get historyLoadError;

  /// No description provided for @historyEmpty.
  ///
  /// In en, this message translates to:
  /// **'No past sessions yet. Sessions appear here after you end them.'**
  String get historyEmpty;

  /// No description provided for @historyPastSessions.
  ///
  /// In en, this message translates to:
  /// **'Past sessions'**
  String get historyPastSessions;

  /// No description provided for @historySessionFallback.
  ///
  /// In en, this message translates to:
  /// **'Session'**
  String get historySessionFallback;

  /// No description provided for @pastLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load this past session. Please try again.'**
  String get pastLoadError;

  /// No description provided for @pastNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Session not available.'**
  String get pastNotAvailable;

  /// No description provided for @pastSessionFallback.
  ///
  /// In en, this message translates to:
  /// **'Session'**
  String get pastSessionFallback;

  /// No description provided for @pastBundlesUsed.
  ///
  /// In en, this message translates to:
  /// **'Bundles used'**
  String get pastBundlesUsed;

  /// No description provided for @pastParticipants.
  ///
  /// In en, this message translates to:
  /// **'Participants'**
  String get pastParticipants;

  /// No description provided for @pastActivitySummary.
  ///
  /// In en, this message translates to:
  /// **'Activity summary'**
  String get pastActivitySummary;

  /// No description provided for @pastApprovedExceptions.
  ///
  /// In en, this message translates to:
  /// **'Approved exceptions'**
  String get pastApprovedExceptions;

  /// Past session page: the access requests the teacher neither approved nor denied (#523).
  ///
  /// In en, this message translates to:
  /// **'Unanswered requests'**
  String get pastUnansweredRequests;

  /// No description provided for @pastEventLog.
  ///
  /// In en, this message translates to:
  /// **'Event log'**
  String get pastEventLog;

  /// No description provided for @pastStatusDeclinedAt.
  ///
  /// In en, this message translates to:
  /// **'declined at {time}'**
  String pastStatusDeclinedAt(String time);

  /// No description provided for @pastStatusNeverJoined.
  ///
  /// In en, this message translates to:
  /// **'never joined'**
  String get pastStatusNeverJoined;

  /// No description provided for @pastStatusJoinedAt.
  ///
  /// In en, this message translates to:
  /// **'joined {time}'**
  String pastStatusJoinedAt(String time);

  /// No description provided for @pastStatusJoinedLeft.
  ///
  /// In en, this message translates to:
  /// **'joined {joined}  ·  left {left}'**
  String pastStatusJoinedLeft(String joined, String left);

  /// No description provided for @pastNoEventDetail.
  ///
  /// In en, this message translates to:
  /// **'No event detail retained for this session.'**
  String get pastNoEventDetail;

  /// Past session's activity summary (#498): one phrase per kind of thing a student did, after their name, joined with commas. Counts tamper reports.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{tampering detected once} other{tampering detected {count} times}}'**
  String pastSummaryTamper(int count);

  /// No description provided for @pastSummaryAgentStopped.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{agent stopped reporting once} other{agent stopped reporting {count} times}}'**
  String pastSummaryAgentStopped(int count);

  /// No description provided for @pastSummaryAgentMissing.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{agent didn\'t report in} other{agent didn\'t report in {count} times}}'**
  String pastSummaryAgentMissing(int count);

  /// The student's laptop hadn't joined the session 30 seconds after it started (#493).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{didn\'t join at the start} other{didn\'t join at the start {count} times}}'**
  String pastSummaryNotConnected(int count);

  /// Counts leaving the session and closing the Anchor app, which the live feed also reads as leaving.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{left the session} other{left the session {count} times}}'**
  String pastSummaryLeft(int count);

  /// No description provided for @pastSummaryDeclined.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{declined the session} other{declined the session {count} times}}'**
  String pastSummaryDeclined(int count);

  /// No description provided for @pastSummaryAccessRequests.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 access request} other{{count} access requests}}'**
  String pastSummaryAccessRequests(int count);

  /// No description provided for @pastSummaryApproved.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 website approved} other{{count} websites approved}}'**
  String pastSummaryApproved(int count);

  /// Past session's activity summary (#523): how many of the student's access requests the teacher denied.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 request denied} other{{count} requests denied}}'**
  String pastSummaryDenied(int count);

  /// Test phase only (#515). Past session's activity summary (#526): how many off-list websites the agent saw open in Edge that the extension did not block.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 website not blocked} other{{count} websites not blocked}}'**
  String pastSummaryUnfilteredSites(int count);

  /// No description provided for @pastSummaryBlockedSites.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 blocked website} other{{count} blocked websites}}'**
  String pastSummaryBlockedSites(int count);

  /// No description provided for @pastSummaryAppSwitches.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 app switch} other{{count} app switches}}'**
  String pastSummaryAppSwitches(int count);

  /// No description provided for @pastSummaryAgentBack.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{connected again once} other{connected again {count} times}}'**
  String pastSummaryAgentBack(int count);

  /// Counts what the dashboard has no phrase for: never the raw event kind.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 other event} other{{count} other events}}'**
  String pastSummaryOther(int count);

  /// No description provided for @adminNavLogs.
  ///
  /// In en, this message translates to:
  /// **'Logs'**
  String get adminNavLogs;

  /// No description provided for @logsHeader.
  ///
  /// In en, this message translates to:
  /// **'Agent logs'**
  String get logsHeader;

  /// Admin → Logs (#566): what the page holds and the two uses the privacy policy (#565) allows.
  ///
  /// In en, this message translates to:
  /// **'The logs students\' agents uploaded around each session, kept for 14 days. Download them only for a technical diagnosis or, at the request of the school\'s leadership, for a concrete suspicion of fraud during a test or exam. Every download is recorded.'**
  String get logsIntro;

  /// No description provided for @logsTabUploads.
  ///
  /// In en, this message translates to:
  /// **'Uploads'**
  String get logsTabUploads;

  /// No description provided for @logsTabHistory.
  ///
  /// In en, this message translates to:
  /// **'Access history'**
  String get logsTabHistory;

  /// No description provided for @logsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the logs. Please try again.'**
  String get logsLoadError;

  /// No description provided for @logsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No logs are stored.'**
  String get logsEmpty;

  /// No description provided for @logsNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No logs match these filters.'**
  String get logsNoMatch;

  /// No description provided for @logsFilterSession.
  ///
  /// In en, this message translates to:
  /// **'Session'**
  String get logsFilterSession;

  /// No description provided for @logsFilterAllSessions.
  ///
  /// In en, this message translates to:
  /// **'All sessions'**
  String get logsFilterAllSessions;

  /// No description provided for @logsFilterDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get logsFilterDate;

  /// No description provided for @logsFilterAllDates.
  ///
  /// In en, this message translates to:
  /// **'All dates'**
  String get logsFilterAllDates;

  /// No description provided for @logsFilterStudent.
  ///
  /// In en, this message translates to:
  /// **'Student'**
  String get logsFilterStudent;

  /// No description provided for @logsWindow.
  ///
  /// In en, this message translates to:
  /// **'log {from}–{to}'**
  String logsWindow(String from, String to);

  /// No description provided for @logsComplete.
  ///
  /// In en, this message translates to:
  /// **'complete'**
  String get logsComplete;

  /// An upload of a session's window that is still running or was cut short: not the whole window.
  ///
  /// In en, this message translates to:
  /// **'partial'**
  String get logsPartial;

  /// No description provided for @logsSizeKb.
  ///
  /// In en, this message translates to:
  /// **'{size} KB'**
  String logsSizeKb(String size);

  /// No description provided for @logsSelected.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No students selected} =1{1 student selected} other{{count} students selected}}'**
  String logsSelected(int count);

  /// No description provided for @logsOneSessionHint.
  ///
  /// In en, this message translates to:
  /// **'Select students of one session to download their logs together.'**
  String get logsOneSessionHint;

  /// No description provided for @logsDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get logsDownload;

  /// No description provided for @logsDownloadTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Download 1 log} other{Download {count} logs}}'**
  String logsDownloadTitle(int count);

  /// No description provided for @logsDownloadIntro.
  ///
  /// In en, this message translates to:
  /// **'Your name, the time, the students, the purpose and the reason are recorded with the download, so the school\'s leadership or DPO can review it.'**
  String get logsDownloadIntro;

  /// No description provided for @logsPurposeLabel.
  ///
  /// In en, this message translates to:
  /// **'Purpose'**
  String get logsPurposeLabel;

  /// No description provided for @logsPurposeTechnical.
  ///
  /// In en, this message translates to:
  /// **'Technical diagnosis'**
  String get logsPurposeTechnical;

  /// No description provided for @logsPurposeFraud.
  ///
  /// In en, this message translates to:
  /// **'Suspicion of fraud'**
  String get logsPurposeFraud;

  /// No description provided for @logsPurposeFraudDetail.
  ///
  /// In en, this message translates to:
  /// **'A concrete suspicion of fraud during a test or exam, at the request of the school\'s leadership.'**
  String get logsPurposeFraudDetail;

  /// No description provided for @logsReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get logsReasonLabel;

  /// No description provided for @logsReasonHint.
  ///
  /// In en, this message translates to:
  /// **'What happened, in which session, what you are looking for. Keep it factual.'**
  String get logsReasonHint;

  /// No description provided for @logsReasonTooShort.
  ///
  /// In en, this message translates to:
  /// **'At least {min} characters.'**
  String logsReasonTooShort(int min);

  /// No description provided for @logsRequestedByLabel.
  ///
  /// In en, this message translates to:
  /// **'Requested by (school leadership)'**
  String get logsRequestedByLabel;

  /// No description provided for @logsRequestedByHint.
  ///
  /// In en, this message translates to:
  /// **'Name and role, e.g. the principal'**
  String get logsRequestedByHint;

  /// No description provided for @logsRetentionReminder.
  ///
  /// In en, this message translates to:
  /// **'Downloaded copies fall outside the backend\'s 14-day retention. Delete them once the analysis is done.'**
  String get logsRetentionReminder;

  /// No description provided for @logsDownloadError.
  ///
  /// In en, this message translates to:
  /// **'Could not download the logs. Please try again.'**
  String get logsDownloadError;

  /// No description provided for @logsDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Downloaded {fileName}.'**
  String logsDownloaded(String fileName);

  /// No description provided for @logsHistoryIntro.
  ///
  /// In en, this message translates to:
  /// **'Every download of a student\'s log: by whom, when, why and at whose request. Kept for a year.'**
  String get logsHistoryIntro;

  /// No description provided for @logsHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No logs have been downloaded yet.'**
  String get logsHistoryEmpty;

  /// No description provided for @logsHistoryLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the access history. Please try again.'**
  String get logsHistoryLoadError;

  /// No description provided for @logsExportCsv.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get logsExportCsv;

  /// No description provided for @logsHistoryRequestedBy.
  ///
  /// In en, this message translates to:
  /// **'requested by {name}'**
  String logsHistoryRequestedBy(String name);

  /// No description provided for @logsCsvAccessedAt.
  ///
  /// In en, this message translates to:
  /// **'Downloaded at (UTC)'**
  String get logsCsvAccessedAt;

  /// No description provided for @logsCsvAdmin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get logsCsvAdmin;

  /// No description provided for @logsCsvAdminId.
  ///
  /// In en, this message translates to:
  /// **'Admin ID'**
  String get logsCsvAdminId;

  /// No description provided for @logsCsvSessionId.
  ///
  /// In en, this message translates to:
  /// **'Session ID'**
  String get logsCsvSessionId;

  /// No description provided for @logsCsvSessionStartedAt.
  ///
  /// In en, this message translates to:
  /// **'Session started (UTC)'**
  String get logsCsvSessionStartedAt;

  /// No description provided for @logsCsvClass.
  ///
  /// In en, this message translates to:
  /// **'Class'**
  String get logsCsvClass;

  /// No description provided for @logsCsvStudent.
  ///
  /// In en, this message translates to:
  /// **'Student'**
  String get logsCsvStudent;

  /// No description provided for @logsCsvStudentId.
  ///
  /// In en, this message translates to:
  /// **'Student ID'**
  String get logsCsvStudentId;

  /// No description provided for @logsCsvPurpose.
  ///
  /// In en, this message translates to:
  /// **'Purpose'**
  String get logsCsvPurpose;

  /// No description provided for @logsCsvReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get logsCsvReason;

  /// No description provided for @logsCsvRequestedBy.
  ///
  /// In en, this message translates to:
  /// **'Requested by'**
  String get logsCsvRequestedBy;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'nl'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'nl':
      return AppLocalizationsNl();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
