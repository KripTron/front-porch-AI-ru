import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';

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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('ru'),
  ];

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @settingsSections.
  ///
  /// In en, this message translates to:
  /// **'Settings sections'**
  String get settingsSections;

  /// No description provided for @general.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get general;

  /// No description provided for @applicationSystem.
  ///
  /// In en, this message translates to:
  /// **'Application & System'**
  String get applicationSystem;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @interfaceLanguage.
  ///
  /// In en, this message translates to:
  /// **'Interface language'**
  String get interfaceLanguage;

  /// No description provided for @generatedContentLanguage.
  ///
  /// In en, this message translates to:
  /// **'Generated content language'**
  String get generatedContentLanguage;

  /// No description provided for @speechRecognitionLanguage.
  ///
  /// In en, this message translates to:
  /// **'Speech recognition language'**
  String get speechRecognitionLanguage;

  /// No description provided for @automatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get automatic;

  /// No description provided for @languageSupportPending.
  ///
  /// In en, this message translates to:
  /// **'This choice will apply when language support is available.'**
  String get languageSupportPending;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get saving;

  /// No description provided for @saveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Please try again.'**
  String get saveError;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navImageStudio.
  ///
  /// In en, this message translates to:
  /// **'Image Studio'**
  String get navImageStudio;

  /// No description provided for @navStoop.
  ///
  /// In en, this message translates to:
  /// **'The Stoop'**
  String get navStoop;

  /// No description provided for @navAiCreator.
  ///
  /// In en, this message translates to:
  /// **'AI Character Creator'**
  String get navAiCreator;

  /// No description provided for @navCreateCharacter.
  ///
  /// In en, this message translates to:
  /// **'Create Character'**
  String get navCreateCharacter;

  /// No description provided for @navCreateGroup.
  ///
  /// In en, this message translates to:
  /// **'Create Group Chat'**
  String get navCreateGroup;

  /// No description provided for @navManageModels.
  ///
  /// In en, this message translates to:
  /// **'Manage Models'**
  String get navManageModels;

  /// No description provided for @navUserPersona.
  ///
  /// In en, this message translates to:
  /// **'User Persona'**
  String get navUserPersona;

  /// No description provided for @navWorlds.
  ///
  /// In en, this message translates to:
  /// **'Worlds'**
  String get navWorlds;

  /// No description provided for @navBackups.
  ///
  /// In en, this message translates to:
  /// **'Backups & Restore'**
  String get navBackups;

  /// No description provided for @navDiscord.
  ///
  /// In en, this message translates to:
  /// **'Join the Discord'**
  String get navDiscord;

  /// No description provided for @navCoffee.
  ///
  /// In en, this message translates to:
  /// **'Buy Me a Coffee ☕'**
  String get navCoffee;

  /// No description provided for @navAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get navAccount;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logout;

  /// No description provided for @openMenu.
  ///
  /// In en, this message translates to:
  /// **'Open menu'**
  String get openMenu;

  /// No description provided for @closeMenu.
  ///
  /// In en, this message translates to:
  /// **'Close menu'**
  String get closeMenu;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loading;

  /// No description provided for @groupChats.
  ///
  /// In en, this message translates to:
  /// **'Group chats'**
  String get groupChats;

  /// No description provided for @characters.
  ///
  /// In en, this message translates to:
  /// **'Characters'**
  String get characters;

  /// No description provided for @noCharacters.
  ///
  /// In en, this message translates to:
  /// **'No characters here.'**
  String get noCharacters;

  /// No description provided for @emptyLibraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Get started by creating a new character!'**
  String get emptyLibraryTitle;

  /// No description provided for @createNew.
  ///
  /// In en, this message translates to:
  /// **'Create New'**
  String get createNew;

  /// No description provided for @importCard.
  ///
  /// In en, this message translates to:
  /// **'Import Card'**
  String get importCard;

  /// No description provided for @aiCreate.
  ///
  /// In en, this message translates to:
  /// **'AI Create'**
  String get aiCreate;

  /// No description provided for @bulkImport.
  ///
  /// In en, this message translates to:
  /// **'Bulk Import'**
  String get bulkImport;

  /// No description provided for @importByaf.
  ///
  /// In en, this message translates to:
  /// **'Import BYAF'**
  String get importByaf;

  /// No description provided for @homeView.
  ///
  /// In en, this message translates to:
  /// **'Home view'**
  String get homeView;

  /// No description provided for @chatsView.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get chatsView;

  /// No description provided for @porchStories.
  ///
  /// In en, this message translates to:
  /// **'Porch Stories'**
  String get porchStories;

  /// No description provided for @searchCharacters.
  ///
  /// In en, this message translates to:
  /// **'Search characters…'**
  String get searchCharacters;

  /// No description provided for @searchFolder.
  ///
  /// In en, this message translates to:
  /// **'Search this folder...'**
  String get searchFolder;

  /// No description provided for @searchNameTag.
  ///
  /// In en, this message translates to:
  /// **'Search by name or tag...'**
  String get searchNameTag;

  /// No description provided for @sortCharacters.
  ///
  /// In en, this message translates to:
  /// **'Sort characters'**
  String get sortCharacters;

  /// No description provided for @sortName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get sortName;

  /// No description provided for @sortRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get sortRecent;

  /// No description provided for @sortMostMessages.
  ///
  /// In en, this message translates to:
  /// **'Most messages'**
  String get sortMostMessages;

  /// No description provided for @sortImportDate.
  ///
  /// In en, this message translates to:
  /// **'Import date'**
  String get sortImportDate;

  /// No description provided for @searchScope.
  ///
  /// In en, this message translates to:
  /// **'Search scope'**
  String get searchScope;

  /// No description provided for @whereToSearch.
  ///
  /// In en, this message translates to:
  /// **'Where to search'**
  String get whereToSearch;

  /// No description provided for @scopeThisFolder.
  ///
  /// In en, this message translates to:
  /// **'This folder'**
  String get scopeThisFolder;

  /// No description provided for @scopeSubfolders.
  ///
  /// In en, this message translates to:
  /// **'+ Subfolders'**
  String get scopeSubfolders;

  /// No description provided for @scopeEverywhere.
  ///
  /// In en, this message translates to:
  /// **'Everywhere'**
  String get scopeEverywhere;

  /// No description provided for @scopeTopLevelOnly.
  ///
  /// In en, this message translates to:
  /// **'Top level only'**
  String get scopeTopLevelOnly;

  /// No description provided for @scopeThisFolderOnly.
  ///
  /// In en, this message translates to:
  /// **'This Folder Only'**
  String get scopeThisFolderOnly;

  /// No description provided for @scopeFolderSubfolders.
  ///
  /// In en, this message translates to:
  /// **'Folder & Subfolders'**
  String get scopeFolderSubfolders;

  /// No description provided for @scopeAllCharacters.
  ///
  /// In en, this message translates to:
  /// **'All Characters'**
  String get scopeAllCharacters;

  /// No description provided for @cardSize.
  ///
  /// In en, this message translates to:
  /// **'Card size'**
  String get cardSize;

  /// No description provided for @refreshTooltip.
  ///
  /// In en, this message translates to:
  /// **'Refresh character list (pick up external changes, e.g. Character Card Forge)'**
  String get refreshTooltip;

  /// No description provided for @refreshMenuItem.
  ///
  /// In en, this message translates to:
  /// **'Refresh list'**
  String get refreshMenuItem;

  /// No description provided for @multiSelectTooltip.
  ///
  /// In en, this message translates to:
  /// **'Multi-select characters (for organizing, moving, etc.)'**
  String get multiSelectTooltip;

  /// No description provided for @multiSelectMenuItem.
  ///
  /// In en, this message translates to:
  /// **'Multi-select'**
  String get multiSelectMenuItem;

  /// No description provided for @organizeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Organize into folders'**
  String get organizeTooltip;

  /// No description provided for @organizeMenuItem.
  ///
  /// In en, this message translates to:
  /// **'Organize'**
  String get organizeMenuItem;

  /// No description provided for @newFolderCaps.
  ///
  /// In en, this message translates to:
  /// **'New Folder'**
  String get newFolderCaps;

  /// No description provided for @newSubfolderCaps.
  ///
  /// In en, this message translates to:
  /// **'New Subfolder'**
  String get newSubfolderCaps;

  /// No description provided for @importTooltip.
  ///
  /// In en, this message translates to:
  /// **'Import or discover characters'**
  String get importTooltip;

  /// No description provided for @importMenuCards.
  ///
  /// In en, this message translates to:
  /// **'Import Cards'**
  String get importMenuCards;

  /// No description provided for @importMenuFolder.
  ///
  /// In en, this message translates to:
  /// **'Import Folder'**
  String get importMenuFolder;

  /// No description provided for @importMenuByaf.
  ///
  /// In en, this message translates to:
  /// **'Import Backyard AI (.byaf)'**
  String get importMenuByaf;

  /// No description provided for @importMenuPorch.
  ///
  /// In en, this message translates to:
  /// **'Import .porch / .porchpack'**
  String get importMenuPorch;

  /// No description provided for @moreLibraryActions.
  ///
  /// In en, this message translates to:
  /// **'More library actions'**
  String get moreLibraryActions;

  /// No description provided for @importBusy.
  ///
  /// In en, this message translates to:
  /// **'Importing…'**
  String get importBusy;

  /// No description provided for @importButton.
  ///
  /// In en, this message translates to:
  /// **'⬆ Import ▾'**
  String get importButton;

  /// No description provided for @exportBusy.
  ///
  /// In en, this message translates to:
  /// **'Exporting…'**
  String get exportBusy;

  /// No description provided for @exportButton.
  ///
  /// In en, this message translates to:
  /// **'⬇ Export'**
  String get exportButton;

  /// No description provided for @cancelSelection.
  ///
  /// In en, this message translates to:
  /// **'Cancel selection'**
  String get cancelSelection;

  /// No description provided for @selectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other {{count} selected}}'**
  String selectedCount(num count);

  /// No description provided for @hiddenSelected.
  ///
  /// In en, this message translates to:
  /// **' ({count} hidden)'**
  String hiddenSelected(Object count);

  /// No description provided for @selectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get selectAll;

  /// No description provided for @selectNone.
  ///
  /// In en, this message translates to:
  /// **'Select none'**
  String get selectNone;

  /// No description provided for @moveButton.
  ///
  /// In en, this message translates to:
  /// **'📁 Move to folder'**
  String get moveButton;

  /// No description provided for @deleteButton.
  ///
  /// In en, this message translates to:
  /// **'🗑 Delete'**
  String get deleteButton;

  /// No description provided for @moreActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get moreActions;

  /// No description provided for @countCharacters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {{count} character} other {{count} characters}}'**
  String countCharacters(num count);

  /// No description provided for @countGroups.
  ///
  /// In en, this message translates to:
  /// **'· {count, plural, one {{count} group} other {{count} groups}}'**
  String countGroups(num count);

  /// No description provided for @countMembers.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {{count} member} other {{count} members}}'**
  String countMembers(num count);

  /// No description provided for @guest.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get guest;

  /// No description provided for @turnRandom.
  ///
  /// In en, this message translates to:
  /// **'Random'**
  String get turnRandom;

  /// No description provided for @turnRoundRobin.
  ///
  /// In en, this message translates to:
  /// **'Round Robin'**
  String get turnRoundRobin;

  /// No description provided for @menuStartNewChat.
  ///
  /// In en, this message translates to:
  /// **'Start New Chat'**
  String get menuStartNewChat;

  /// No description provided for @menuManageChats.
  ///
  /// In en, this message translates to:
  /// **'Manage Chats'**
  String get menuManageChats;

  /// No description provided for @menuEditCharacter.
  ///
  /// In en, this message translates to:
  /// **'Edit Character'**
  String get menuEditCharacter;

  /// No description provided for @menuAiEnhance.
  ///
  /// In en, this message translates to:
  /// **'AI Enhance'**
  String get menuAiEnhance;

  /// No description provided for @menuAvatarGallery.
  ///
  /// In en, this message translates to:
  /// **'Avatar Gallery'**
  String get menuAvatarGallery;

  /// No description provided for @menuDuplicateCharacter.
  ///
  /// In en, this message translates to:
  /// **'Duplicate Character'**
  String get menuDuplicateCharacter;

  /// No description provided for @menuUseAsPersona.
  ///
  /// In en, this message translates to:
  /// **'Use as Persona'**
  String get menuUseAsPersona;

  /// No description provided for @menuExportPng.
  ///
  /// In en, this message translates to:
  /// **'Export PNG'**
  String get menuExportPng;

  /// No description provided for @menuExportJson.
  ///
  /// In en, this message translates to:
  /// **'Export JSON'**
  String get menuExportJson;

  /// No description provided for @menuMoveFolderEllipsis.
  ///
  /// In en, this message translates to:
  /// **'Move to Folder…'**
  String get menuMoveFolderEllipsis;

  /// No description provided for @menuMoveFolder.
  ///
  /// In en, this message translates to:
  /// **'Move to Folder'**
  String get menuMoveFolder;

  /// No description provided for @menuRemoveFromFolder.
  ///
  /// In en, this message translates to:
  /// **'Remove from Folder'**
  String get menuRemoveFromFolder;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @menuEditGroup.
  ///
  /// In en, this message translates to:
  /// **'Edit Group'**
  String get menuEditGroup;

  /// No description provided for @menuDuplicateGroup.
  ///
  /// In en, this message translates to:
  /// **'Duplicate Group'**
  String get menuDuplicateGroup;

  /// No description provided for @menuExtract.
  ///
  /// In en, this message translates to:
  /// **'Extract Characters'**
  String get menuExtract;

  /// No description provided for @menuRenameFolder.
  ///
  /// In en, this message translates to:
  /// **'Rename Folder'**
  String get menuRenameFolder;

  /// No description provided for @menuDeleteFolderEllipsis.
  ///
  /// In en, this message translates to:
  /// **'Delete Folder…'**
  String get menuDeleteFolderEllipsis;

  /// No description provided for @folderActionsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Folder actions (rename, delete)'**
  String get folderActionsTooltip;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @rename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get rename;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @newFolderTitle.
  ///
  /// In en, this message translates to:
  /// **'New folder'**
  String get newFolderTitle;

  /// No description provided for @newSubfolderTitle.
  ///
  /// In en, this message translates to:
  /// **'New subfolder'**
  String get newSubfolderTitle;

  /// No description provided for @newSubfolderIn.
  ///
  /// In en, this message translates to:
  /// **'New subfolder in \"{folder}\"'**
  String newSubfolderIn(Object folder);

  /// No description provided for @renameFolderTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename folder'**
  String get renameFolderTitle;

  /// No description provided for @deleteFolderChoiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Folder'**
  String get deleteFolderChoiceTitle;

  /// No description provided for @deleteFolderOnly.
  ///
  /// In en, this message translates to:
  /// **'Delete Folder Only'**
  String get deleteFolderOnly;

  /// No description provided for @deleteFolderPlusChars.
  ///
  /// In en, this message translates to:
  /// **'Delete Folder + Characters…'**
  String get deleteFolderPlusChars;

  /// No description provided for @deleteFolderTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete folder'**
  String get deleteFolderTitle;

  /// No description provided for @deleteFolderMessage.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"? Subfolders are also removed and the characters and groups inside move back to the root (the characters and groups themselves are kept).'**
  String deleteFolderMessage(Object name);

  /// No description provided for @deleteFolderDeepTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete folder + characters'**
  String get deleteFolderDeepTitle;

  /// No description provided for @deleteFolderDeepMessage.
  ///
  /// In en, this message translates to:
  /// **'This will PERMANENTLY delete the folder \"{name}\", its subfolders, and EVERY character inside them — cards, images, and chat histories. Group chats inside are kept and move back to the root. There is no undo and no recycle bin.'**
  String deleteFolderDeepMessage(Object name);

  /// No description provided for @desktopDeleteFolderDeepMessage.
  ///
  /// In en, this message translates to:
  /// **'This will PERMANENTLY delete the folder \"{name}\"{hasSubfolders, select, true {, its subfolders,} false {} other {}} and ALL {count, plural, one {{count} character} other {{count} characters}} inside — their cards, image files, chat histories, and any linked worlds. There is no undo and no recycle bin.'**
  String desktopDeleteFolderDeepMessage(
    num count,
    String hasSubfolders,
    Object name,
  );

  /// No description provided for @deleteEverything.
  ///
  /// In en, this message translates to:
  /// **'Delete everything'**
  String get deleteEverything;

  /// No description provided for @deleteSelectedTitle.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, items {{count, plural, one {Delete {count} item} other {Delete {count} items}}} characters {{count, plural, one {Delete {count} character} other {Delete {count} characters}}} other {}}'**
  String deleteSelectedTitle(num count, String kind);

  /// No description provided for @deleteSelectedMessage.
  ///
  /// In en, this message translates to:
  /// **'This will PERMANENTLY delete the {count, plural, one {{count} selected item} other {{count} selected items}} — character cards, images, chat histories, and group chats (deleting a group keeps its member characters). There is no undo and no recycle bin.'**
  String deleteSelectedMessage(num count);

  /// No description provided for @deleteSelectedConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete {count}'**
  String deleteSelectedConfirm(Object count);

  /// No description provided for @deleteCharTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete character'**
  String get deleteCharTitle;

  /// No description provided for @deleteCharTitleCaps.
  ///
  /// In en, this message translates to:
  /// **'Delete Character'**
  String get deleteCharTitleCaps;

  /// No description provided for @deleteCharMessage.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete \"{name}\" and its card, image and chat history? This cannot be undone.'**
  String deleteCharMessage(Object name);

  /// No description provided for @deleteGroupTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete group'**
  String get deleteGroupTitle;

  /// No description provided for @deleteGroupTitleCaps.
  ///
  /// In en, this message translates to:
  /// **'Delete Group'**
  String get deleteGroupTitleCaps;

  /// No description provided for @deleteGroupMessage.
  ///
  /// In en, this message translates to:
  /// **'Delete group \"{name}\"? This removes the group and its chats (the member characters are not deleted).'**
  String deleteGroupMessage(Object name);

  /// No description provided for @extractTitle.
  ///
  /// In en, this message translates to:
  /// **'Extract characters'**
  String get extractTitle;

  /// No description provided for @extractMessage.
  ///
  /// In en, this message translates to:
  /// **'Copy every member of \"{name}\" into your library as independent characters?'**
  String extractMessage(Object name);

  /// No description provided for @extractConfirm.
  ///
  /// In en, this message translates to:
  /// **'Extract'**
  String get extractConfirm;

  /// No description provided for @collisionTitle.
  ///
  /// In en, this message translates to:
  /// **'Character already exists'**
  String get collisionTitle;

  /// No description provided for @collisionMulti.
  ///
  /// In en, this message translates to:
  /// **'You already have {count, plural, one {{count} character} other {{count} characters}} named \"{name}\". Keep both (add another), or replace one — replacing keeps that card\'s chat history.'**
  String collisionMulti(num count, Object name);

  /// No description provided for @collisionSingle.
  ///
  /// In en, this message translates to:
  /// **'You already have a character named \"{name}\". Keep both (add another copy), or replace the existing card and keep its chat history.'**
  String collisionSingle(Object name);

  /// No description provided for @keepBoth.
  ///
  /// In en, this message translates to:
  /// **'Keep both'**
  String get keepBoth;

  /// No description provided for @replaceExisting.
  ///
  /// In en, this message translates to:
  /// **'Replace existing'**
  String get replaceExisting;

  /// No description provided for @typeConfirmLabel.
  ///
  /// In en, this message translates to:
  /// **'Type {keyword} to confirm:'**
  String typeConfirmLabel(Object keyword);

  /// No description provided for @deleteKeyword.
  ///
  /// In en, this message translates to:
  /// **'DELETE'**
  String get deleteKeyword;

  /// No description provided for @personaPickTitle.
  ///
  /// In en, this message translates to:
  /// **'Start a new chat with {subject} as…'**
  String personaPickTitle(Object subject);

  /// No description provided for @badgeRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get badgeRecommended;

  /// No description provided for @badgeDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get badgeDefault;

  /// No description provided for @noPersonas.
  ///
  /// In en, this message translates to:
  /// **'No personas yet — your default will be used.'**
  String get noPersonas;

  /// No description provided for @moveDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Move to folder'**
  String get moveDialogTitle;

  /// No description provided for @moveNoFolderRoot.
  ///
  /// In en, this message translates to:
  /// **'No folder (root)'**
  String get moveNoFolderRoot;

  /// No description provided for @moveDialogHome.
  ///
  /// In en, this message translates to:
  /// **'Home (no folder)'**
  String get moveDialogHome;

  /// No description provided for @moveRootSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Move back out to the library top level'**
  String get moveRootSubtitle;

  /// No description provided for @noFoldersYet.
  ///
  /// In en, this message translates to:
  /// **'No folders yet. Create one first.'**
  String get noFoldersYet;

  /// No description provided for @noFoldersCreateBelow.
  ///
  /// In en, this message translates to:
  /// **'No folders yet. Create one below.'**
  String get noFoldersCreateBelow;

  /// No description provided for @personaNotice.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" is now a persona. Pick it under your personas to play as it.'**
  String personaNotice(Object name);

  /// No description provided for @moveCharTitle.
  ///
  /// In en, this message translates to:
  /// **'Move \"{name}\" to folder'**
  String moveCharTitle(Object name);

  /// No description provided for @charDuplicated.
  ///
  /// In en, this message translates to:
  /// **'Character duplicated successfully.'**
  String get charDuplicated;

  /// No description provided for @groupDuplicated.
  ///
  /// In en, this message translates to:
  /// **'Group duplicated successfully.'**
  String get groupDuplicated;

  /// No description provided for @duplicateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to duplicate: {error}'**
  String duplicateFailed(Object error);

  /// No description provided for @importSuccess.
  ///
  /// In en, this message translates to:
  /// **'Character imported successfully!'**
  String get importSuccess;

  /// No description provided for @importFailed.
  ///
  /// In en, this message translates to:
  /// **'Import failed: {error}'**
  String importFailed(Object error);

  /// No description provided for @importedByaf.
  ///
  /// In en, this message translates to:
  /// **'Imported \"{name}\" from Backyard AI{note}!'**
  String importedByaf(Object name, Object note);

  /// No description provided for @importedChatNote.
  ///
  /// In en, this message translates to:
  /// **'{branch, select, none {} one { with {messages} chat messages} many { with {chats} chats ({messages} messages)} other {}}'**
  String importedChatNote(String branch, Object chats, Object messages);

  /// No description provided for @byafFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to import .byaf: {error}'**
  String byafFailed(Object error);

  /// No description provided for @importByafTitle.
  ///
  /// In en, this message translates to:
  /// **'Import Backyard AI'**
  String get importByafTitle;

  /// No description provided for @importDropped.
  ///
  /// In en, this message translates to:
  /// **'Import dropped files'**
  String get importDropped;

  /// No description provided for @importByafChars.
  ///
  /// In en, this message translates to:
  /// **'Import {count, plural, other {{count} Backyard AI characters}}?'**
  String importByafChars(num count);

  /// No description provided for @importCount.
  ///
  /// In en, this message translates to:
  /// **'Import {count}'**
  String importCount(Object count);

  /// No description provided for @alsoImportHistory.
  ///
  /// In en, this message translates to:
  /// **'Also import chat history'**
  String get alsoImportHistory;

  /// No description provided for @applyByafSettings.
  ///
  /// In en, this message translates to:
  /// **'Apply Backyard model settings'**
  String get applyByafSettings;

  /// No description provided for @importFromFolder.
  ///
  /// In en, this message translates to:
  /// **'Import from folder'**
  String get importFromFolder;

  /// No description provided for @folderContains.
  ///
  /// In en, this message translates to:
  /// **'This folder contains:'**
  String get folderContains;

  /// No description provided for @openChatFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open chat: {error}'**
  String openChatFailed(Object error);

  /// No description provided for @personaCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not create the persona: {error}'**
  String personaCreateFailed(Object error);

  /// No description provided for @exportedTo.
  ///
  /// In en, this message translates to:
  /// **'Exported to {file}'**
  String exportedTo(Object file);

  /// No description provided for @exportFailed.
  ///
  /// In en, this message translates to:
  /// **'Export failed: {error}'**
  String exportFailed(Object error);

  /// No description provided for @groupImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Group import failed — no members could be created.'**
  String get groupImportFailed;

  /// No description provided for @noCharsInGroup.
  ///
  /// In en, this message translates to:
  /// **'No characters found in this group.'**
  String get noCharsInGroup;

  /// No description provided for @emptyGroupExport.
  ///
  /// In en, this message translates to:
  /// **'Cannot export empty group'**
  String get emptyGroupExport;

  /// No description provided for @groupCardExported.
  ///
  /// In en, this message translates to:
  /// **'Group card exported to {file}'**
  String groupCardExported(Object file);

  /// No description provided for @groupExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Group export failed: {error}'**
  String groupExportFailed(Object error);

  /// No description provided for @deleteBulkTitle.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, characters {{count, plural, one {Delete {count} Character} other {Delete {count} Characters}}} groups {{count, plural, one {Delete {count} Group} other {Delete {count} Groups}}} items {{count, plural, one {Delete {count} Item} other {Delete {count} Items}}} other {}}?'**
  String deleteBulkTitle(num count, String kind);

  /// No description provided for @deleteBulkMessage.
  ///
  /// In en, this message translates to:
  /// **'This will PERMANENTLY delete the {count, plural, one {{count} selected item} other {{count} selected items}}{hasHidden, select, true { ({hidden} of them hidden by your search or folder)} false {} other {}} — character cards, image files, chat histories, any linked worlds, and group chats (a deleted group does NOT delete its member characters, but its chats are gone). There is no undo and no recycle bin.'**
  String deleteBulkMessage(num count, String hasHidden, Object hidden);

  /// No description provided for @deletingProgress.
  ///
  /// In en, this message translates to:
  /// **'Deleting… {done} of {total}'**
  String deletingProgress(Object done, Object total);

  /// No description provided for @deletedItems.
  ///
  /// In en, this message translates to:
  /// **'Deleted {count, plural, one {{count} item} other {{count} items}}.'**
  String deletedItems(num count);

  /// No description provided for @extractedIndividuals.
  ///
  /// In en, this message translates to:
  /// **'Extracted {count, plural, one {{count} character as an individual} other {{count} characters as individuals}}.'**
  String extractedIndividuals(num count);

  /// No description provided for @startNewChatPlus.
  ///
  /// In en, this message translates to:
  /// **'+ Start new chat'**
  String get startNewChatPlus;

  /// No description provided for @noPastChats.
  ///
  /// In en, this message translates to:
  /// **'No previous chats found.'**
  String get noPastChats;

  /// No description provided for @sessionMsgs.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other {{count} msgs}}'**
  String sessionMsgs(num count);

  /// No description provided for @deleteChatTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete chat'**
  String get deleteChatTooltip;

  /// No description provided for @deleteChatTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Chat?'**
  String get deleteChatTitle;

  /// No description provided for @deleteChatMessage.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete this chat and all its messages.\n\n\"{preview}\"'**
  String deleteChatMessage(Object preview);

  /// No description provided for @editSessionTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit name & description'**
  String get editSessionTooltip;

  /// No description provided for @editSessionTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Chat Session'**
  String get editSessionTitle;

  /// No description provided for @installHintTitle.
  ///
  /// In en, this message translates to:
  /// **'Install Front Porch'**
  String get installHintTitle;

  /// No description provided for @installHintBody.
  ///
  /// In en, this message translates to:
  /// **'Add it to your home screen for a full-screen, app-like experience.'**
  String get installHintBody;

  /// No description provided for @installBtn.
  ///
  /// In en, this message translates to:
  /// **'Install'**
  String get installBtn;

  /// No description provided for @dismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismiss;

  /// No description provided for @loadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load characters'**
  String get loadFailed;

  /// No description provided for @openChatFailedHook.
  ///
  /// In en, this message translates to:
  /// **'Could not open chat'**
  String get openChatFailedHook;

  /// No description provided for @openGroupFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open group'**
  String get openGroupFailed;

  /// No description provided for @startChatFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not start the chat'**
  String get startChatFailed;

  /// No description provided for @createFolderFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not create folder'**
  String get createFolderFailed;

  /// No description provided for @renameFolderFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not rename folder'**
  String get renameFolderFailed;

  /// No description provided for @deleteFolderFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete folder'**
  String get deleteFolderFailed;

  /// No description provided for @duplicateFailedHook.
  ///
  /// In en, this message translates to:
  /// **'Could not duplicate'**
  String get duplicateFailedHook;

  /// No description provided for @deleteFailedHook.
  ///
  /// In en, this message translates to:
  /// **'Could not delete'**
  String get deleteFailedHook;

  /// No description provided for @moveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not move'**
  String get moveFailed;

  /// No description provided for @deleteSelectionFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete selection'**
  String get deleteSelectionFailed;

  /// No description provided for @extractFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not extract characters'**
  String get extractFailed;

  /// No description provided for @extractedCount.
  ///
  /// In en, this message translates to:
  /// **'Extracted {count, plural, one {{count} character} other {{count} characters}} into your library.'**
  String extractedCount(num count);

  /// No description provided for @importChatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Import these {count, plural, one {{count} Backyard chat} other {{count} Backyard chats}} as…'**
  String importChatsTitle(num count);

  /// No description provided for @importSummary.
  ///
  /// In en, this message translates to:
  /// **'Imported {ok}, failed {failed}. PNG (V2), .json and .byaf are supported.'**
  String importSummary(Object failed, Object ok);

  /// No description provided for @noImportableCards.
  ///
  /// In en, this message translates to:
  /// **'No PNG (V2), .json or .byaf cards found to import.'**
  String get noImportableCards;

  /// No description provided for @porchAndMore.
  ///
  /// In en, this message translates to:
  /// **' and {count} more'**
  String porchAndMore(Object count);

  /// No description provided for @exportNotice.
  ///
  /// In en, this message translates to:
  /// **'Saved {count, plural, one {{count} character} other {{count} characters}} to {file}.{hasGroups, select, true { Groups were left out.} false {} other {}}'**
  String exportNotice(num count, Object file, String hasGroups);

  /// No description provided for @importNotice.
  ///
  /// In en, this message translates to:
  /// **'Imported {count, plural, one {{count} character} other {{count} characters}}{hasChats, select, true { with {chats, plural, one {{count} chat} other {{count} chats}}} false {} other {}}.'**
  String importNotice(num chats, num count, String hasChats);

  /// No description provided for @skippedNotice.
  ///
  /// In en, this message translates to:
  /// **'Skipped {count} you already have: {names}.'**
  String skippedNotice(Object count, Object names);

  /// No description provided for @noCharsInFiles.
  ///
  /// In en, this message translates to:
  /// **'Those files held no characters.'**
  String get noCharsInFiles;

  /// No description provided for @exportIncomplete.
  ///
  /// In en, this message translates to:
  /// **'The export didn’t finish. Try again.'**
  String get exportIncomplete;

  /// No description provided for @porchImportFailed.
  ///
  /// In en, this message translates to:
  /// **'“{name}” couldn’t be imported. Try again.'**
  String porchImportFailed(Object name);

  /// No description provided for @sessionExpiredSend.
  ///
  /// In en, this message translates to:
  /// **'Your web session has expired. Sign in again on this device, then tap Try again.'**
  String get sessionExpiredSend;

  /// No description provided for @appProblemRetry.
  ///
  /// In en, this message translates to:
  /// **'Front Porch AI ran into a problem on your computer ({error}). Check it is still running, then tap Try again.'**
  String appProblemRetry(Object error);

  /// No description provided for @messageRejected.
  ///
  /// In en, this message translates to:
  /// **'Front Porch AI would not accept that message: {error}'**
  String messageRejected(Object error);

  /// No description provided for @unreachable.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach Front Porch AI. Check the app is still open on your computer and that this device is still on the same network, then tap Try again.'**
  String get unreachable;

  /// No description provided for @sessionEnded.
  ///
  /// In en, this message translates to:
  /// **'Your web session has ended. Please sign in again.'**
  String get sessionEnded;

  /// No description provided for @chatOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Front Porch AI could not open this chat: {error}'**
  String chatOpenFailed(Object error);

  /// No description provided for @actionFailedLead.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t {what}.'**
  String actionFailedLead(Object what);

  /// No description provided for @actionSessionSuffix.
  ///
  /// In en, this message translates to:
  /// **'Your web session has expired — sign in again on this device.'**
  String get actionSessionSuffix;

  /// No description provided for @actionServerSuffix.
  ///
  /// In en, this message translates to:
  /// **'Front Porch AI ran into a problem on your computer ({error}). Check it is still running, then try again.'**
  String actionServerSuffix(Object error);

  /// No description provided for @actionNoAnswerSuffix.
  ///
  /// In en, this message translates to:
  /// **'Front Porch AI didn\'t answer — check the app is still open on your computer and this device is on the same network, then try again.'**
  String get actionNoAnswerSuffix;

  /// No description provided for @whatRegenerate.
  ///
  /// In en, this message translates to:
  /// **'regenerate that reply'**
  String get whatRegenerate;

  /// No description provided for @whatContinue.
  ///
  /// In en, this message translates to:
  /// **'continue that reply'**
  String get whatContinue;

  /// No description provided for @whatDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'delete that message'**
  String get whatDeleteMessage;

  /// No description provided for @whatSwipe.
  ///
  /// In en, this message translates to:
  /// **'swipe that reply'**
  String get whatSwipe;

  /// No description provided for @whatSaveEdit.
  ///
  /// In en, this message translates to:
  /// **'save your edit'**
  String get whatSaveEdit;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stop;

  /// No description provided for @stopGeneration.
  ///
  /// In en, this message translates to:
  /// **'Stop Generation'**
  String get stopGeneration;

  /// No description provided for @sendMessageTooltip.
  ///
  /// In en, this message translates to:
  /// **'Send message'**
  String get sendMessageTooltip;

  /// No description provided for @sendDirectorTooltip.
  ///
  /// In en, this message translates to:
  /// **'Send director note'**
  String get sendDirectorTooltip;

  /// No description provided for @noApiConnection.
  ///
  /// In en, this message translates to:
  /// **'No API connection'**
  String get noApiConnection;

  /// No description provided for @placeholderMessage.
  ///
  /// In en, this message translates to:
  /// **'Message…'**
  String get placeholderMessage;

  /// No description provided for @placeholderDirect.
  ///
  /// In en, this message translates to:
  /// **'Direct the scene…'**
  String get placeholderDirect;

  /// No description provided for @desktopHintType.
  ///
  /// In en, this message translates to:
  /// **'Type a message...'**
  String get desktopHintType;

  /// No description provided for @desktopHintDirect.
  ///
  /// In en, this message translates to:
  /// **'Direct the scene...'**
  String get desktopHintDirect;

  /// No description provided for @regenerate.
  ///
  /// In en, this message translates to:
  /// **'Regenerate'**
  String get regenerate;

  /// No description provided for @desktopContinueGeneration.
  ///
  /// In en, this message translates to:
  /// **'Continue generation'**
  String get desktopContinueGeneration;

  /// No description provided for @generateReply.
  ///
  /// In en, this message translates to:
  /// **'Generate reply'**
  String get generateReply;

  /// No description provided for @generateReplyTooltip.
  ///
  /// In en, this message translates to:
  /// **'Generate reply ({shortcut})'**
  String generateReplyTooltip(Object shortcut);

  /// No description provided for @regenMainTooltip.
  ///
  /// In en, this message translates to:
  /// **'Regenerate main character (removes the NPC’s reply)'**
  String get regenMainTooltip;

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @nextGreet.
  ///
  /// In en, this message translates to:
  /// **'Next greet'**
  String get nextGreet;

  /// No description provided for @nextSwipe.
  ///
  /// In en, this message translates to:
  /// **'Next / new swipe'**
  String get nextSwipe;

  /// No description provided for @selectGreet.
  ///
  /// In en, this message translates to:
  /// **'Select greet'**
  String get selectGreet;

  /// No description provided for @selectVariant.
  ///
  /// In en, this message translates to:
  /// **'Select variant'**
  String get selectVariant;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @editMessageTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit message'**
  String get editMessageTooltip;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @toggleSidebar.
  ///
  /// In en, this message translates to:
  /// **'Toggle sidebar'**
  String get toggleSidebar;

  /// No description provided for @chatTitleFallback.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get chatTitleFallback;

  /// No description provided for @noCharacterSelected.
  ///
  /// In en, this message translates to:
  /// **'No character selected.'**
  String get noCharacterSelected;

  /// No description provided for @chooseCharacter.
  ///
  /// In en, this message translates to:
  /// **'Choose a character'**
  String get chooseCharacter;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @sending.
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get sending;

  /// No description provided for @stillNotSent.
  ///
  /// In en, this message translates to:
  /// **'Still here, not sent: “{text}”'**
  String stillNotSent(Object text);

  /// No description provided for @deleteMessageTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Message'**
  String get deleteMessageTitle;

  /// No description provided for @deleteMessageConfirm.
  ///
  /// In en, this message translates to:
  /// **'This can\'t be undone. Are you sure you want to delete this message?'**
  String get deleteMessageConfirm;

  /// No description provided for @regenNote.
  ///
  /// In en, this message translates to:
  /// **'Optional note for this swipe. Leave blank to just try again.'**
  String get regenNote;

  /// No description provided for @regenPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'why this take was wrong — optional'**
  String get regenPlaceholder;

  /// No description provided for @regenLookup.
  ///
  /// In en, this message translates to:
  /// **'Look this up'**
  String get regenLookup;

  /// No description provided for @whereToLook.
  ///
  /// In en, this message translates to:
  /// **'Where to look'**
  String get whereToLook;

  /// No description provided for @lookupPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'the exact words to look up — optional'**
  String get lookupPlaceholder;

  /// No description provided for @webChip.
  ///
  /// In en, this message translates to:
  /// **'Web'**
  String get webChip;

  /// No description provided for @wikiChip.
  ///
  /// In en, this message translates to:
  /// **'Wiki'**
  String get wikiChip;

  /// No description provided for @discardUnsaved.
  ///
  /// In en, this message translates to:
  /// **'Discard unsaved changes?'**
  String get discardUnsaved;

  /// No description provided for @editMessageTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Message'**
  String get editMessageTitle;

  /// No description provided for @thinkingToggle.
  ///
  /// In en, this message translates to:
  /// **'💭 Thinking'**
  String get thinkingToggle;

  /// No description provided for @editReasoningLabel.
  ///
  /// In en, this message translates to:
  /// **'Edit model reasoning (no tags needed)'**
  String get editReasoningLabel;

  /// No description provided for @reasoningPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Model reasoning / chain-of-thought…'**
  String get reasoningPlaceholder;

  /// No description provided for @messageLabel.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get messageLabel;

  /// No description provided for @messagePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Message text…  \"dialogue\" and *actions* are highlighted'**
  String get messagePlaceholder;

  /// No description provided for @charCountShort.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other {{count} chars}}'**
  String charCountShort(num count);

  /// No description provided for @charCountLong.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other {{count} characters}}'**
  String charCountLong(num count);

  /// No description provided for @unsavedSuffix.
  ///
  /// In en, this message translates to:
  /// **' · Unsaved'**
  String get unsavedSuffix;

  /// No description provided for @editFooter.
  ///
  /// In en, this message translates to:
  /// **'Esc cancel · ⌘/Ctrl+Enter save'**
  String get editFooter;

  /// No description provided for @deleteGroupFailedHook.
  ///
  /// In en, this message translates to:
  /// **'Could not delete group'**
  String get deleteGroupFailedHook;

  /// No description provided for @desktopDeleteDeepTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\" & {count, plural, other {{count} Characters}}?'**
  String desktopDeleteDeepTitle(num count, Object name);

  /// No description provided for @updateAvailableTooltip.
  ///
  /// In en, this message translates to:
  /// **'Update available!'**
  String get updateAvailableTooltip;

  /// No description provided for @dropToMoveHere.
  ///
  /// In en, this message translates to:
  /// **'Drop to move {count} here'**
  String dropToMoveHere(Object count);

  /// No description provided for @sessionNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Session Name'**
  String get sessionNameLabel;

  /// No description provided for @sessionNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. \"Adventure in the forest\"'**
  String get sessionNameHint;

  /// No description provided for @sessionDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get sessionDescriptionLabel;

  /// No description provided for @sessionDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Optional — appears under the timestamp'**
  String get sessionDescriptionHint;

  /// No description provided for @continueChatTitle.
  ///
  /// In en, this message translates to:
  /// **'Continue a chat with {name}?'**
  String continueChatTitle(Object name);

  /// No description provided for @badgeTotal.
  ///
  /// In en, this message translates to:
  /// **'{count} total'**
  String badgeTotal(Object count);

  /// No description provided for @badgeUser.
  ///
  /// In en, this message translates to:
  /// **'{count} user'**
  String badgeUser(Object count);

  /// No description provided for @noCardsInFolder.
  ///
  /// In en, this message translates to:
  /// **'No character cards (.png) or Backyard AI files (.byaf) found in the selected folder.'**
  String get noCardsInFolder;

  /// No description provided for @bulkImportPartial.
  ///
  /// In en, this message translates to:
  /// **'Imported {imported, plural, one {{imported} character} other {{imported} characters}} ({failed} failed)'**
  String bulkImportPartial(Object failed, num imported);

  /// No description provided for @bulkImportDone.
  ///
  /// In en, this message translates to:
  /// **'Imported {imported, plural, one {{imported} character} other {{imported} characters}} successfully!'**
  String bulkImportDone(num imported);

  /// No description provided for @startingImport.
  ///
  /// In en, this message translates to:
  /// **'Starting import...'**
  String get startingImport;

  /// No description provided for @importingProgress.
  ///
  /// In en, this message translates to:
  /// **'Importing {current} of {total}...'**
  String importingProgress(Object current, Object total);

  /// No description provided for @statImported.
  ///
  /// In en, this message translates to:
  /// **'{count} imported'**
  String statImported(Object count);

  /// No description provided for @cancelling.
  ///
  /// In en, this message translates to:
  /// **'Cancelling...'**
  String get cancelling;

  /// No description provided for @deleteCharBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{name}\"?\n\nThis will permanently remove the character card and its image file. This action cannot be undone.'**
  String deleteCharBody(Object name);

  /// No description provided for @characterDeleted.
  ///
  /// In en, this message translates to:
  /// **'{name} has been deleted.'**
  String characterDeleted(Object name);

  /// No description provided for @deleteGroupBody.
  ///
  /// In en, this message translates to:
  /// **'Delete group \"{name}\"?\n\nThe characters themselves will NOT be deleted.'**
  String deleteGroupBody(Object name);

  /// No description provided for @folderNameHint.
  ///
  /// In en, this message translates to:
  /// **'Folder name...'**
  String get folderNameHint;

  /// No description provided for @deleteFolderDeepBody.
  ///
  /// In en, this message translates to:
  /// **'This will PERMANENTLY delete the folder \"{name}\"{hasSubfolders, select, true {, its subfolders,} false {} other {}} and ALL {count, plural, one {{count} character} other {{count} characters}} inside — their cards, image files, chat histories, and any linked worlds. There is no undo and no recycle bin.'**
  String deleteFolderDeepBody(num count, String hasSubfolders, Object name);

  /// No description provided for @byafBatchNote.
  ///
  /// In en, this message translates to:
  /// **'Each .byaf will be imported as a character card. (No per-file preview is shown for batch imports.)'**
  String get byafBatchNote;

  /// No description provided for @byafSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Each import uses its archive\'s sampler values (temperature, min-p, …) for the imported chat'**
  String get byafSettingsSubtitle;

  /// No description provided for @folderImportPngCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {{count} character card (V2 PNG)} other {{count} character cards (V2 PNG)}}'**
  String folderImportPngCount(num count);

  /// No description provided for @folderImportByafCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {{count} Backyard AI file (.byaf)} other {{count} Backyard AI files (.byaf)}}'**
  String folderImportByafCount(num count);

  /// No description provided for @alsoImportHistoryTheirs.
  ///
  /// In en, this message translates to:
  /// **'also import their chat history'**
  String get alsoImportHistoryTheirs;

  /// No description provided for @applySettingsTheirs.
  ///
  /// In en, this message translates to:
  /// **'apply their Backyard model settings'**
  String get applySettingsTheirs;

  /// No description provided for @folderItemCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {{count} item} other {{count} items}}'**
  String folderItemCount(num count);

  /// No description provided for @folderNameHintPlain.
  ///
  /// In en, this message translates to:
  /// **'Folder name'**
  String get folderNameHintPlain;

  /// No description provided for @movedOutOfFolder.
  ///
  /// In en, this message translates to:
  /// **'Moved {count, plural, one {{count} item} other {{count} items}} out of the folder'**
  String movedOutOfFolder(num count);

  /// No description provided for @movedToFolder.
  ///
  /// In en, this message translates to:
  /// **'Moved {count, plural, one {{count} item} other {{count} items}} to folder'**
  String movedToFolder(num count);

  /// No description provided for @moveSelectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Move {kind, select, characters {{count, plural, one {{count} character} other {{count} characters}}} groups {{count, plural, one {{count} group} other {{count} groups}}} items {{count} items} other {}} to folder{hasHidden, select, true { ({hidden} hidden)} false {} other {}}}'**
  String moveSelectionTitle(
    num count,
    String hasHidden,
    Object hidden,
    String kind,
  );

  /// No description provided for @personaCreated.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" is now a persona. Pick it in Personas to play as it.'**
  String personaCreated(Object name);

  /// No description provided for @nothingToExport.
  ///
  /// In en, this message translates to:
  /// **'Nothing to export'**
  String get nothingToExport;

  /// No description provided for @pickAtLeastOne.
  ///
  /// In en, this message translates to:
  /// **'Pick at least one character. Groups can’t be exported to a .porch file yet.'**
  String get pickAtLeastOne;

  /// No description provided for @exportingCharacters.
  ///
  /// In en, this message translates to:
  /// **'Exporting characters'**
  String get exportingCharacters;

  /// No description provided for @exportFailedWords.
  ///
  /// In en, this message translates to:
  /// **'The export didn’t finish. Try again; if it keeps failing, export fewer characters at a time.'**
  String get exportFailedWords;

  /// No description provided for @saveCharactersDlg.
  ///
  /// In en, this message translates to:
  /// **'Save characters'**
  String get saveCharactersDlg;

  /// No description provided for @importPorchDlg.
  ///
  /// In en, this message translates to:
  /// **'Import Front Porch characters'**
  String get importPorchDlg;

  /// No description provided for @importingCharacters.
  ///
  /// In en, this message translates to:
  /// **'Importing characters'**
  String get importingCharacters;

  /// No description provided for @importFailedWords.
  ///
  /// In en, this message translates to:
  /// **'The import didn’t finish. Try again; if it keeps failing, import fewer files at a time.'**
  String get importFailedWords;

  /// No description provided for @nothingNewImported.
  ///
  /// In en, this message translates to:
  /// **'Nothing new imported'**
  String get nothingNewImported;

  /// No description provided for @charactersImported.
  ///
  /// In en, this message translates to:
  /// **'Characters imported'**
  String get charactersImported;

  /// No description provided for @startingStatus.
  ///
  /// In en, this message translates to:
  /// **'Starting…'**
  String get startingStatus;

  /// No description provided for @finishingStatus.
  ///
  /// In en, this message translates to:
  /// **'Finishing…'**
  String get finishingStatus;

  /// No description provided for @progressLine.
  ///
  /// In en, this message translates to:
  /// **'{name} ({done} of {total})'**
  String progressLine(Object done, Object name, Object total);

  /// No description provided for @workStoppedTitle.
  ///
  /// In en, this message translates to:
  /// **'{title} stopped'**
  String workStoppedTitle(Object title);

  /// No description provided for @exportCharCardDlg.
  ///
  /// In en, this message translates to:
  /// **'Export Character Card'**
  String get exportCharCardDlg;

  /// No description provided for @exportCharJsonDlg.
  ///
  /// In en, this message translates to:
  /// **'Export Character Card (JSON)'**
  String get exportCharJsonDlg;

  /// No description provided for @groupPartialImport.
  ///
  /// In en, this message translates to:
  /// **'Partially imported group \"{name}\": {success, plural, one {{success} member(s)} other {{success} member(s)}} succeeded, {failed} failed. The group shell was created with the successful members only (their data + private avatars are fully usable; use \"Separate to my library\" to extract any as solo characters).'**
  String groupPartialImport(Object failed, Object name, num success);

  /// No description provided for @exportGroupCardDlg.
  ///
  /// In en, this message translates to:
  /// **'Export Group Card'**
  String get exportGroupCardDlg;

  /// No description provided for @suggestActionsThinking.
  ///
  /// In en, this message translates to:
  /// **'Thinking...'**
  String get suggestActionsThinking;

  /// No description provided for @suggestActionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Suggest actions'**
  String get suggestActionsLabel;

  /// No description provided for @suggestPillTooltip.
  ///
  /// In en, this message translates to:
  /// **'Click to put it in your message box. Hold to send it now.'**
  String get suggestPillTooltip;

  /// No description provided for @inspectPromptTooltip.
  ///
  /// In en, this message translates to:
  /// **'Inspect prompt'**
  String get inspectPromptTooltip;

  /// No description provided for @otherWordsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Other words'**
  String get otherWordsTooltip;

  /// No description provided for @deletePermanently.
  ///
  /// In en, this message translates to:
  /// **'Delete Permanently'**
  String get deletePermanently;

  /// No description provided for @whatSwitchGreetings.
  ///
  /// In en, this message translates to:
  /// **'switch greetings'**
  String get whatSwitchGreetings;

  /// No description provided for @editChangesKept.
  ///
  /// In en, this message translates to:
  /// **'Your changes are still here.'**
  String get editChangesKept;

  /// No description provided for @groupImported.
  ///
  /// In en, this message translates to:
  /// **'Imported group \"{name}\" with {count, plural, other {{count} members}}!'**
  String groupImported(num count, Object name);

  /// No description provided for @statFailed.
  ///
  /// In en, this message translates to:
  /// **'{count} failed'**
  String statFailed(Object count);

  /// No description provided for @folderDeleteChoice.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"?\n\n• Delete Folder Only: the {chars, plural, one {{chars} character} other {{chars} characters}}{hasGroups, select, true { and {groups, plural, one {{groups} group} other {{groups} groups}}} false {} other {}} inside return to the top level.\n• Delete Folder + Characters: PERMANENTLY deletes the folder AND every character inside it (including subfolders){hasGroups, select, true {; groups are kept and return to the top level} false {} other {}}.'**
  String folderDeleteChoice(
    num chars,
    num groups,
    String hasGroups,
    Object name,
  );

  /// No description provided for @continueAction.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueAction;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;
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
      <String>['en', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
