// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionDelete => 'Delete';

  @override
  String get actionRemove => 'Remove';

  @override
  String get actionAdd => 'Add';

  @override
  String get actionSave => 'Save';

  @override
  String get actionCreate => 'Create';

  @override
  String get actionImport => 'Import';

  @override
  String get actionClose => 'Close';

  @override
  String get actionRetry => 'Retry';

  @override
  String get actionLoadMore => 'Load more';

  @override
  String get actionApprove => 'Approve';

  @override
  String get actionDeny => 'Deny';

  @override
  String get badgeLive => 'Live';

  @override
  String get badgeEnded => 'Ended';

  @override
  String get badgeArchived => 'Archived';

  @override
  String get statusActive => 'Active';

  @override
  String get statusInactive => 'Inactive';

  @override
  String get commonLoading => 'Loading…';

  @override
  String get commonNone => '(none)';

  @override
  String get loginEyebrow => 'Anchor for teachers';

  @override
  String get loginHeadline => 'Ready when your class is.';

  @override
  String get loginSubtitle =>
      'Sign in with your school account to start a focus session for a class.';

  @override
  String get loginSignInButton => 'Sign in with Microsoft';

  @override
  String get loginTimeoutError =>
      'Signing in is taking longer than expected. Please try again.';

  @override
  String get loginError => 'Could not sign you in. Please try again.';

  @override
  String get shellNavHome => 'Home';

  @override
  String get shellNavClasses => 'Classes';

  @override
  String get shellNavHistory => 'History';

  @override
  String get shellNavAdmin => 'Admin';

  @override
  String get shellSignOut => 'SIGN OUT';

  @override
  String get sourceCodeLink => 'Source code · AGPL-3.0';

  @override
  String get shellSectionPastSessions => 'Past sessions';

  @override
  String get shellSectionLiveSession => 'Live session';

  @override
  String get shellSectionPastSession => 'Past session';

  @override
  String get adminNavBundles => 'Bundles';

  @override
  String get adminNavAdmins => 'Admins';

  @override
  String get adminNavSchools => 'Schools';

  @override
  String get apiError403 =>
      'Your account isn\'t set up as a teacher yet. Ask an administrator to grant access.';

  @override
  String get apiError403Admin =>
      'Your account doesn\'t have admin access. Ask an administrator to grant it.';

  @override
  String get homeLoadError =>
      'Could not load start-session data. Please try again.';

  @override
  String get homeStartError => 'Failed to start session. Please try again.';

  @override
  String get homeEndError => 'Failed to end session. Please try again.';

  @override
  String get homeActiveSessionFallback => 'Active session';

  @override
  String homeStillRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Still running — $count sessions',
      one: 'Still running',
    );
    return '$_temp0';
  }

  @override
  String get homeHeadline => 'Start a focus session.';

  @override
  String get homeSubtitle =>
      'Pick a class and start. Students join with the code shown on the session screen.';

  @override
  String get homeNoClasses => 'No classes assigned to you yet.';

  @override
  String homeYourDepartment(String department) {
    return 'YOUR DEPARTMENT · $department';
  }

  @override
  String get homeClassLabel => 'Class';

  @override
  String get homeSelectClass => 'Select a class';

  @override
  String homeStartSessionFor(String name) {
    return 'Start session for $name';
  }

  @override
  String homeStartedAt(String time) {
    return 'STARTED $time';
  }

  @override
  String get homeResume => 'Resume';

  @override
  String get homeEnd => 'End';

  @override
  String get homeEndLabel => 'Session ends';

  @override
  String homeEndThisPeriod(String time) {
    return 'At the end of this period ($time)';
  }

  @override
  String homeEndNextPeriod(String time) {
    return 'At the end of the next period ($time)';
  }

  @override
  String get homeEndSpecificTime => 'At a time I pick';

  @override
  String get homeEndTimeLabel => 'End time';

  @override
  String get homeEndTimeInvalid => 'Use a time like 11:30.';

  @override
  String homeEndTimeTooLate(String time) {
    return 'Pick a time no later than $time.';
  }

  @override
  String get homeEndPeriodChanged =>
      'The lesson period has changed in the meantime. Check when the session ends, then start it again.';

  @override
  String get classesLoadError => 'Could not load classes. Please try again.';

  @override
  String get classesLoadSchoolsError =>
      'Couldn\'t load schools. The selector may be incomplete.';

  @override
  String get classesLoadRosterError =>
      'Could not load roster. Please try again.';

  @override
  String get classesDeleteClass => 'Delete class';

  @override
  String classesDeleteClassBody(String name, String year) {
    return 'Delete $name ($year)? This removes the class and its roster.';
  }

  @override
  String get classesDeleteError => 'Could not delete class. Please try again.';

  @override
  String classesDeleteWithSessionsBody(int count, String name, String year) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$name ($year) has $count sessions. Deleting the class deletes them too, and with them the students\' activity data. This can\'t be undone.',
      one:
          '$name ($year) has 1 session. Deleting the class deletes it too, and with it the students\' activity data. This can\'t be undone.',
    );
    return '$_temp0';
  }

  @override
  String get classesDeleteArchiveInstead =>
      'Only want it out of your lists? Archive it instead: its sessions stay, and you can restore it later.';

  @override
  String classesDeleteTypeName(String name) {
    return 'Type $name to confirm';
  }

  @override
  String get classesDeleteWithSessions => 'Delete class and sessions';

  @override
  String get classesDeleteRunningError =>
      'A session of this class is still running. End it, then delete the class.';

  @override
  String get classesDeleteHasSessionsError =>
      'A session was started for this class since the page loaded. Reload the page and try again.';

  @override
  String get classesArchive => 'Archive';

  @override
  String get classesArchiveTitle => 'Archive class?';

  @override
  String classesArchiveBody(String name, String year) {
    return '$name ($year) leaves your class list and the class picker on Home, and no session can start for it. Its roster and past sessions stay. You can restore it under Archived, above the class list.';
  }

  @override
  String get classesArchiveError =>
      'Could not archive the class. Please try again.';

  @override
  String get classesRestore => 'Restore';

  @override
  String get classesRestoreError =>
      'Could not restore the class. Please try again.';

  @override
  String get classesShowArchived => 'Show archived classes';

  @override
  String get classesSaveCodesError =>
      'Could not save school + code. Please try again.';

  @override
  String get classesAddMemberError => 'Failed to add member. Please try again.';

  @override
  String get classesRemoveMemberTitle => 'Remove member';

  @override
  String classesRemoveMemberBody(String name, String className) {
    return 'Remove $name from $className? They will stop receiving session broadcasts on the next session start.';
  }

  @override
  String get classesRemoveMemberError =>
      'Failed to remove member. Please try again.';

  @override
  String get classesCsvNoRows => 'No valid rows in CSV.';

  @override
  String get classesImportError => 'Import failed. Please try again.';

  @override
  String get classesGraphImportError =>
      'Populate from Graph failed. Please try again.';

  @override
  String get classesPickClass => 'Pick a class on the left.';

  @override
  String get classesListHeader => 'Classes';

  @override
  String get classesNewClass => 'New class';

  @override
  String get classesEmpty =>
      'No classes you teach. Create one with \"New class\".';

  @override
  String get classesSetScopeFirst => 'Set school + code first';

  @override
  String get classesImportCsv => 'Import CSV';

  @override
  String get classesPopulateFromGraph => 'Populate from Graph';

  @override
  String get classesSchoolLabel => 'School';

  @override
  String get classesClassCodeLabel => 'Class code';

  @override
  String get classesHint3A => 'e.g. 3A';

  @override
  String get classesNoMembers => 'No members yet.';

  @override
  String get classesDisplayName => 'Display name';

  @override
  String get classesRole => 'Role';

  @override
  String classesImportAdded(int count) {
    return '$count added';
  }

  @override
  String classesImportAlready(int count) {
    return '$count already member';
  }

  @override
  String classesImportUnresolved(int count) {
    return '$count unresolved';
  }

  @override
  String classesImportWrongSchool(int count) {
    return '$count wrong school';
  }

  @override
  String get classesBlank => '(blank)';

  @override
  String get classesCreateError => 'Could not create class. Please try again.';

  @override
  String classesCreateArchivedClash(String name, String year) {
    return '$name ($year) already exists and is archived. Restore it instead: switch on Archived above the class list.';
  }

  @override
  String get classesNameLabel => 'Name';

  @override
  String get classesSchoolYearLabel => 'School year';

  @override
  String get classesSchoolYearHint => 'e.g. 2025-2026';

  @override
  String get classesSchoolOptionalLabel => 'School (optional)';

  @override
  String get classesClassCodeOptionalLabel => 'Class code (optional)';

  @override
  String get classesCsvDialogTitle => 'Import roster from CSV';

  @override
  String get classesCsvDialogBody =>
      'Paste a CSV with a header row. Required column: upn (the user principal name, e.g. student@school.be). Names are looked up in the directory automatically.';

  @override
  String get classesCsvHint => 'upn\nalice@school.be\nbob@school.be\n...';

  @override
  String get classesCsvEmpty => 'CSV is empty.';

  @override
  String get classesCsvHeaderMissing => 'Header must include upn.';

  @override
  String get sessionUpdateBundlesError =>
      'Could not update the allowed bundles. Please try again.';

  @override
  String get sessionApproveError =>
      'Could not approve the request. Please try again.';

  @override
  String get sessionDenyError =>
      'Could not deny the request. Please try again.';

  @override
  String sessionCopiedCode(String code) {
    return 'Copied $code';
  }

  @override
  String get sessionConnectError =>
      'Could not connect to the live feed for this session. Reload the page to try again.';

  @override
  String get sessionEndError => 'Failed to end session. Please try again.';

  @override
  String get sessionLeaveTitle => 'Leave this session?';

  @override
  String get sessionLeaveBody =>
      'This session is still running and students stay enforced. End it for everyone, or leave it running and come back to it later from the home screen?';

  @override
  String get sessionLeaveRunning => 'Leave running';

  @override
  String get sessionEndSession => 'End session';

  @override
  String get sessionTitleFallback => 'Session';

  @override
  String sessionTitleSpec(String datetime) {
    return 'Session $datetime';
  }

  @override
  String sessionEndsAt(String time) {
    return 'ends $time';
  }

  @override
  String get sessionHeadlineFallback => 'Live session';

  @override
  String get sessionConnecting => 'Connecting to the live feed…';

  @override
  String get sessionReconnecting =>
      'Connection lost — reconnecting. Live updates are paused.';

  @override
  String get sessionDisconnected => 'Disconnected — live updates are paused.';

  @override
  String get sessionReconnect => 'Reconnect';

  @override
  String get sessionActivity => 'Activity';

  @override
  String get sessionLeaveTooltip => 'Leave session';

  @override
  String get sessionEndedBanner => 'Session ended — event stream stopped.';

  @override
  String get sessionWaitingEvents => 'Waiting for events…';

  @override
  String get feedShowAll => 'Show all activity';

  @override
  String get feedNothingNeedsAttention =>
      'Nothing that needs your attention yet';

  @override
  String get feedSessionStarted => 'Session started.';

  @override
  String feedSessionStartedCode(String code) {
    return 'Session started, code $code.';
  }

  @override
  String feedSessionStartedAllowed(String code, String apps, String sites) {
    return 'Session started, code $code: $apps and $sites allowed.';
  }

  @override
  String feedApps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps',
      one: '1 app',
      zero: 'no apps',
    );
    return '$_temp0';
  }

  @override
  String feedSites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count websites',
      one: '1 website',
      zero: 'no websites',
    );
    return '$_temp0';
  }

  @override
  String get feedSessionEnded => 'Session ended.';

  @override
  String feedJoined(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name joined.',
      'other': 'A student joined.',
    });
    return '$_temp0';
  }

  @override
  String feedLeft(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name left the session.',
      'other': 'A student left the session.',
    });
    return '$_temp0';
  }

  @override
  String feedDeclined(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name declined the session.',
      'other': 'A student declined the session.',
    });
    return '$_temp0';
  }

  @override
  String feedNotJoined(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name hasn\'t joined yet.',
      'other': 'A student hasn\'t joined yet.',
    });
    return '$_temp0';
  }

  @override
  String feedAgentMissing(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name\'s agent hasn\'t reported in.',
      'other': 'A student\'s agent hasn\'t reported in.',
    });
    return '$_temp0';
  }

  @override
  String feedAgentStopped(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name\'s agent stopped reporting.',
      'other': 'A student\'s agent stopped reporting.',
    });
    return '$_temp0';
  }

  @override
  String feedAgentBack(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name is connected again.',
      'other': 'A student is connected again.',
    });
    return '$_temp0';
  }

  @override
  String feedStateChanged(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name\'s status changed.',
      'other': 'A student\'s status changed.',
    });
    return '$_temp0';
  }

  @override
  String feedAsks(String who, String name, String host) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name asks for access to $host.',
      'other': 'A student asks for access to $host.',
    });
    return '$_temp0';
  }

  @override
  String get feedSomeSite => 'a website';

  @override
  String feedTamperExtensionDisabled(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name\'s Anchor extension was switched off or removed.',
      'other': 'A student\'s Anchor extension was switched off or removed.',
    });
    return '$_temp0';
  }

  @override
  String feedTamperExtensionNotConnected(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named':
          '$name\'s Anchor extension isn\'t connected to Anchor, so Edge is paused.',
      'other':
          'A student\'s Anchor extension isn\'t connected to Anchor, so Edge is paused.',
    });
    return '$_temp0';
  }

  @override
  String feedTamperExtensionSilent(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name\'s Anchor extension is off or not responding.',
      'other': 'A student\'s Anchor extension is off or not responding.',
    });
    return '$_temp0';
  }

  @override
  String feedTamperInPrivate(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name opened an InPrivate window.',
      'other': 'A student opened an InPrivate window.',
    });
    return '$_temp0';
  }

  @override
  String feedTamperSiteAccess(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name limited the Anchor extension\'s access to websites.',
      'other': 'A student limited the Anchor extension\'s access to websites.',
    });
    return '$_temp0';
  }

  @override
  String feedTamperOutsideSchoolProfile(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name kept an Edge window open outside the school profile.',
      'other': 'A student kept an Edge window open outside the school profile.',
    });
    return '$_temp0';
  }

  @override
  String feedTamperSchoolProfileMissing(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name is not signed in to Edge with their school account.',
      'other': 'A student is not signed in to Edge with their school account.',
    });
    return '$_temp0';
  }

  @override
  String feedTamperSchoolProfileWithoutExtension(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name hasn\'t added Anchor to their school profile in Edge.',
      'other':
          'A student hasn\'t added Anchor to their school profile in Edge.',
    });
    return '$_temp0';
  }

  @override
  String feedUnfilteredSite(String who, String name, String host) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named':
          '$name had $host open in Edge, which isn\'t allowed, and it wasn\'t blocked.',
      'other':
          'A student had $host open in Edge, which isn\'t allowed, and it wasn\'t blocked.',
    });
    return '$_temp0';
  }

  @override
  String feedTamperOther(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': 'Tampering detected on $name\'s computer.',
      'other': 'Tampering detected on a student\'s computer.',
    });
    return '$_temp0';
  }

  @override
  String get feedOther => 'Something happened in the session.';

  @override
  String get feedSomeApp => 'an app';

  @override
  String feedSwitchedApp(String who, String name, String app) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name switched to $app.',
      'other': 'A student switched to $app.',
    });
    return '$_temp0';
  }

  @override
  String feedAppBlocked(String who, String name, String app) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name tried to open $app, which isn\'t allowed.',
      'other': 'A student tried to open $app, which isn\'t allowed.',
    });
    return '$_temp0';
  }

  @override
  String feedSiteBlocked(String who, String name, String host) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name tried to open $host, which isn\'t allowed.',
      'other': 'A student tried to open $host, which isn\'t allowed.',
    });
    return '$_temp0';
  }

  @override
  String feedApprovedFor(String who, String name, String host) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': 'Access to $host was approved for $name.',
      'other': 'Access to $host was approved for a student.',
    });
    return '$_temp0';
  }

  @override
  String feedApprovedForClass(String host) {
    return 'Access to $host was approved for the whole class.';
  }

  @override
  String feedDeniedFor(String who, String name, String host) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': 'Access to $host was denied for $name.',
      'other': 'Access to $host was denied for a student.',
    });
    return '$_temp0';
  }

  @override
  String get sessionStateStale => 'Agent stopped reporting';

  @override
  String get sessionStateAgentMissing => 'Agent not connected';

  @override
  String get sessionStateAgentMissingTooltip =>
      'Only the browser extension joined. Apps aren\'t being blocked on this laptop.';

  @override
  String get sessionStateNotConnected => 'Not connected';

  @override
  String get sessionStateNotConnectedTooltip =>
      'This laptop hasn\'t joined the session. Nothing is being blocked for this student, or they\'re absent.';

  @override
  String get sessionStateLeft => 'Left';

  @override
  String get sessionStateDeclined => 'Declined';

  @override
  String get sessionStateNotJoined => 'Not joined';

  @override
  String get sessionStateInSession => 'In session';

  @override
  String get sessionStateUnknown => 'Unknown';

  @override
  String sessionStudentsCount(int joined, int total) {
    return 'Students ($joined/$total in session)';
  }

  @override
  String get sessionTamperTooltip => 'Tampering detected';

  @override
  String get sessionPendingRequests => 'Pending requests';

  @override
  String get sessionMoreApprovalOptions => 'More approval options';

  @override
  String get sessionNotYours =>
      'This session isn\'t available to you. Only the teacher who started it can open it.';

  @override
  String get sessionApproveWholeClass => 'Approve for whole class';

  @override
  String get sessionSummary => 'Session summary';

  @override
  String get sessionAllowedBundles => 'Allowed bundles';

  @override
  String get sessionNoBundles => 'No bundles available yet.';

  @override
  String get sessionJoinCode => 'Join code';

  @override
  String get sessionCopyCode => 'Copy code';

  @override
  String get sessionTakePartHint =>
      'Taking part yourself? Use \'Join by code\' in the agent.';

  @override
  String get alertsTitle => 'Notifications';

  @override
  String get alertsIntro =>
      'During a live session, the dashboard tells you when something needs you, also while it\'s in a background tab: it plays a short sound, the tab\'s title counts what you haven\'t seen yet, and pop-ups, if you turn them on, show it on top of other apps.';

  @override
  String get alertsSound => 'Play a sound';

  @override
  String get alertsCategoriesLabel => 'Alert me when';

  @override
  String get alertsAccessRequest => 'A student asks for access to a site';

  @override
  String get alertsStudentLeft => 'A student leaves or declines the session';

  @override
  String get alertsAgentLost => 'A student\'s agent stops reporting';

  @override
  String get alertsTamper => 'Tampering is detected';

  @override
  String get alertsKeptInBrowser => 'These settings are kept in this browser.';

  @override
  String get alertsTest => 'Test';

  @override
  String get alertsSoundBlocked => 'Click anywhere to turn on sound.';

  @override
  String get alertsPopups => 'Show pop-ups';

  @override
  String get alertsPopupsNotAsked =>
      'Your browser asks for permission when you turn them on.';

  @override
  String get alertsPopupsAllowed => 'Allowed in this browser.';

  @override
  String get alertsPopupsBlocked => 'Blocked in this browser.';

  @override
  String get alertsPopupsUnsupported => 'This browser can\'t show pop-ups.';

  @override
  String get alertsPopupsHowToAllow => 'To allow pop-ups in Edge or Chrome:';

  @override
  String get alertsPopupsStepIcon =>
      '1. Click the icon left of the address bar.';

  @override
  String get alertsPopupsStepAllow => '2. Set Notifications to Allow.';

  @override
  String get alertsPopupsStepReload => '3. Reload the page.';

  @override
  String get alertsPopupsWindows =>
      'Still no pop-ups? Check that notifications for your browser are on in Windows: Settings → System → Notifications.';

  @override
  String get alertsPopupNames => 'Show student names and sites in pop-ups';

  @override
  String get alertsPopupNamesHint =>
      'Off, a pop-up only says what happened, in case your screen is projected.';

  @override
  String alertsPopupAccessRequest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'New access requests ($count)',
      one: 'New access request',
    );
    return '$_temp0';
  }

  @override
  String alertsPopupStudentLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Students left the session ($count)',
      one: 'A student left the session',
    );
    return '$_temp0';
  }

  @override
  String alertsPopupAgentLost(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Agents stopped reporting ($count)',
      one: 'A student\'s agent stopped reporting',
    );
    return '$_temp0';
  }

  @override
  String alertsPopupTamper(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tampering detected ($count)',
      one: 'Tampering detected',
    );
    return '$_temp0';
  }

  @override
  String alertsPopupAsks(String name, String host) {
    return '$name asks for access to $host';
  }

  @override
  String alertsPopupLeft(String name) {
    return '$name left the session';
  }

  @override
  String alertsPopupDeclined(String name) {
    return '$name declined the session';
  }

  @override
  String alertsPopupAgentLostOf(String name) {
    return '$name\'s agent stopped reporting';
  }

  @override
  String alertsPopupTamperOf(String name) {
    return 'Tampering detected on $name\'s computer';
  }

  @override
  String get alertsPopupTestTitle => 'Test pop-up';

  @override
  String get alertsPopupTestBody =>
      'Alerts from a live session show up like this.';

  @override
  String get bundlesLoadListError =>
      'Could not load bundles. Please try again.';

  @override
  String get bundlesLoadOneError =>
      'Could not load this bundle. Please try again.';

  @override
  String get bundlesNameRequired => 'Name is required.';

  @override
  String get bundlesEntryValueRequired => 'Every entry must have a value.';

  @override
  String get bundlesEntryAtLeastOne => 'At least one entry is required.';

  @override
  String get bundlesSaveError => 'Could not save the bundle. Please try again.';

  @override
  String get bundlesNameTaken =>
      'A bundle with that name already exists. Choose another name.';

  @override
  String get bundlesArchiveTitle => 'Archive bundle?';

  @override
  String bundlesArchiveBody(String name) {
    return '\"$name\" will be hidden from the picker. Past sessions referencing it stay intact. You can restore it later by editing.';
  }

  @override
  String get bundlesArchive => 'Archive';

  @override
  String get bundlesArchiveError =>
      'Could not archive the bundle. Please try again.';

  @override
  String get bundlesDeleteTitle => 'Delete bundle?';

  @override
  String bundlesDeleteBody(String name) {
    return '\"$name\" will be permanently removed. This cannot be undone. Available because no session has ever used this bundle.';
  }

  @override
  String get bundlesDeleteError =>
      'Could not delete the bundle. Please try again.';

  @override
  String get bundlesDeleteUsedError =>
      'A session has used this bundle, so it can\'t be deleted. Archive it instead.';

  @override
  String bundlesSaveFailedFor(String name) {
    return 'Could not save \"$name\".';
  }

  @override
  String bundlesArchiveFailedFor(String name) {
    return 'Could not archive \"$name\".';
  }

  @override
  String bundlesDeleteFailedFor(String name) {
    return 'Could not delete \"$name\".';
  }

  @override
  String get bundlesTryAgain => 'Please try again.';

  @override
  String bundlesNameTakenBy(String name) {
    return 'Another bundle is already called \"$name\".';
  }

  @override
  String get bundlesUsedArchiveInstead =>
      'A session has used it. Archive it instead.';

  @override
  String get bundlesReopen => 'Reopen';

  @override
  String bundlesTestNoMatch(String probe) {
    return 'No entry matches \"$probe\".';
  }

  @override
  String bundlesTestMatch(String value, String kind, String matchType) {
    return 'Matches \"$value\" ($kind / $matchType).';
  }

  @override
  String get bundlesNothingToExport =>
      'Nothing to export — the catalogue is empty.';

  @override
  String bundlesExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bundles',
      one: '1 bundle',
    );
    return 'Exported $_temp0.';
  }

  @override
  String get bundlesExportError =>
      'Could not export the bundles. Please try again.';

  @override
  String bundlesImported(int count, int created, int updated) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bundles',
      one: '1 bundle',
    );
    return 'Imported $_temp0 ($created created, $updated updated).';
  }

  @override
  String bundlesImportedWithFailures(int count, int created, int updated) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count failures',
      one: '1 failure',
    );
    return 'Imported with $_temp0 ($created created, $updated updated)';
  }

  @override
  String get bundlesImportError =>
      'Could not import the bundles. Please try again.';

  @override
  String bundlesImportOneError(String name) {
    return '\"$name\" could not be saved.';
  }

  @override
  String get bundlesImportRejected => 'Import rejected';

  @override
  String get bundlesImportDetails => 'Details';

  @override
  String get bundlesAdminRequired => 'Admin access required.';

  @override
  String get bundlesCatalogue => 'Catalogue';

  @override
  String get bundlesShowArchived => 'Show archived bundles';

  @override
  String get bundlesNewBundle => 'New bundle';

  @override
  String get bundlesExportAll => 'Export all';

  @override
  String get bundlesNoBundles => 'No bundles.';

  @override
  String get bundlesSelectOrNew => 'Select a bundle, or start a new one.';

  @override
  String get bundlesNameLabel => 'Name';

  @override
  String get bundlesDomains => 'Domains';

  @override
  String get bundlesApps => 'Apps';

  @override
  String get bundlesExportTooltip => 'Download this bundle as a JSON file.';

  @override
  String get bundlesExport => 'Export';

  @override
  String get bundlesEditsFooter =>
      'Edits take effect at the next session start.';

  @override
  String get bundlesDeleteTooltip =>
      'Permanently delete — this bundle has never been used in a session.';

  @override
  String get bundlesArchiveTooltip =>
      'Hide from the picker. Hard delete is not possible because this bundle has been used in past sessions.';

  @override
  String get bundlesTest => 'Test';

  @override
  String get bundlesTestHint =>
      'Paste a URL or process name to see whether the current draft matches.';

  @override
  String get bundlesTestFieldHint => 'e.g. https://www.geogebra.org/calc';

  @override
  String get bundlesCheck => 'Check';

  @override
  String get bundlesValSignedPublisherDomain =>
      'SignedPublisher is not valid for a domain.';

  @override
  String bundlesValInvalidDomain(String value) {
    return '\"$value\" is not a valid domain.';
  }

  @override
  String bundlesValMatchTypeApp(String matchType) {
    return '$matchType is not valid for an app.';
  }

  @override
  String bundlesValProcessPath(String value) {
    return 'Process name \"$value\" must not include a path.';
  }

  @override
  String bundlesValProcessExe(String value) {
    return 'Process name \"$value\" must not include the .exe suffix.';
  }

  @override
  String get bundlesKindDomain => 'Domain';

  @override
  String get bundlesKindApp => 'App';

  @override
  String get bundlesMatchExact => 'Exact';

  @override
  String get bundlesMatchWildcard => 'Wildcard';

  @override
  String get bundlesMatchSuffix => 'Suffix';

  @override
  String get bundlesMatchSignedPublisher => 'SignedPublisher';

  @override
  String get bundlesNoDomainEntries => 'No domains entries.';

  @override
  String get bundlesNoAppEntries => 'No apps entries.';

  @override
  String get bundlesDomainHint => 'e.g. *.geogebra.org';

  @override
  String get bundlesAppHint => 'e.g. msedge';

  @override
  String get bundlesRemoveEntry => 'Remove entry';

  @override
  String get addStudentSearchUnavailable => 'Directory search unavailable.';

  @override
  String get addStudentLabel => 'Add student';

  @override
  String get addStudentSearchDisabled => 'Search disabled';

  @override
  String get addStudentSearchByName => 'Search by name';

  @override
  String get addStudentNoMatches => 'No matches.';

  @override
  String get adminsLoadError => 'Could not load admins. Please try again.';

  @override
  String get adminsSearchError => 'Search failed. Please try again.';

  @override
  String adminsPromoteError(String name) {
    return 'Could not promote $name. Please try again.';
  }

  @override
  String get adminsRemoveTitle => 'Remove admin?';

  @override
  String adminsRemoveBody(String name) {
    return '\"$name\" will lose admin access and return to a regular teacher/student role. They keep their account; you can promote them again later.';
  }

  @override
  String get adminsLastAdminError =>
      'Can’t remove the last admin. Promote another user first.';

  @override
  String adminsRemoveError(String name) {
    return 'Could not remove $name. Please try again.';
  }

  @override
  String get adminsCurrentAdmins => 'Current admins';

  @override
  String get adminsAddAdmin => 'Add admin';

  @override
  String get adminsAddHint =>
      'Search a user who has signed in to the dashboard, then promote them.';

  @override
  String get adminsSearchByName => 'Search by name';

  @override
  String get adminsSearching => 'Searching…';

  @override
  String get adminsNoCandidates =>
      'No signed-in user matches. They must sign in to the dashboard at least once before they can be promoted.';

  @override
  String get adminsNoAdmins => 'No admins.';

  @override
  String get schoolsLoadError => 'Could not load schools. Please try again.';

  @override
  String schoolsUpdateError(String name) {
    return 'Could not update $name. Please try again.';
  }

  @override
  String get schoolsHeader => 'Schools';

  @override
  String get schoolsIntro =>
      'Active schools appear in the Classes school selector for teachers. Deactivate the ones your teachers don’t need.';

  @override
  String get schoolsEmpty =>
      'No schools found. Schools come from your directory; once teachers belong to one, it will appear here.';

  @override
  String schoolsLessonPeriodCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lesson periods',
      one: '1 lesson period',
      zero: 'No lesson periods',
    );
    return '$_temp0';
  }

  @override
  String get schoolsEditLessonPeriods => 'Lesson periods';

  @override
  String schoolsLessonPeriodsTitle(String name) {
    return 'Lesson periods · $name';
  }

  @override
  String get schoolsLessonPeriodsIntro =>
      'One timetable for every school day, in school time. Teachers of this school can then end a session at the end of the current or the next period.';

  @override
  String schoolsLessonPeriodNumber(int number) {
    return 'Period $number';
  }

  @override
  String get schoolsLessonPeriodStart => 'Start';

  @override
  String get schoolsLessonPeriodEnd => 'End';

  @override
  String get schoolsAddLessonPeriod => 'Add period';

  @override
  String get schoolsRemoveLessonPeriod => 'Remove period';

  @override
  String get schoolsLessonPeriodsEmpty =>
      'No lesson periods yet. Teachers of this school pick an end time for each session.';

  @override
  String get schoolsLessonPeriodInvalidTime => 'Use a time like 08:25.';

  @override
  String get schoolsLessonPeriodEndBeforeStart =>
      'A period has to end after it starts.';

  @override
  String get schoolsLessonPeriodsOverlap => 'This period overlaps another one.';

  @override
  String schoolsLessonPeriodsSaveError(String name) {
    return 'Could not save the lesson periods of $name. Please try again.';
  }

  @override
  String get historyLoadError =>
      'Could not load past sessions. Please try again.';

  @override
  String get historyEmpty =>
      'No past sessions yet. Sessions appear here after you end them.';

  @override
  String get historyPastSessions => 'Past sessions';

  @override
  String get historySessionFallback => 'Session';

  @override
  String get pastLoadError =>
      'Could not load this past session. Please try again.';

  @override
  String get pastNotAvailable => 'Session not available.';

  @override
  String get pastSessionFallback => 'Session';

  @override
  String get pastBundlesUsed => 'Bundles used';

  @override
  String get pastParticipants => 'Participants';

  @override
  String get pastActivitySummary => 'Activity summary';

  @override
  String get pastApprovedExceptions => 'Approved exceptions';

  @override
  String get pastUnansweredRequests => 'Unanswered requests';

  @override
  String get pastEventLog => 'Event log';

  @override
  String pastStatusDeclinedAt(String time) {
    return 'declined at $time';
  }

  @override
  String get pastStatusNeverJoined => 'never joined';

  @override
  String pastStatusJoinedAt(String time) {
    return 'joined $time';
  }

  @override
  String pastStatusJoinedLeft(String joined, String left) {
    return 'joined $joined  ·  left $left';
  }

  @override
  String get pastNoEventDetail => 'No event detail retained for this session.';

  @override
  String pastSummaryTamper(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'tampering detected $count times',
      one: 'tampering detected once',
    );
    return '$_temp0';
  }

  @override
  String pastSummaryAgentStopped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'agent stopped reporting $count times',
      one: 'agent stopped reporting once',
    );
    return '$_temp0';
  }

  @override
  String pastSummaryAgentMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'agent didn\'t report in $count times',
      one: 'agent didn\'t report in',
    );
    return '$_temp0';
  }

  @override
  String pastSummaryNotConnected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'didn\'t join at the start $count times',
      one: 'didn\'t join at the start',
    );
    return '$_temp0';
  }

  @override
  String pastSummaryLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'left the session $count times',
      one: 'left the session',
    );
    return '$_temp0';
  }

  @override
  String pastSummaryDeclined(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'declined the session $count times',
      one: 'declined the session',
    );
    return '$_temp0';
  }

  @override
  String pastSummaryAccessRequests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count access requests',
      one: '1 access request',
    );
    return '$_temp0';
  }

  @override
  String pastSummaryApproved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count websites approved',
      one: '1 website approved',
    );
    return '$_temp0';
  }

  @override
  String pastSummaryDenied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count requests denied',
      one: '1 request denied',
    );
    return '$_temp0';
  }

  @override
  String pastSummaryUnfilteredSites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count websites not blocked',
      one: '1 website not blocked',
    );
    return '$_temp0';
  }

  @override
  String pastSummaryBlockedSites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count blocked websites',
      one: '1 blocked website',
    );
    return '$_temp0';
  }

  @override
  String pastSummaryAppSwitches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count app switches',
      one: '1 app switch',
    );
    return '$_temp0';
  }

  @override
  String pastSummaryAgentBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'connected again $count times',
      one: 'connected again once',
    );
    return '$_temp0';
  }

  @override
  String pastSummaryOther(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count other events',
      one: '1 other event',
    );
    return '$_temp0';
  }

  @override
  String get adminNavLogs => 'Logs';

  @override
  String get logsHeader => 'Agent logs';

  @override
  String get logsIntro =>
      'The logs students\' agents uploaded around each session, kept for 14 days. Download them only for a technical diagnosis or, at the request of the school\'s leadership, for a concrete suspicion of fraud during a test or exam. Every download is recorded.';

  @override
  String get logsTabUploads => 'Uploads';

  @override
  String get logsTabHistory => 'Access history';

  @override
  String get logsLoadError => 'Could not load the logs. Please try again.';

  @override
  String get logsEmpty => 'No logs are stored.';

  @override
  String get logsNoMatch => 'No logs match these filters.';

  @override
  String get logsFilterSession => 'Session';

  @override
  String get logsFilterAllSessions => 'All sessions';

  @override
  String get logsFilterDate => 'Date';

  @override
  String get logsFilterAllDates => 'All dates';

  @override
  String get logsFilterStudent => 'Student';

  @override
  String logsWindow(String from, String to) {
    return 'log $from–$to';
  }

  @override
  String get logsComplete => 'complete';

  @override
  String get logsPartial => 'partial';

  @override
  String logsSizeKb(String size) {
    return '$size KB';
  }

  @override
  String logsSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count students selected',
      one: '1 student selected',
      zero: 'No students selected',
    );
    return '$_temp0';
  }

  @override
  String get logsOneSessionHint =>
      'Select students of one session to download their logs together.';

  @override
  String get logsDownload => 'Download';

  @override
  String logsDownloadTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Download $count logs',
      one: 'Download 1 log',
    );
    return '$_temp0';
  }

  @override
  String get logsDownloadIntro =>
      'Your name, the time, the students, the purpose and the reason are recorded with the download, so the school\'s leadership or DPO can review it.';

  @override
  String get logsPurposeLabel => 'Purpose';

  @override
  String get logsPurposeTechnical => 'Technical diagnosis';

  @override
  String get logsPurposeFraud => 'Suspicion of fraud';

  @override
  String get logsPurposeFraudDetail =>
      'A concrete suspicion of fraud during a test or exam, at the request of the school\'s leadership.';

  @override
  String get logsReasonLabel => 'Reason';

  @override
  String get logsReasonHint =>
      'What happened, in which session, what you are looking for. Keep it factual.';

  @override
  String logsReasonTooShort(int min) {
    return 'At least $min characters.';
  }

  @override
  String get logsRequestedByLabel => 'Requested by (school leadership)';

  @override
  String get logsRequestedByHint => 'Name and role, e.g. the principal';

  @override
  String get logsRetentionReminder =>
      'Downloaded copies fall outside the backend\'s 14-day retention. Delete them once the analysis is done.';

  @override
  String get logsDownloadError =>
      'Could not download the logs. Please try again.';

  @override
  String logsDownloaded(String fileName) {
    return 'Downloaded $fileName.';
  }

  @override
  String get logsHistoryIntro =>
      'Every download of a student\'s log: by whom, when, why and at whose request. Kept for a year.';

  @override
  String get logsHistoryEmpty => 'No logs have been downloaded yet.';

  @override
  String get logsHistoryLoadError =>
      'Could not load the access history. Please try again.';

  @override
  String get logsExportCsv => 'Export CSV';

  @override
  String logsHistoryRequestedBy(String name) {
    return 'requested by $name';
  }

  @override
  String get logsCsvAccessedAt => 'Downloaded at (UTC)';

  @override
  String get logsCsvAdmin => 'Admin';

  @override
  String get logsCsvAdminId => 'Admin ID';

  @override
  String get logsCsvSessionId => 'Session ID';

  @override
  String get logsCsvSessionStartedAt => 'Session started (UTC)';

  @override
  String get logsCsvClass => 'Class';

  @override
  String get logsCsvStudent => 'Student';

  @override
  String get logsCsvStudentId => 'Student ID';

  @override
  String get logsCsvPurpose => 'Purpose';

  @override
  String get logsCsvReason => 'Reason';

  @override
  String get logsCsvRequestedBy => 'Requested by';
}
