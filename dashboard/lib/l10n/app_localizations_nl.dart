// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get actionCancel => 'Annuleren';

  @override
  String get actionDelete => 'Verwijderen';

  @override
  String get actionRemove => 'Verwijderen';

  @override
  String get actionAdd => 'Toevoegen';

  @override
  String get actionSave => 'Opslaan';

  @override
  String get actionCreate => 'Aanmaken';

  @override
  String get actionImport => 'Importeren';

  @override
  String get actionClose => 'Sluiten';

  @override
  String get actionRetry => 'Opnieuw';

  @override
  String get actionLoadMore => 'Meer laden';

  @override
  String get actionApprove => 'Goedkeuren';

  @override
  String get actionDeny => 'Weigeren';

  @override
  String get badgeLive => 'Live';

  @override
  String get badgeEnded => 'Beëindigd';

  @override
  String get badgeArchived => 'Gearchiveerd';

  @override
  String get statusActive => 'Actief';

  @override
  String get statusInactive => 'Inactief';

  @override
  String get commonLoading => 'Laden…';

  @override
  String get commonNone => '(geen)';

  @override
  String get loginEyebrow => 'Anchor voor leerkrachten';

  @override
  String get loginHeadline => 'Klaar wanneer je klas dat is.';

  @override
  String get loginSubtitle =>
      'Meld je aan met je schoolaccount om een focussessie voor een klas te starten.';

  @override
  String get loginSignInButton => 'Aanmelden met Microsoft';

  @override
  String get loginTimeoutError =>
      'Aanmelden duurt langer dan verwacht. Probeer het opnieuw.';

  @override
  String get loginError => 'Kon je niet aanmelden. Probeer het opnieuw.';

  @override
  String get shellNavHome => 'Start';

  @override
  String get shellNavClasses => 'Klassen';

  @override
  String get shellNavHistory => 'Geschiedenis';

  @override
  String get shellNavAdmin => 'Beheer';

  @override
  String get shellSignOut => 'AFMELDEN';

  @override
  String get sourceCodeLink => 'Broncode · AGPL-3.0';

  @override
  String get shellSectionPastSessions => 'Afgelopen sessies';

  @override
  String get shellSectionLiveSession => 'Live sessie';

  @override
  String get shellSectionPastSession => 'Afgelopen sessie';

  @override
  String get adminNavBundles => 'Bundels';

  @override
  String get adminNavAdmins => 'Beheerders';

  @override
  String get adminNavSchools => 'Scholen';

  @override
  String get apiError403 =>
      'Je account is nog niet ingesteld als leerkracht. Vraag een beheerder om toegang te verlenen.';

  @override
  String get apiError403Admin =>
      'Je account heeft geen beheerderstoegang. Vraag een beheerder om die te verlenen.';

  @override
  String get homeLoadError =>
      'Kon de sessiegegevens niet laden. Probeer het opnieuw.';

  @override
  String get homeStartError =>
      'Kon de sessie niet starten. Probeer het opnieuw.';

  @override
  String get homeEndError =>
      'Kon de sessie niet beëindigen. Probeer het opnieuw.';

  @override
  String get homeActiveSessionFallback => 'Actieve sessie';

  @override
  String homeStillRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nog actief — $count sessies',
      one: 'Nog actief',
    );
    return '$_temp0';
  }

  @override
  String get homeHeadline => 'Start een focussessie.';

  @override
  String get homeSubtitle =>
      'Kies een klas en start. Leerlingen sluiten aan met de code op het sessiescherm.';

  @override
  String get homeNoClasses => 'Nog geen klassen aan jou toegewezen.';

  @override
  String homeYourDepartment(String department) {
    return 'JOUW AFDELING · $department';
  }

  @override
  String get homeClassLabel => 'Klas';

  @override
  String get homeSelectClass => 'Selecteer een klas';

  @override
  String homeStartSessionFor(String name) {
    return 'Start sessie voor $name';
  }

  @override
  String homeStartedAt(String time) {
    return 'GESTART $time';
  }

  @override
  String get homeResume => 'Hervatten';

  @override
  String get homeEnd => 'Beëindigen';

  @override
  String get homeEndLabel => 'Sessie eindigt';

  @override
  String homeEndThisPeriod(String time) {
    return 'Op het einde van dit lesuur ($time)';
  }

  @override
  String homeEndNextPeriod(String time) {
    return 'Op het einde van het volgende lesuur ($time)';
  }

  @override
  String get homeEndSpecificTime => 'Op een uur dat ik kies';

  @override
  String get homeEndTimeLabel => 'Einduur';

  @override
  String get homeEndTimeInvalid => 'Gebruik een uur zoals 11:30.';

  @override
  String homeEndTimeTooLate(String time) {
    return 'Kies een uur ten laatste om $time.';
  }

  @override
  String get homeEndPeriodChanged =>
      'Het lesuur is intussen veranderd. Kijk na wanneer de sessie eindigt en start ze dan opnieuw.';

  @override
  String get classesLoadError =>
      'Kon de klassen niet laden. Probeer het opnieuw.';

  @override
  String get classesLoadSchoolsError =>
      'Kon de scholen niet laden. De keuzelijst is mogelijk onvolledig.';

  @override
  String get classesLoadRosterError =>
      'Kon de klaslijst niet laden. Probeer het opnieuw.';

  @override
  String get classesDeleteClass => 'Klas verwijderen';

  @override
  String classesDeleteClassBody(String name, String year) {
    return '$name ($year) verwijderen? Dit verwijdert de klas en haar klaslijst.';
  }

  @override
  String get classesDeleteError =>
      'Kon de klas niet verwijderen. Probeer het opnieuw.';

  @override
  String classesDeleteWithSessionsBody(int count, String name, String year) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$name ($year) heeft $count sessies. Als je de klas verwijdert, verdwijnen die sessies ook, en daarmee de activiteitsgegevens van de leerlingen. Dit kan niet ongedaan worden gemaakt.',
      one:
          '$name ($year) heeft 1 sessie. Als je de klas verwijdert, verdwijnt die sessie ook, en daarmee de activiteitsgegevens van de leerlingen. Dit kan niet ongedaan worden gemaakt.',
    );
    return '$_temp0';
  }

  @override
  String get classesDeleteArchiveInstead =>
      'Wil je de klas alleen uit je lijsten halen? Archiveer ze dan: de sessies blijven bewaard en je kunt de klas later herstellen.';

  @override
  String classesDeleteTypeName(String name) {
    return 'Typ $name om te bevestigen';
  }

  @override
  String get classesDeleteWithSessions => 'Klas en sessies verwijderen';

  @override
  String get classesDeleteRunningError =>
      'Er loopt nog een sessie van deze klas. Beëindig ze en verwijder dan de klas.';

  @override
  String get classesDeleteHasSessionsError =>
      'Intussen is er een sessie voor deze klas gestart. Laad de pagina opnieuw en probeer het nog eens.';

  @override
  String get classesArchive => 'Archiveren';

  @override
  String get classesArchiveTitle => 'Klas archiveren?';

  @override
  String classesArchiveBody(String name, String year) {
    return '$name ($year) verdwijnt uit je klassenlijst en uit de klaskeuze op het startscherm, en er kan geen sessie meer voor starten. De klaslijst en afgelopen sessies blijven bewaard. Je kunt de klas herstellen onder Gearchiveerd, boven de klassenlijst.';
  }

  @override
  String get classesArchiveError =>
      'Kon de klas niet archiveren. Probeer het opnieuw.';

  @override
  String get classesRestore => 'Herstellen';

  @override
  String get classesRestoreError =>
      'Kon de klas niet herstellen. Probeer het opnieuw.';

  @override
  String get classesShowArchived => 'Gearchiveerde klassen tonen';

  @override
  String get classesSaveCodesError =>
      'Kon school + code niet opslaan. Probeer het opnieuw.';

  @override
  String get classesAddMemberError =>
      'Kon het lid niet toevoegen. Probeer het opnieuw.';

  @override
  String get classesRemoveMemberTitle => 'Lid verwijderen';

  @override
  String classesRemoveMemberBody(String name, String className) {
    return '$name uit $className verwijderen? Vanaf de volgende sessiestart ontvangen zij geen sessie-uitzendingen meer.';
  }

  @override
  String get classesRemoveMemberError =>
      'Kon het lid niet verwijderen. Probeer het opnieuw.';

  @override
  String get classesCsvNoRows => 'Geen geldige rijen in de CSV.';

  @override
  String get classesImportError => 'Importeren mislukt. Probeer het opnieuw.';

  @override
  String get classesGraphImportError =>
      'Vullen vanuit Graph mislukt. Probeer het opnieuw.';

  @override
  String get classesPickClass => 'Kies links een klas.';

  @override
  String get classesListHeader => 'Klassen';

  @override
  String get classesNewClass => 'Nieuwe klas';

  @override
  String get classesEmpty =>
      'Je geeft nog geen lessen aan een klas. Maak er een met \"Nieuwe klas\".';

  @override
  String get classesSetScopeFirst => 'Stel eerst school + code in';

  @override
  String get classesImportCsv => 'CSV importeren';

  @override
  String get classesPopulateFromGraph => 'Vullen vanuit Graph';

  @override
  String get classesSchoolLabel => 'School';

  @override
  String get classesClassCodeLabel => 'Klascode';

  @override
  String get classesHint3A => 'bijv. 3A';

  @override
  String get classesNoMembers => 'Nog geen leden.';

  @override
  String get classesDisplayName => 'Weergavenaam';

  @override
  String get classesRole => 'Rol';

  @override
  String classesImportAdded(int count) {
    return '$count toegevoegd';
  }

  @override
  String classesImportAlready(int count) {
    return '$count al lid';
  }

  @override
  String classesImportUnresolved(int count) {
    return '$count niet gevonden';
  }

  @override
  String classesImportWrongSchool(int count) {
    return '$count verkeerde school';
  }

  @override
  String get classesBlank => '(leeg)';

  @override
  String get classesCreateError =>
      'Kon de klas niet aanmaken. Probeer het opnieuw.';

  @override
  String classesCreateArchivedClash(String name, String year) {
    return '$name ($year) bestaat al en is gearchiveerd. Herstel die klas: zet Gearchiveerd aan boven de klassenlijst.';
  }

  @override
  String get classesNameLabel => 'Naam';

  @override
  String get classesSchoolYearLabel => 'Schooljaar';

  @override
  String get classesSchoolYearHint => 'bijv. 2025-2026';

  @override
  String get classesSchoolOptionalLabel => 'School (optioneel)';

  @override
  String get classesClassCodeOptionalLabel => 'Klascode (optioneel)';

  @override
  String get classesCsvDialogTitle => 'Klaslijst importeren uit CSV';

  @override
  String get classesCsvDialogBody =>
      'Plak een CSV met een koprij. Vereiste kolom: upn (de user principal name, bijv. leerling@school.be). Namen worden automatisch in de directory opgezocht.';

  @override
  String get classesCsvHint => 'upn\nan@school.be\njan@school.be\n...';

  @override
  String get classesCsvEmpty => 'De CSV is leeg.';

  @override
  String get classesCsvHeaderMissing => 'De koprij moet upn bevatten.';

  @override
  String get sessionUpdateBundlesError =>
      'Kon de toegestane bundels niet bijwerken. Probeer het opnieuw.';

  @override
  String get sessionApproveError =>
      'Kon het verzoek niet goedkeuren. Probeer het opnieuw.';

  @override
  String get sessionDenyError =>
      'Kon het verzoek niet weigeren. Probeer het opnieuw.';

  @override
  String sessionCopiedCode(String code) {
    return '$code gekopieerd';
  }

  @override
  String get sessionConnectError =>
      'Kon geen verbinding maken met de live feed van deze sessie. Laad de pagina opnieuw om het nog eens te proberen.';

  @override
  String get sessionEndError =>
      'Kon de sessie niet beëindigen. Probeer het opnieuw.';

  @override
  String get sessionLeaveTitle => 'Deze sessie verlaten?';

  @override
  String get sessionLeaveBody =>
      'Deze sessie loopt nog en leerlingen blijven afgeschermd. Beëindig ze voor iedereen, of laat ze lopen en kom er later op terug via het startscherm?';

  @override
  String get sessionLeaveRunning => 'Laten lopen';

  @override
  String get sessionEndSession => 'Sessie beëindigen';

  @override
  String get sessionTitleFallback => 'Sessie';

  @override
  String sessionTitleSpec(String datetime) {
    return 'Sessie $datetime';
  }

  @override
  String sessionEndsAt(String time) {
    return 'eindigt om $time';
  }

  @override
  String get sessionHeadlineFallback => 'Live sessie';

  @override
  String get sessionConnecting => 'Verbinden met de live feed…';

  @override
  String get sessionReconnecting =>
      'Verbinding verbroken — opnieuw verbinden. Live-updates zijn gepauzeerd.';

  @override
  String get sessionDisconnected =>
      'Geen verbinding — live-updates zijn gepauzeerd.';

  @override
  String get sessionReconnect => 'Opnieuw verbinden';

  @override
  String get sessionActivity => 'Activiteit';

  @override
  String get sessionLeaveTooltip => 'Sessie verlaten';

  @override
  String get sessionEndedBanner =>
      'Sessie beëindigd — de gebeurtenissenstroom is gestopt.';

  @override
  String get sessionWaitingEvents => 'Wachten op gebeurtenissen…';

  @override
  String get feedShowAll => 'Alle activiteit tonen';

  @override
  String get feedNothingNeedsAttention => 'Nog niets dat je aandacht vraagt';

  @override
  String get feedSessionStarted => 'Sessie gestart.';

  @override
  String feedSessionStartedCode(String code) {
    return 'Sessie gestart, code $code.';
  }

  @override
  String feedSessionStartedAllowed(String code, String apps, String sites) {
    return 'Sessie gestart, code $code: $apps en $sites toegelaten.';
  }

  @override
  String feedApps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps',
      one: '1 app',
      zero: 'geen apps',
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
      zero: 'geen websites',
    );
    return '$_temp0';
  }

  @override
  String get feedSessionEnded => 'Sessie beëindigd.';

  @override
  String feedJoined(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name is aangesloten.',
      'other': 'Een leerling is aangesloten.',
    });
    return '$_temp0';
  }

  @override
  String feedLeft(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name heeft de sessie verlaten.',
      'other': 'Een leerling heeft de sessie verlaten.',
    });
    return '$_temp0';
  }

  @override
  String feedDeclined(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name heeft de sessie geweigerd.',
      'other': 'Een leerling heeft de sessie geweigerd.',
    });
    return '$_temp0';
  }

  @override
  String feedNotJoined(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name heeft zich nog niet aangesloten.',
      'other': 'Een leerling heeft zich nog niet aangesloten.',
    });
    return '$_temp0';
  }

  @override
  String feedAgentMissing(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': 'De agent van $name heeft zich niet gemeld.',
      'other': 'De agent van een leerling heeft zich niet gemeld.',
    });
    return '$_temp0';
  }

  @override
  String feedAgentStopped(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': 'De agent van $name rapporteert niet meer.',
      'other': 'De agent van een leerling rapporteert niet meer.',
    });
    return '$_temp0';
  }

  @override
  String feedAgentBack(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name is weer verbonden.',
      'other': 'Een leerling is weer verbonden.',
    });
    return '$_temp0';
  }

  @override
  String feedStateChanged(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': 'De status van $name is gewijzigd.',
      'other': 'De status van een leerling is gewijzigd.',
    });
    return '$_temp0';
  }

  @override
  String feedAsks(String who, String name, String host) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name vraagt toegang tot $host.',
      'other': 'Een leerling vraagt toegang tot $host.',
    });
    return '$_temp0';
  }

  @override
  String get feedSomeSite => 'een website';

  @override
  String feedTamperExtensionDisabled(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': 'De Anchor-extensie van $name is uitgeschakeld of verwijderd.',
      'other':
          'De Anchor-extensie van een leerling is uitgeschakeld of verwijderd.',
    });
    return '$_temp0';
  }

  @override
  String feedTamperExtensionNotConnected(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named':
          'De Anchor-extensie van $name is niet verbonden met Anchor, dus Edge staat op pauze.',
      'other':
          'De Anchor-extensie van een leerling is niet verbonden met Anchor, dus Edge staat op pauze.',
    });
    return '$_temp0';
  }

  @override
  String feedTamperExtensionSilent(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': 'De Anchor-extensie van $name staat uit of reageert niet.',
      'other':
          'De Anchor-extensie van een leerling staat uit of reageert niet.',
    });
    return '$_temp0';
  }

  @override
  String feedTamperInPrivate(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name heeft een InPrivate-venster geopend.',
      'other': 'Een leerling heeft een InPrivate-venster geopend.',
    });
    return '$_temp0';
  }

  @override
  String feedTamperSiteAccess(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named':
          '$name heeft de toegang van de Anchor-extensie tot websites beperkt.',
      'other':
          'Een leerling heeft de toegang van de Anchor-extensie tot websites beperkt.',
    });
    return '$_temp0';
  }

  @override
  String feedTamperOutsideSchoolProfile(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name hield een Edge-venster buiten het schoolprofiel open.',
      'other':
          'Een leerling hield een Edge-venster buiten het schoolprofiel open.',
    });
    return '$_temp0';
  }

  @override
  String feedTamperSchoolProfileMissing(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name is in Edge niet aangemeld met het schoolaccount.',
      'other': 'Een leerling is in Edge niet aangemeld met het schoolaccount.',
    });
    return '$_temp0';
  }

  @override
  String feedTamperSchoolProfileWithoutExtension(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named':
          '$name heeft Anchor nog niet toegevoegd aan het schoolprofiel in Edge.',
      'other':
          'Een leerling heeft Anchor nog niet toegevoegd aan het schoolprofiel in Edge.',
    });
    return '$_temp0';
  }

  @override
  String feedUnfilteredSite(String who, String name, String host) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named':
          '$name had $host open in Edge, maar die website is niet toegelaten en werd niet geblokkeerd.',
      'other':
          'Een leerling had $host open in Edge, maar die website is niet toegelaten en werd niet geblokkeerd.',
    });
    return '$_temp0';
  }

  @override
  String feedTamperOther(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': 'Manipulatie gedetecteerd op de computer van $name.',
      'other': 'Manipulatie gedetecteerd op de computer van een leerling.',
    });
    return '$_temp0';
  }

  @override
  String get feedOther => 'Er is iets gebeurd in de sessie.';

  @override
  String get feedSomeApp => 'een app';

  @override
  String feedSwitchedApp(String who, String name, String app) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': '$name is overgeschakeld naar $app.',
      'other': 'Een leerling is overgeschakeld naar $app.',
    });
    return '$_temp0';
  }

  @override
  String feedAppBlocked(String who, String name, String app) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named':
          '$name probeerde $app te openen, maar die app is niet toegelaten.',
      'other':
          'Een leerling probeerde $app te openen, maar die app is niet toegelaten.',
    });
    return '$_temp0';
  }

  @override
  String feedSiteBlocked(String who, String name, String host) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named':
          '$name probeerde $host te openen, maar die website is niet toegelaten.',
      'other':
          'Een leerling probeerde $host te openen, maar die website is niet toegelaten.',
    });
    return '$_temp0';
  }

  @override
  String feedApprovedFor(String who, String name, String host) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': 'Toegang tot $host is goedgekeurd voor $name.',
      'other': 'Toegang tot $host is goedgekeurd voor een leerling.',
    });
    return '$_temp0';
  }

  @override
  String feedApprovedForClass(String host) {
    return 'Toegang tot $host is goedgekeurd voor de hele klas.';
  }

  @override
  String feedDeniedFor(String who, String name, String host) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'named': 'Toegang tot $host is geweigerd voor $name.',
      'other': 'Toegang tot $host is geweigerd voor een leerling.',
    });
    return '$_temp0';
  }

  @override
  String get sessionStateStale => 'Agent rapporteert niet meer';

  @override
  String get sessionStateAgentMissing => 'Agent niet verbonden';

  @override
  String get sessionStateAgentMissingTooltip =>
      'Alleen de browserextensie is aangesloten. Apps worden op deze laptop niet geblokkeerd.';

  @override
  String get sessionStateNotConnected => 'Niet verbonden';

  @override
  String get sessionStateNotConnectedTooltip =>
      'Deze laptop heeft zich niet aangesloten bij de sessie. Voor deze leerling wordt niets geblokkeerd, of de leerling is afwezig.';

  @override
  String get sessionStateLeft => 'Verlaten';

  @override
  String get sessionStateDeclined => 'Geweigerd';

  @override
  String get sessionStateNotJoined => 'Niet aangesloten';

  @override
  String get sessionStateInSession => 'In sessie';

  @override
  String get sessionStateUnknown => 'Onbekend';

  @override
  String sessionStudentsCount(int joined, int total) {
    return 'Leerlingen ($joined/$total in sessie)';
  }

  @override
  String get sessionTamperTooltip => 'Manipulatie gedetecteerd';

  @override
  String get sessionPendingRequests => 'Openstaande verzoeken';

  @override
  String get sessionMoreApprovalOptions => 'Meer goedkeuringsopties';

  @override
  String get sessionNotYours =>
      'Deze sessie is niet beschikbaar voor jou. Alleen de leerkracht die ze gestart heeft, kan ze openen.';

  @override
  String get sessionApproveWholeClass => 'Goedkeuren voor hele klas';

  @override
  String get sessionSummary => 'Sessieoverzicht';

  @override
  String get sessionAllowedBundles => 'Toegestane bundels';

  @override
  String get sessionNoBundles => 'Nog geen bundels beschikbaar.';

  @override
  String get sessionJoinCode => 'Toegangscode';

  @override
  String get sessionCopyCode => 'Code kopiëren';

  @override
  String get sessionTakePartHint =>
      'Zelf meedoen? Gebruik \'Deelnemen met code\' in de agent.';

  @override
  String get alertsTitle => 'Meldingen';

  @override
  String get alertsIntro =>
      'Tijdens een live sessie laat het dashboard je weten wanneer er iets voor je is, ook als het in een tabblad op de achtergrond staat: het speelt een kort geluid, de titel van het tabblad telt wat je nog niet gezien hebt, en pop-ups, als je ze aanzet, tonen het boven andere apps.';

  @override
  String get alertsSound => 'Geluid afspelen';

  @override
  String get alertsCategoriesLabel => 'Waarschuw me als';

  @override
  String get alertsAccessRequest => 'Een leerling toegang vraagt tot een site';

  @override
  String get alertsStudentLeft => 'Een leerling de sessie verlaat of weigert';

  @override
  String get alertsAgentLost =>
      'De agent van een leerling niet meer rapporteert';

  @override
  String get alertsTamper => 'Er manipulatie gedetecteerd wordt';

  @override
  String get alertsKeptInBrowser =>
      'Deze instellingen worden in deze browser bewaard.';

  @override
  String get alertsTest => 'Testen';

  @override
  String get alertsSoundBlocked => 'Klik ergens om het geluid aan te zetten.';

  @override
  String get alertsPopups => 'Pop-ups tonen';

  @override
  String get alertsPopupsNotAsked =>
      'Je browser vraagt om toestemming wanneer je ze aanzet.';

  @override
  String get alertsPopupsAllowed => 'Toegestaan in deze browser.';

  @override
  String get alertsPopupsBlocked => 'Geblokkeerd in deze browser.';

  @override
  String get alertsPopupsUnsupported => 'Deze browser kan geen pop-ups tonen.';

  @override
  String get alertsPopupsHowToAllow =>
      'Zo sta je pop-ups toe in Edge of Chrome:';

  @override
  String get alertsPopupsStepIcon =>
      '1. Klik op het pictogram links van de adresbalk.';

  @override
  String get alertsPopupsStepAllow => '2. Zet Meldingen op Toestaan.';

  @override
  String get alertsPopupsStepReload => '3. Laad de pagina opnieuw.';

  @override
  String get alertsPopupsWindows =>
      'Nog steeds geen pop-ups? Kijk na of meldingen voor je browser aan staan in Windows: Instellingen → Systeem → Meldingen.';

  @override
  String get alertsPopupNames =>
      'Namen van leerlingen en sites tonen in pop-ups';

  @override
  String get alertsPopupNamesHint =>
      'Staat dit uit, dan zegt een pop-up alleen wat er gebeurde, voor als je scherm geprojecteerd wordt.';

  @override
  String alertsPopupAccessRequest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nieuwe toegangsvragen ($count)',
      one: 'Nieuwe toegangsvraag',
    );
    return '$_temp0';
  }

  @override
  String alertsPopupStudentLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Leerlingen verlieten de sessie ($count)',
      one: 'Een leerling verliet de sessie',
    );
    return '$_temp0';
  }

  @override
  String alertsPopupAgentLost(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Agents rapporteren niet meer ($count)',
      one: 'De agent van een leerling rapporteert niet meer',
    );
    return '$_temp0';
  }

  @override
  String alertsPopupTamper(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Manipulatie gedetecteerd ($count)',
      one: 'Manipulatie gedetecteerd',
    );
    return '$_temp0';
  }

  @override
  String alertsPopupAsks(String name, String host) {
    return '$name vraagt toegang tot $host';
  }

  @override
  String alertsPopupLeft(String name) {
    return '$name verliet de sessie';
  }

  @override
  String alertsPopupDeclined(String name) {
    return '$name weigerde de sessie';
  }

  @override
  String alertsPopupAgentLostOf(String name) {
    return 'De agent van $name rapporteert niet meer';
  }

  @override
  String alertsPopupTamperOf(String name) {
    return 'Manipulatie gedetecteerd op de computer van $name';
  }

  @override
  String get alertsPopupTestTitle => 'Test-pop-up';

  @override
  String get alertsPopupTestBody =>
      'Meldingen uit een live sessie verschijnen zo.';

  @override
  String get bundlesLoadListError =>
      'Kon de bundels niet laden. Probeer het opnieuw.';

  @override
  String get bundlesLoadOneError =>
      'Kon deze bundel niet laden. Probeer het opnieuw.';

  @override
  String get bundlesNameRequired => 'Naam is verplicht.';

  @override
  String get bundlesEntryValueRequired => 'Elk item moet een waarde hebben.';

  @override
  String get bundlesEntryAtLeastOne => 'Er is minstens één item vereist.';

  @override
  String get bundlesSaveError =>
      'Kon de bundel niet opslaan. Probeer het opnieuw.';

  @override
  String get bundlesNameTaken =>
      'Er bestaat al een bundel met die naam. Kies een andere naam.';

  @override
  String get bundlesArchiveTitle => 'Bundel archiveren?';

  @override
  String bundlesArchiveBody(String name) {
    return '\"$name\" wordt verborgen in de keuzelijst. Afgelopen sessies die ernaar verwijzen blijven intact. Je kunt de bundel later herstellen door te bewerken.';
  }

  @override
  String get bundlesArchive => 'Archiveren';

  @override
  String get bundlesArchiveError =>
      'Kon de bundel niet archiveren. Probeer het opnieuw.';

  @override
  String get bundlesDeleteTitle => 'Bundel verwijderen?';

  @override
  String bundlesDeleteBody(String name) {
    return '\"$name\" wordt permanent verwijderd. Dit kan niet ongedaan worden gemaakt. Beschikbaar omdat geen enkele sessie deze bundel ooit heeft gebruikt.';
  }

  @override
  String get bundlesDeleteError =>
      'Kon de bundel niet verwijderen. Probeer het opnieuw.';

  @override
  String get bundlesDeleteUsedError =>
      'Een sessie heeft deze bundel gebruikt, dus je kunt hem niet verwijderen. Archiveer hem in de plaats.';

  @override
  String bundlesSaveFailedFor(String name) {
    return 'Kon \"$name\" niet opslaan.';
  }

  @override
  String bundlesArchiveFailedFor(String name) {
    return 'Kon \"$name\" niet archiveren.';
  }

  @override
  String bundlesDeleteFailedFor(String name) {
    return 'Kon \"$name\" niet verwijderen.';
  }

  @override
  String get bundlesTryAgain => 'Probeer het opnieuw.';

  @override
  String bundlesNameTakenBy(String name) {
    return 'Er bestaat al een andere bundel met de naam \"$name\".';
  }

  @override
  String get bundlesUsedArchiveInstead =>
      'Een sessie heeft hem gebruikt. Archiveer hem in de plaats.';

  @override
  String get bundlesReopen => 'Opnieuw openen';

  @override
  String bundlesTestNoMatch(String probe) {
    return 'Geen item komt overeen met \"$probe\".';
  }

  @override
  String bundlesTestMatch(String value, String kind, String matchType) {
    return 'Komt overeen met \"$value\" ($kind / $matchType).';
  }

  @override
  String get bundlesNothingToExport =>
      'Niets om te exporteren — de catalogus is leeg.';

  @override
  String bundlesExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bundels',
      one: '1 bundel',
    );
    return '$_temp0 geëxporteerd.';
  }

  @override
  String get bundlesExportError =>
      'Kon de bundels niet exporteren. Probeer het opnieuw.';

  @override
  String bundlesImported(int count, int created, int updated) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bundels',
      one: '1 bundel',
    );
    return '$_temp0 geïmporteerd ($created aangemaakt, $updated bijgewerkt).';
  }

  @override
  String bundlesImportedWithFailures(int count, int created, int updated) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fouten',
      one: '1 fout',
    );
    return 'Geïmporteerd met $_temp0 ($created aangemaakt, $updated bijgewerkt)';
  }

  @override
  String get bundlesImportError =>
      'Kon de bundels niet importeren. Probeer het opnieuw.';

  @override
  String bundlesImportOneError(String name) {
    return '\"$name\" kon niet opgeslagen worden.';
  }

  @override
  String get bundlesImportRejected => 'Import geweigerd';

  @override
  String get bundlesImportDetails => 'Details';

  @override
  String get bundlesAdminRequired => 'Beheerderstoegang vereist.';

  @override
  String get bundlesCatalogue => 'Catalogus';

  @override
  String get bundlesShowArchived => 'Gearchiveerde bundels tonen';

  @override
  String get bundlesNewBundle => 'Nieuwe bundel';

  @override
  String get bundlesExportAll => 'Alles exporteren';

  @override
  String get bundlesNoBundles => 'Geen bundels.';

  @override
  String get bundlesSelectOrNew => 'Selecteer een bundel of begin een nieuwe.';

  @override
  String get bundlesNameLabel => 'Naam';

  @override
  String get bundlesDomains => 'Domeinen';

  @override
  String get bundlesApps => 'Apps';

  @override
  String get bundlesExportTooltip => 'Download deze bundel als JSON-bestand.';

  @override
  String get bundlesExport => 'Exporteren';

  @override
  String get bundlesEditsFooter =>
      'Wijzigingen worden van kracht bij de volgende sessiestart.';

  @override
  String get bundlesDeleteTooltip =>
      'Permanent verwijderen — deze bundel is nooit in een sessie gebruikt.';

  @override
  String get bundlesArchiveTooltip =>
      'Verbergen in de keuzelijst. Definitief verwijderen kan niet omdat deze bundel in afgelopen sessies is gebruikt.';

  @override
  String get bundlesTest => 'Testen';

  @override
  String get bundlesTestHint =>
      'Plak een URL of procesnaam om te zien of het huidige concept overeenkomt.';

  @override
  String get bundlesTestFieldHint => 'bijv. https://www.geogebra.org/calc';

  @override
  String get bundlesCheck => 'Controleren';

  @override
  String get bundlesValSignedPublisherDomain =>
      'SignedPublisher is niet geldig voor een domein.';

  @override
  String bundlesValInvalidDomain(String value) {
    return '\"$value\" is geen geldig domein.';
  }

  @override
  String bundlesValMatchTypeApp(String matchType) {
    return '$matchType is niet geldig voor een app.';
  }

  @override
  String bundlesValProcessPath(String value) {
    return 'Procesnaam \"$value\" mag geen pad bevatten.';
  }

  @override
  String bundlesValProcessExe(String value) {
    return 'Procesnaam \"$value\" mag niet eindigen op .exe.';
  }

  @override
  String get bundlesKindDomain => 'Domein';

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
  String get bundlesNoDomainEntries => 'Geen domeinitems.';

  @override
  String get bundlesNoAppEntries => 'Geen app-items.';

  @override
  String get bundlesDomainHint => 'bijv. *.geogebra.org';

  @override
  String get bundlesAppHint => 'bijv. msedge';

  @override
  String get bundlesRemoveEntry => 'Item verwijderen';

  @override
  String get addStudentSearchUnavailable =>
      'Directory-zoeken niet beschikbaar.';

  @override
  String get addStudentLabel => 'Leerling toevoegen';

  @override
  String get addStudentSearchDisabled => 'Zoeken uitgeschakeld';

  @override
  String get addStudentSearchByName => 'Zoek op naam';

  @override
  String get addStudentNoMatches => 'Geen resultaten.';

  @override
  String get adminsLoadError =>
      'Kon de beheerders niet laden. Probeer het opnieuw.';

  @override
  String get adminsSearchError => 'Zoeken mislukt. Probeer het opnieuw.';

  @override
  String adminsPromoteError(String name) {
    return 'Kon $name niet promoveren. Probeer het opnieuw.';
  }

  @override
  String get adminsRemoveTitle => 'Beheerder verwijderen?';

  @override
  String adminsRemoveBody(String name) {
    return '\"$name\" verliest beheerderstoegang en keert terug naar een gewone leerkracht-/leerlingrol. Het account blijft behouden; je kunt deze persoon later opnieuw promoveren.';
  }

  @override
  String get adminsLastAdminError =>
      'Kan de laatste beheerder niet verwijderen. Promoveer eerst een andere gebruiker.';

  @override
  String adminsRemoveError(String name) {
    return 'Kon $name niet verwijderen. Probeer het opnieuw.';
  }

  @override
  String get adminsCurrentAdmins => 'Huidige beheerders';

  @override
  String get adminsAddAdmin => 'Beheerder toevoegen';

  @override
  String get adminsAddHint =>
      'Zoek een gebruiker die zich op het dashboard heeft aangemeld en promoveer die.';

  @override
  String get adminsSearchByName => 'Zoek op naam';

  @override
  String get adminsSearching => 'Zoeken…';

  @override
  String get adminsNoCandidates =>
      'Geen aangemelde gebruiker komt overeen. Ze moeten zich minstens één keer op het dashboard aanmelden voordat ze gepromoveerd kunnen worden.';

  @override
  String get adminsNoAdmins => 'Geen beheerders.';

  @override
  String get schoolsLoadError =>
      'Kon de scholen niet laden. Probeer het opnieuw.';

  @override
  String schoolsUpdateError(String name) {
    return 'Kon $name niet bijwerken. Probeer het opnieuw.';
  }

  @override
  String get schoolsHeader => 'Scholen';

  @override
  String get schoolsIntro =>
      'Actieve scholen verschijnen in de schoolkeuzelijst voor leerkrachten bij Klassen. Deactiveer degene die je leerkrachten niet nodig hebben.';

  @override
  String get schoolsEmpty =>
      'Geen scholen gevonden. Scholen komen uit je directory; zodra leerkrachten bij een school horen, verschijnt die hier.';

  @override
  String schoolsLessonPeriodCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lesuren',
      one: '1 lesuur',
      zero: 'Geen lesuren',
    );
    return '$_temp0';
  }

  @override
  String get schoolsEditLessonPeriods => 'Lesuren';

  @override
  String schoolsLessonPeriodsTitle(String name) {
    return 'Lesuren · $name';
  }

  @override
  String get schoolsLessonPeriodsIntro =>
      'Eén lesrooster voor elke schooldag, in schooltijd. Leerkrachten van deze school kunnen een sessie dan laten eindigen op het einde van het huidige of het volgende lesuur.';

  @override
  String schoolsLessonPeriodNumber(int number) {
    return 'Lesuur $number';
  }

  @override
  String get schoolsLessonPeriodStart => 'Begin';

  @override
  String get schoolsLessonPeriodEnd => 'Einde';

  @override
  String get schoolsAddLessonPeriod => 'Lesuur toevoegen';

  @override
  String get schoolsRemoveLessonPeriod => 'Lesuur verwijderen';

  @override
  String get schoolsLessonPeriodsEmpty =>
      'Nog geen lesuren. Leerkrachten van deze school kiezen voor elke sessie zelf een einduur.';

  @override
  String get schoolsLessonPeriodInvalidTime => 'Gebruik een uur zoals 08:25.';

  @override
  String get schoolsLessonPeriodEndBeforeStart =>
      'Een lesuur moet eindigen na het begin.';

  @override
  String get schoolsLessonPeriodsOverlap =>
      'Dit lesuur overlapt met een ander lesuur.';

  @override
  String schoolsLessonPeriodsSaveError(String name) {
    return 'Kon de lesuren van $name niet opslaan. Probeer het opnieuw.';
  }

  @override
  String get historyLoadError =>
      'Kon de afgelopen sessies niet laden. Probeer het opnieuw.';

  @override
  String get historyEmpty =>
      'Nog geen afgelopen sessies. Sessies verschijnen hier nadat je ze beëindigt.';

  @override
  String get historyPastSessions => 'Afgelopen sessies';

  @override
  String get historySessionFallback => 'Sessie';

  @override
  String get pastLoadError =>
      'Kon deze afgelopen sessie niet laden. Probeer het opnieuw.';

  @override
  String get pastNotAvailable => 'Sessie niet beschikbaar.';

  @override
  String get pastSessionFallback => 'Sessie';

  @override
  String get pastBundlesUsed => 'Gebruikte bundels';

  @override
  String get pastParticipants => 'Deelnemers';

  @override
  String get pastActivitySummary => 'Activiteitsoverzicht';

  @override
  String get pastApprovedExceptions => 'Goedgekeurde uitzonderingen';

  @override
  String get pastUnansweredRequests => 'Onbeantwoorde verzoeken';

  @override
  String get pastEventLog => 'Gebeurtenissenlog';

  @override
  String pastStatusDeclinedAt(String time) {
    return 'geweigerd om $time';
  }

  @override
  String get pastStatusNeverJoined => 'nooit aangesloten';

  @override
  String pastStatusJoinedAt(String time) {
    return 'aangesloten $time';
  }

  @override
  String pastStatusJoinedLeft(String joined, String left) {
    return 'aangesloten $joined  ·  verlaten $left';
  }

  @override
  String get pastNoEventDetail =>
      'Geen gebeurtenisdetails bewaard voor deze sessie.';

  @override
  String pastSummaryTamper(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keer manipulatie gedetecteerd',
      one: '1 keer manipulatie gedetecteerd',
    );
    return '$_temp0';
  }

  @override
  String pastSummaryAgentStopped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'agent stopte $count keer met rapporteren',
      one: 'agent stopte 1 keer met rapporteren',
    );
    return '$_temp0';
  }

  @override
  String pastSummaryAgentMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'agent meldde zich $count keer niet',
      one: 'agent meldde zich niet',
    );
    return '$_temp0';
  }

  @override
  String pastSummaryNotConnected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'was $count keer niet aangesloten bij de start',
      one: 'was niet aangesloten bij de start',
    );
    return '$_temp0';
  }

  @override
  String pastSummaryLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'verliet de sessie $count keer',
      one: 'verliet de sessie',
    );
    return '$_temp0';
  }

  @override
  String pastSummaryDeclined(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'weigerde de sessie $count keer',
      one: 'weigerde de sessie',
    );
    return '$_temp0';
  }

  @override
  String pastSummaryAccessRequests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count toegangsvragen',
      one: '1 toegangsvraag',
    );
    return '$_temp0';
  }

  @override
  String pastSummaryApproved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count websites goedgekeurd',
      one: '1 website goedgekeurd',
    );
    return '$_temp0';
  }

  @override
  String pastSummaryDenied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count verzoeken geweigerd',
      one: '1 verzoek geweigerd',
    );
    return '$_temp0';
  }

  @override
  String pastSummaryUnfilteredSites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count niet-geblokkeerde websites',
      one: '1 niet-geblokkeerde website',
    );
    return '$_temp0';
  }

  @override
  String pastSummaryBlockedSites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count geblokkeerde websites',
      one: '1 geblokkeerde website',
    );
    return '$_temp0';
  }

  @override
  String pastSummaryAppSwitches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keer van app gewisseld',
      one: '1 keer van app gewisseld',
    );
    return '$_temp0';
  }

  @override
  String pastSummaryAgentBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keer weer verbonden',
      one: '1 keer weer verbonden',
    );
    return '$_temp0';
  }

  @override
  String pastSummaryOther(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count andere gebeurtenissen',
      one: '1 andere gebeurtenis',
    );
    return '$_temp0';
  }

  @override
  String get adminNavLogs => 'Logs';

  @override
  String get logsHeader => 'Agentlogs';

  @override
  String get logsIntro =>
      'De logs die de agents van de leerlingen rond elke sessie hebben opgeladen, 14 dagen bewaard. Download ze alleen voor een technische diagnose of, op vraag van de schoolleiding, bij een concreet vermoeden van fraude tijdens een toets of examen. Elke download wordt geregistreerd.';

  @override
  String get logsTabUploads => 'Uploads';

  @override
  String get logsTabHistory => 'Toegangsgeschiedenis';

  @override
  String get logsLoadError => 'Kon de logs niet laden. Probeer het opnieuw.';

  @override
  String get logsEmpty => 'Er zijn geen logs bewaard.';

  @override
  String get logsNoMatch => 'Geen logs voor deze filters.';

  @override
  String get logsFilterSession => 'Sessie';

  @override
  String get logsFilterAllSessions => 'Alle sessies';

  @override
  String get logsFilterDate => 'Datum';

  @override
  String get logsFilterAllDates => 'Alle datums';

  @override
  String get logsFilterStudent => 'Leerling';

  @override
  String logsWindow(String from, String to) {
    return 'log $from–$to';
  }

  @override
  String get logsComplete => 'volledig';

  @override
  String get logsPartial => 'onvolledig';

  @override
  String logsSizeKb(String size) {
    return '$size kB';
  }

  @override
  String logsSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count leerlingen geselecteerd',
      one: '1 leerling geselecteerd',
      zero: 'Geen leerlingen geselecteerd',
    );
    return '$_temp0';
  }

  @override
  String get logsOneSessionHint =>
      'Selecteer leerlingen van één sessie om hun logs samen te downloaden.';

  @override
  String get logsDownload => 'Downloaden';

  @override
  String logsDownloadTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count logs downloaden',
      one: '1 log downloaden',
    );
    return '$_temp0';
  }

  @override
  String get logsDownloadIntro =>
      'Je naam, het tijdstip, de leerlingen, het doel en de reden worden bij de download geregistreerd, zodat de schoolleiding of de DPO die kan nakijken.';

  @override
  String get logsPurposeLabel => 'Doel';

  @override
  String get logsPurposeTechnical => 'Technische diagnose';

  @override
  String get logsPurposeFraud => 'Vermoeden van fraude';

  @override
  String get logsPurposeFraudDetail =>
      'Een concreet vermoeden van fraude tijdens een toets of examen, op vraag van de schoolleiding.';

  @override
  String get logsReasonLabel => 'Reden';

  @override
  String get logsReasonHint =>
      'Wat er gebeurde, in welke sessie, wat je zoekt. Hou het feitelijk.';

  @override
  String logsReasonTooShort(int min) {
    return 'Minstens $min tekens.';
  }

  @override
  String get logsRequestedByLabel => 'Gevraagd door (schoolleiding)';

  @override
  String get logsRequestedByHint => 'Naam en functie, bijv. de directeur';

  @override
  String get logsRetentionReminder =>
      'Gedownloade kopieën vallen buiten de bewaartermijn van 14 dagen van de backend. Verwijder ze zodra de analyse klaar is.';

  @override
  String get logsDownloadError =>
      'Kon de logs niet downloaden. Probeer het opnieuw.';

  @override
  String logsDownloaded(String fileName) {
    return '$fileName gedownload.';
  }

  @override
  String get logsHistoryIntro =>
      'Elke download van de log van een leerling: door wie, wanneer, waarom en op wiens vraag. Een jaar bewaard.';

  @override
  String get logsHistoryEmpty => 'Er zijn nog geen logs gedownload.';

  @override
  String get logsHistoryLoadError =>
      'Kon de toegangsgeschiedenis niet laden. Probeer het opnieuw.';

  @override
  String get logsExportCsv => 'CSV exporteren';

  @override
  String logsHistoryRequestedBy(String name) {
    return 'gevraagd door $name';
  }

  @override
  String get logsCsvAccessedAt => 'Gedownload op (UTC)';

  @override
  String get logsCsvAdmin => 'Beheerder';

  @override
  String get logsCsvAdminId => 'Beheerder-ID';

  @override
  String get logsCsvSessionId => 'Sessie-ID';

  @override
  String get logsCsvSessionStartedAt => 'Sessie gestart (UTC)';

  @override
  String get logsCsvClass => 'Klas';

  @override
  String get logsCsvStudent => 'Leerling';

  @override
  String get logsCsvStudentId => 'Leerling-ID';

  @override
  String get logsCsvPurpose => 'Doel';

  @override
  String get logsCsvReason => 'Reden';

  @override
  String get logsCsvRequestedBy => 'Gevraagd door';
}
