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

  /// No description provided for @sidebarToggleBar.
  ///
  /// In en, this message translates to:
  /// **'Toggle Sidebar'**
  String get sidebarToggleBar;

  /// No description provided for @hostSubtitleCharacters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {{count} character} other {{count} characters}}'**
  String hostSubtitleCharacters(num count);

  /// No description provided for @hostSubtitleWithTurn.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {{count} character} other {{count} characters}} • {turnOrder}'**
  String hostSubtitleWithTurn(num count, Object turnOrder);

  /// No description provided for @sidebarResetToDefault.
  ///
  /// In en, this message translates to:
  /// **'Reset to default'**
  String get sidebarResetToDefault;

  /// No description provided for @sidebarResetTitleDesktop.
  ///
  /// In en, this message translates to:
  /// **'Reset sidebar to default?'**
  String get sidebarResetTitleDesktop;

  /// No description provided for @sidebarResetBodyDesktop.
  ///
  /// In en, this message translates to:
  /// **'Your sidebar order is shared by all chats. Resetting puts every section and accordion leaf back in the order the app shipped with, and the arrangement you set is lost.'**
  String get sidebarResetBodyDesktop;

  /// No description provided for @sidebarResetConfirmWeb.
  ///
  /// In en, this message translates to:
  /// **'Reset the sidebar to its shipped order? Your arrangement is shared by all chats and will be lost.'**
  String get sidebarResetConfirmWeb;

  /// No description provided for @sidebarKeepMine.
  ///
  /// In en, this message translates to:
  /// **'Keep mine'**
  String get sidebarKeepMine;

  /// No description provided for @sidebarResetAction.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get sidebarResetAction;

  /// No description provided for @sidebarLockLayout.
  ///
  /// In en, this message translates to:
  /// **'Lock layout'**
  String get sidebarLockLayout;

  /// No description provided for @sidebarLayoutLocked.
  ///
  /// In en, this message translates to:
  /// **'Layout locked'**
  String get sidebarLayoutLocked;

  /// No description provided for @sidebarLockTooltipLocked.
  ///
  /// In en, this message translates to:
  /// **'Allow dragging the sidebar again'**
  String get sidebarLockTooltipLocked;

  /// No description provided for @sidebarLockTooltipUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Stop the sidebar from being dragged by accident'**
  String get sidebarLockTooltipUnlocked;

  /// No description provided for @sidebarDragToReorder.
  ///
  /// In en, this message translates to:
  /// **'Drag to reorder'**
  String get sidebarDragToReorder;

  /// No description provided for @sidebarMainSettings.
  ///
  /// In en, this message translates to:
  /// **'Main Settings'**
  String get sidebarMainSettings;

  /// No description provided for @sidebarMenuChatSettings.
  ///
  /// In en, this message translates to:
  /// **'Chat Settings'**
  String get sidebarMenuChatSettings;

  /// No description provided for @sidebarMenuModelSettings.
  ///
  /// In en, this message translates to:
  /// **'Model Settings'**
  String get sidebarMenuModelSettings;

  /// No description provided for @sidebarMenuUiSettings.
  ///
  /// In en, this message translates to:
  /// **'UI Settings'**
  String get sidebarMenuUiSettings;

  /// No description provided for @sidebarMenuTtsSettings.
  ///
  /// In en, this message translates to:
  /// **'TTS Settings'**
  String get sidebarMenuTtsSettings;

  /// No description provided for @sidebarMenuEditGroup.
  ///
  /// In en, this message translates to:
  /// **'Edit group…'**
  String get sidebarMenuEditGroup;

  /// No description provided for @portraitNextLook.
  ///
  /// In en, this message translates to:
  /// **'Next look'**
  String get portraitNextLook;

  /// No description provided for @portraitPrevLook.
  ///
  /// In en, this message translates to:
  /// **'Previous look'**
  String get portraitPrevLook;

  /// No description provided for @castPresenceWithYou.
  ///
  /// In en, this message translates to:
  /// **'With you'**
  String get castPresenceWithYou;

  /// No description provided for @castPresenceAway.
  ///
  /// In en, this message translates to:
  /// **'Away'**
  String get castPresenceAway;

  /// No description provided for @castPresenceAtWork.
  ///
  /// In en, this message translates to:
  /// **'At work'**
  String get castPresenceAtWork;

  /// No description provided for @castPresenceMarkAway.
  ///
  /// In en, this message translates to:
  /// **'Mark as away'**
  String get castPresenceMarkAway;

  /// No description provided for @castSendAway.
  ///
  /// In en, this message translates to:
  /// **'Send away'**
  String get castSendAway;

  /// No description provided for @castBringBack.
  ///
  /// In en, this message translates to:
  /// **'Bring back'**
  String get castBringBack;

  /// No description provided for @castQueueToSpeakNext.
  ///
  /// In en, this message translates to:
  /// **'Queue to speak next'**
  String get castQueueToSpeakNext;

  /// No description provided for @castCancelQueuedTurn.
  ///
  /// In en, this message translates to:
  /// **'Cancel queued turn'**
  String get castCancelQueuedTurn;

  /// No description provided for @castQueuedTooltip.
  ///
  /// In en, this message translates to:
  /// **'Queued to speak next — tap to cancel'**
  String get castQueuedTooltip;

  /// No description provided for @castQueueTooltip.
  ///
  /// In en, this message translates to:
  /// **'Queue {name} to answer the next turn'**
  String castQueueTooltip(Object name);

  /// No description provided for @castPromote.
  ///
  /// In en, this message translates to:
  /// **'Promote'**
  String get castPromote;

  /// No description provided for @castPromoteFull.
  ///
  /// In en, this message translates to:
  /// **'Promote to full member'**
  String get castPromoteFull;

  /// No description provided for @castStatusTooltipWeb.
  ///
  /// In en, this message translates to:
  /// **'Status only — right-click (or long-press) to send away or bring back'**
  String get castStatusTooltipWeb;

  /// No description provided for @castStatusTooltipDesktop.
  ///
  /// In en, this message translates to:
  /// **'Status only — right-click this face (or hold) to send away'**
  String get castStatusTooltipDesktop;

  /// No description provided for @castChaosTooltip.
  ///
  /// In en, this message translates to:
  /// **'{name} rolls with Chaos Mode'**
  String castChaosTooltip(Object name);

  /// No description provided for @castNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get castNext;

  /// No description provided for @castNextCaps.
  ///
  /// In en, this message translates to:
  /// **'NEXT'**
  String get castNextCaps;

  /// No description provided for @castNextPillIcon.
  ///
  /// In en, this message translates to:
  /// **'⏭ Next'**
  String get castNextPillIcon;

  /// No description provided for @castQueuedPillIcon.
  ///
  /// In en, this message translates to:
  /// **'✓ NEXT'**
  String get castQueuedPillIcon;

  /// No description provided for @castNewCharacterLead.
  ///
  /// In en, this message translates to:
  /// **'New character mentioned: '**
  String get castNewCharacterLead;

  /// No description provided for @castAddToScene.
  ///
  /// In en, this message translates to:
  /// **'Add to scene'**
  String get castAddToScene;

  /// No description provided for @guestBadge.
  ///
  /// In en, this message translates to:
  /// **'GUEST'**
  String get guestBadge;

  /// No description provided for @groupDynamicsTitle.
  ///
  /// In en, this message translates to:
  /// **'Group Dynamics'**
  String get groupDynamicsTitle;

  /// No description provided for @groupDynamicsHowFeels.
  ///
  /// In en, this message translates to:
  /// **'How {member} feels about the others. Read-only.'**
  String groupDynamicsHowFeels(Object member);

  /// No description provided for @groupDynamicsBarTooltip.
  ///
  /// In en, this message translates to:
  /// **'{member} toward {other}. Moves as they talk and act around each other.'**
  String groupDynamicsBarTooltip(Object member, Object other);

  /// No description provided for @groupDynamicsTooSmall.
  ///
  /// In en, this message translates to:
  /// **'Feelings between characters are tracked in groups of two to four characters.'**
  String get groupDynamicsTooSmall;

  /// No description provided for @timeStripDateDay.
  ///
  /// In en, this message translates to:
  /// **'{date} · Day {day}'**
  String timeStripDateDay(Object date, Object day);

  /// No description provided for @timeBack30.
  ///
  /// In en, this message translates to:
  /// **'Back 30 minutes'**
  String get timeBack30;

  /// No description provided for @timeForward30.
  ///
  /// In en, this message translates to:
  /// **'Forward 30 minutes'**
  String get timeForward30;

  /// No description provided for @timeClockPaused.
  ///
  /// In en, this message translates to:
  /// **'Story clock is paused'**
  String get timeClockPaused;

  /// No description provided for @timeNudgeEarlier.
  ///
  /// In en, this message translates to:
  /// **'◀ Earlier'**
  String get timeNudgeEarlier;

  /// No description provided for @timeNudgeLater.
  ///
  /// In en, this message translates to:
  /// **'Later ▶'**
  String get timeNudgeLater;

  /// No description provided for @timeDawn.
  ///
  /// In en, this message translates to:
  /// **'Dawn'**
  String get timeDawn;

  /// No description provided for @timeMorning.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get timeMorning;

  /// No description provided for @timeLateMorning.
  ///
  /// In en, this message translates to:
  /// **'Late Morning'**
  String get timeLateMorning;

  /// No description provided for @timeAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Afternoon'**
  String get timeAfternoon;

  /// No description provided for @timeEvening.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get timeEvening;

  /// No description provided for @timeNight.
  ///
  /// In en, this message translates to:
  /// **'Night'**
  String get timeNight;

  /// No description provided for @timeClearToday.
  ///
  /// In en, this message translates to:
  /// **'Clear today'**
  String get timeClearToday;

  /// No description provided for @todayClearPlan.
  ///
  /// In en, this message translates to:
  /// **'Clear today\'s plan'**
  String get todayClearPlan;

  /// No description provided for @todayHoldHeader.
  ///
  /// In en, this message translates to:
  /// **'TODAY'**
  String get todayHoldHeader;

  /// No description provided for @calendarTitle.
  ///
  /// In en, this message translates to:
  /// **'📅 Story Calendar'**
  String get calendarTitle;

  /// No description provided for @calendarStoryBegins.
  ///
  /// In en, this message translates to:
  /// **'Story begins'**
  String get calendarStoryBegins;

  /// No description provided for @calendarNow.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get calendarNow;

  /// No description provided for @calendarMemories.
  ///
  /// In en, this message translates to:
  /// **'Memories: '**
  String get calendarMemories;

  /// No description provided for @calendarClearButton.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get calendarClearButton;

  /// No description provided for @calendarNoDated.
  ///
  /// In en, this message translates to:
  /// **'No dated memories yet — {owner}\'s journal marks the calendar as the story unfolds.'**
  String calendarNoDated(Object owner);

  /// No description provided for @calendarTapDay.
  ///
  /// In en, this message translates to:
  /// **'Tap a marked day to read what {owner} remembers from it.'**
  String calendarTapDay(Object owner);

  /// No description provided for @calendarDayHeader.
  ///
  /// In en, this message translates to:
  /// **'DAY {day} — {date}'**
  String calendarDayHeader(Object date, Object day);

  /// No description provided for @calendarFelt.
  ///
  /// In en, this message translates to:
  /// **'felt {feeling}'**
  String calendarFelt(Object feeling);

  /// No description provided for @calendarFeltPinned.
  ///
  /// In en, this message translates to:
  /// **'felt {feeling} · pinned'**
  String calendarFeltPinned(Object feeling);

  /// No description provided for @pinnedSuffix.
  ///
  /// In en, this message translates to:
  /// **' · pinned'**
  String get pinnedSuffix;

  /// No description provided for @dayLabel.
  ///
  /// In en, this message translates to:
  /// **'Day {day}'**
  String dayLabel(Object day);

  /// No description provided for @undatedLabel.
  ///
  /// In en, this message translates to:
  /// **'Undated'**
  String get undatedLabel;

  /// No description provided for @loadingEllipsis.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loadingEllipsis;

  /// No description provided for @failedToLoad.
  ///
  /// In en, this message translates to:
  /// **'Failed to load'**
  String get failedToLoad;

  /// No description provided for @saveFailed.
  ///
  /// In en, this message translates to:
  /// **'Save failed'**
  String get saveFailed;

  /// No description provided for @authorNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Author\'s Note'**
  String get authorNoteTitle;

  /// No description provided for @noteSubOff.
  ///
  /// In en, this message translates to:
  /// **'off'**
  String get noteSubOff;

  /// No description provided for @noteSubActive.
  ///
  /// In en, this message translates to:
  /// **'active · strength {strength}'**
  String noteSubActive(Object strength);

  /// No description provided for @noteSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save note'**
  String get noteSaveButton;

  /// No description provided for @notePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Steer the narrative (injected near the end of context)…'**
  String get notePlaceholder;

  /// No description provided for @noteStrengthPrefix.
  ///
  /// In en, this message translates to:
  /// **'Strength: '**
  String get noteStrengthPrefix;

  /// No description provided for @noteStrengthTier.
  ///
  /// In en, this message translates to:
  /// **'{strength} — {tier}'**
  String noteStrengthTier(Object strength, Object tier);

  /// No description provided for @noteTierTooltip.
  ///
  /// In en, this message translates to:
  /// **'Controls how forcefully the author\'s note is applied.\nSubtle: a gentle suggestion the AI may follow.\nModerate: standard injection into context.\nStrong: an urgent directive the AI should apply immediately.'**
  String get noteTierTooltip;

  /// No description provided for @noteTierSubtle.
  ///
  /// In en, this message translates to:
  /// **'Subtle'**
  String get noteTierSubtle;

  /// No description provided for @noteTierModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get noteTierModerate;

  /// No description provided for @noteTierStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get noteTierStrong;

  /// No description provided for @tierOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get tierOff;

  /// No description provided for @noteInstructionsPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Instructions injected into context...'**
  String get noteInstructionsPlaceholder;

  /// No description provided for @groupLorebookUnreadable.
  ///
  /// In en, this message translates to:
  /// **'This group\'s lorebook couldn\'t be read, so its entries aren\'t being used. Open Edit group, Lorebook tab, to bring it back.'**
  String get groupLorebookUnreadable;

  /// No description provided for @characterStateTitle.
  ///
  /// In en, this message translates to:
  /// **'Character State'**
  String get characterStateTitle;

  /// No description provided for @realismEngineSwitchAria.
  ///
  /// In en, this message translates to:
  /// **'Realism engine'**
  String get realismEngineSwitchAria;

  /// No description provided for @realismOffNote.
  ///
  /// In en, this message translates to:
  /// **'Realism off'**
  String get realismOffNote;

  /// No description provided for @realismOffPorchLifeNoChat.
  ///
  /// In en, this message translates to:
  /// **'The Realism Engine is off in Porch Life, so no chat runs it. This chat\'s own choice is kept.'**
  String get realismOffPorchLifeNoChat;

  /// No description provided for @realismOffPorchLifeKept.
  ///
  /// In en, this message translates to:
  /// **'The Realism Engine is off in Porch Life. This chat\'s own choice is kept.'**
  String get realismOffPorchLifeKept;

  /// No description provided for @realismStartsAgain.
  ///
  /// In en, this message translates to:
  /// **'Realism starts again when this reply finishes.'**
  String get realismStartsAgain;

  /// No description provided for @realismOffThisChat.
  ///
  /// In en, this message translates to:
  /// **'The Realism Engine is off for this chat — flip the switch to track bond, trust, mood, and scene time for this character.'**
  String get realismOffThisChat;

  /// No description provided for @realismOffMember.
  ///
  /// In en, this message translates to:
  /// **'The Realism Engine is off for {name} in this chat — flip the switch to track bond, trust, mood, and scene time for them.'**
  String realismOffMember(Object name);

  /// No description provided for @liteNpcNote.
  ///
  /// In en, this message translates to:
  /// **'Lite NPC — no realism or needs tracking for this guest.'**
  String get liteNpcNote;

  /// No description provided for @thisCharacter.
  ///
  /// In en, this message translates to:
  /// **'This character'**
  String get thisCharacter;

  /// No description provided for @bondShortTerm.
  ///
  /// In en, this message translates to:
  /// **'Short-Term Bond'**
  String get bondShortTerm;

  /// No description provided for @bondLongTerm.
  ///
  /// In en, this message translates to:
  /// **'Long-Term Bond'**
  String get bondLongTerm;

  /// No description provided for @bondShortTermTooltip.
  ///
  /// In en, this message translates to:
  /// **'Short-term Dynamic: The immediate \"tension in the room\" or how they feel about you right now. Evolves quickly based on recent events.'**
  String get bondShortTermTooltip;

  /// No description provided for @bondLongTermTooltip.
  ///
  /// In en, this message translates to:
  /// **'Long-term Relationship: Your deep, overarching history together. Evolves slowly and sets the foundation for your interactions.'**
  String get bondLongTermTooltip;

  /// No description provided for @trustLabel.
  ///
  /// In en, this message translates to:
  /// **'Trust'**
  String get trustLabel;

  /// No description provided for @trustTooltip.
  ///
  /// In en, this message translates to:
  /// **'Trust: Paranoia vs absolute faith. Dictates whether the character questions your motives or readily believes you.'**
  String get trustTooltip;

  /// No description provided for @afterglowLabel.
  ///
  /// In en, this message translates to:
  /// **'Afterglow'**
  String get afterglowLabel;

  /// No description provided for @afterglowSwitchAria.
  ///
  /// In en, this message translates to:
  /// **'Afterglow'**
  String get afterglowSwitchAria;

  /// No description provided for @lustLabel.
  ///
  /// In en, this message translates to:
  /// **'Lust'**
  String get lustLabel;

  /// No description provided for @lustTooltip.
  ///
  /// In en, this message translates to:
  /// **'Lust: how much they want it. It shapes how they act, not when they finish.'**
  String get lustTooltip;

  /// No description provided for @lustBarLabel.
  ///
  /// In en, this message translates to:
  /// **'Lust: {tier}'**
  String lustBarLabel(Object tier);

  /// No description provided for @heatLabel.
  ///
  /// In en, this message translates to:
  /// **'Heat'**
  String get heatLabel;

  /// No description provided for @heatTooltip.
  ///
  /// In en, this message translates to:
  /// **'Heat: how close they are to release. It only builds during intimate contact, and falls when it stops.'**
  String get heatTooltip;

  /// No description provided for @heatBarLabel.
  ///
  /// In en, this message translates to:
  /// **'Heat: {tier}'**
  String heatBarLabel(Object tier);

  /// No description provided for @fixationLabel.
  ///
  /// In en, this message translates to:
  /// **'Fixation'**
  String get fixationLabel;

  /// No description provided for @needsLabel.
  ///
  /// In en, this message translates to:
  /// **'Needs'**
  String get needsLabel;

  /// No description provided for @needsSwitchAria.
  ///
  /// In en, this message translates to:
  /// **'Needs'**
  String get needsSwitchAria;

  /// No description provided for @needsOffPorchLife.
  ///
  /// In en, this message translates to:
  /// **'Off in Porch Life, so no chat runs Needs. This chat\'s choice is kept.'**
  String get needsOffPorchLife;

  /// No description provided for @needHunger.
  ///
  /// In en, this message translates to:
  /// **'Hunger'**
  String get needHunger;

  /// No description provided for @needBladder.
  ///
  /// In en, this message translates to:
  /// **'Bladder'**
  String get needBladder;

  /// No description provided for @needEnergy.
  ///
  /// In en, this message translates to:
  /// **'Energy'**
  String get needEnergy;

  /// No description provided for @needSocial.
  ///
  /// In en, this message translates to:
  /// **'Social'**
  String get needSocial;

  /// No description provided for @needFun.
  ///
  /// In en, this message translates to:
  /// **'Fun'**
  String get needFun;

  /// No description provided for @needHygiene.
  ///
  /// In en, this message translates to:
  /// **'Hygiene'**
  String get needHygiene;

  /// No description provided for @needComfort.
  ///
  /// In en, this message translates to:
  /// **'Comfort'**
  String get needComfort;

  /// No description provided for @pocketsWardrobeLabel.
  ///
  /// In en, this message translates to:
  /// **'Pockets & Wardrobe'**
  String get pocketsWardrobeLabel;

  /// No description provided for @pocketsWardrobeSwitchAria.
  ///
  /// In en, this message translates to:
  /// **'Pockets & Wardrobe'**
  String get pocketsWardrobeSwitchAria;

  /// No description provided for @pocketsGateTitleWeb.
  ///
  /// In en, this message translates to:
  /// **'Turn off Pockets & Wardrobe for {who}?'**
  String pocketsGateTitleWeb(Object who);

  /// No description provided for @pocketsGateBodyWeb.
  ///
  /// In en, this message translates to:
  /// **'There is no catch-up mechanic implemented. If you turn this off, their current inventory and wardrobe will be retained but no longer tracked — changes in the chat will not be reflected when you turn it back on. Are you sure you want to do this?'**
  String get pocketsGateBodyWeb;

  /// No description provided for @pocketsGateBodyDesktop.
  ///
  /// In en, this message translates to:
  /// **'There is no catch-up mechanic implemented. If you turn this off, {whose} current inventory and wardrobe will be retained but no longer tracked — changes in the chat will not be reflected when you turn it back on. Are you sure you want to do this?'**
  String pocketsGateBodyDesktop(Object whose);

  /// No description provided for @pocketsGateNoKeep.
  ///
  /// In en, this message translates to:
  /// **'No, keep on'**
  String get pocketsGateNoKeep;

  /// No description provided for @pocketsGateYesOff.
  ///
  /// In en, this message translates to:
  /// **'Yes, turn off'**
  String get pocketsGateYesOff;

  /// No description provided for @pocketsGateOffWeb.
  ///
  /// In en, this message translates to:
  /// **'Off in Porch Life, so no chat tracks pockets. This chat\'s choice is kept.'**
  String get pocketsGateOffWeb;

  /// No description provided for @pocketsGateOffDesktop.
  ///
  /// In en, this message translates to:
  /// **'Pockets & Wardrobe is off in Porch Life. This chat keeps its own choice for when it comes back.'**
  String get pocketsGateOffDesktop;

  /// No description provided for @pocketsRetainedNamed.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s inventory is retained, not tracked. Turn it back on to follow the story again.'**
  String pocketsRetainedNamed(Object name);

  /// No description provided for @pocketsRetainedNoName.
  ///
  /// In en, this message translates to:
  /// **'Inventory retained, not tracked. Turn it back on to follow the story again.'**
  String get pocketsRetainedNoName;

  /// No description provided for @pocketsNameFallbackUpper.
  ///
  /// In en, this message translates to:
  /// **'Your character'**
  String get pocketsNameFallbackUpper;

  /// No description provided for @pocketsNameFallbackLower.
  ///
  /// In en, this message translates to:
  /// **'your character'**
  String get pocketsNameFallbackLower;

  /// No description provided for @pocketsWearing.
  ///
  /// In en, this message translates to:
  /// **'Wearing'**
  String get pocketsWearing;

  /// No description provided for @pocketsCarrying.
  ///
  /// In en, this message translates to:
  /// **'Carrying'**
  String get pocketsCarrying;

  /// No description provided for @pocketsSetAside.
  ///
  /// In en, this message translates to:
  /// **'Set aside'**
  String get pocketsSetAside;

  /// No description provided for @pocketsPutClothesOn.
  ///
  /// In en, this message translates to:
  /// **'Put clothes on'**
  String get pocketsPutClothesOn;

  /// No description provided for @pocketsPutOn.
  ///
  /// In en, this message translates to:
  /// **'Put on'**
  String get pocketsPutOn;

  /// No description provided for @pocketsGive.
  ///
  /// In en, this message translates to:
  /// **'Give'**
  String get pocketsGive;

  /// No description provided for @pocketsAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get pocketsAdd;

  /// No description provided for @pocketsGiveTooltip.
  ///
  /// In en, this message translates to:
  /// **'Hand it over in-scene — they\'ll know it came from you'**
  String get pocketsGiveTooltip;

  /// No description provided for @pocketsAddTooltip.
  ///
  /// In en, this message translates to:
  /// **'Slip it in quietly — they\'ll be surprised to find it'**
  String get pocketsAddTooltip;

  /// No description provided for @pocketsPutOnTooltip.
  ///
  /// In en, this message translates to:
  /// **'Record that they\'re wearing this — next reply they\'re just dressed'**
  String get pocketsPutOnTooltip;

  /// No description provided for @pocketsRemoveTooltip.
  ///
  /// In en, this message translates to:
  /// **'Remove from the record'**
  String get pocketsRemoveTooltip;

  /// No description provided for @pocketPlaceholderWorn.
  ///
  /// In en, this message translates to:
  /// **'red sundress'**
  String get pocketPlaceholderWorn;

  /// No description provided for @pocketPlaceholderCarried.
  ///
  /// In en, this message translates to:
  /// **'brass key (scuffed)'**
  String get pocketPlaceholderCarried;

  /// No description provided for @boonsBogiesTitle.
  ///
  /// In en, this message translates to:
  /// **'Boons & Bogies'**
  String get boonsBogiesTitle;

  /// No description provided for @boonsBogiesSwitchAria.
  ///
  /// In en, this message translates to:
  /// **'Boons & Bogies'**
  String get boonsBogiesSwitchAria;

  /// No description provided for @boonsHeader.
  ///
  /// In en, this message translates to:
  /// **'Boons'**
  String get boonsHeader;

  /// No description provided for @bogiesHeader.
  ///
  /// In en, this message translates to:
  /// **'Bogies'**
  String get bogiesHeader;

  /// No description provided for @bbOffDesktop.
  ///
  /// In en, this message translates to:
  /// **'Off in Porch Life — this chat keeps its choice for when it returns.'**
  String get bbOffDesktop;

  /// No description provided for @bbOffWeb.
  ///
  /// In en, this message translates to:
  /// **'Off in Porch Life, so no chat runs Boons & Bogies. This chat\'s choice is kept.'**
  String get bbOffWeb;

  /// No description provided for @bbEmpty.
  ///
  /// In en, this message translates to:
  /// **'No boons or bogies yet — a card kit seeds when a chat opens.'**
  String get bbEmpty;

  /// No description provided for @bbChipBoonUpper.
  ///
  /// In en, this message translates to:
  /// **'BOON'**
  String get bbChipBoonUpper;

  /// No description provided for @bbChipBogeyUpper.
  ///
  /// In en, this message translates to:
  /// **'BOGEY'**
  String get bbChipBogeyUpper;

  /// No description provided for @bbChipBoon.
  ///
  /// In en, this message translates to:
  /// **'Boon'**
  String get bbChipBoon;

  /// No description provided for @bbChipBogey.
  ///
  /// In en, this message translates to:
  /// **'Bogey'**
  String get bbChipBogey;

  /// No description provided for @bbTierNovice.
  ///
  /// In en, this message translates to:
  /// **'Novice'**
  String get bbTierNovice;

  /// No description provided for @bbTierSkilled.
  ///
  /// In en, this message translates to:
  /// **'Skilled'**
  String get bbTierSkilled;

  /// No description provided for @bbTierMaster.
  ///
  /// In en, this message translates to:
  /// **'Master'**
  String get bbTierMaster;

  /// No description provided for @bbBogeyCap.
  ///
  /// In en, this message translates to:
  /// **'{count} of {cap}'**
  String bbBogeyCap(Object cap, Object count);

  /// No description provided for @bogeyNotLinked.
  ///
  /// In en, this message translates to:
  /// **'Not linked to a boon'**
  String get bogeyNotLinked;

  /// No description provided for @bogeyHeldBy.
  ///
  /// In en, this message translates to:
  /// **'Held back by {content} ({tier})'**
  String bogeyHeldBy(Object content, Object tier);

  /// No description provided for @bogeyLinkButton.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get bogeyLinkButton;

  /// No description provided for @bogeyChangeButton.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get bogeyChangeButton;

  /// No description provided for @bogeyPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Which boon holds this back?'**
  String get bogeyPickerTitle;

  /// No description provided for @bogeyPickerNoBoon.
  ///
  /// In en, this message translates to:
  /// **'No boon'**
  String get bogeyPickerNoBoon;

  /// No description provided for @momentsHeader.
  ///
  /// In en, this message translates to:
  /// **'Moments'**
  String get momentsHeader;

  /// No description provided for @momentsUnread.
  ///
  /// In en, this message translates to:
  /// **'{count} new'**
  String momentsUnread(Object count);

  /// No description provided for @momentsAsksBadge.
  ///
  /// In en, this message translates to:
  /// **'ASKS'**
  String get momentsAsksBadge;

  /// No description provided for @momentsReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get momentsReject;

  /// No description provided for @momentsAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get momentsAccept;

  /// No description provided for @momentsReplay.
  ///
  /// In en, this message translates to:
  /// **'Replay'**
  String get momentsReplay;

  /// No description provided for @bogeyCapFullNotice.
  ///
  /// In en, this message translates to:
  /// **'{owner} already carries three bogies — overcome one first.'**
  String bogeyCapFullNotice(Object owner);

  /// No description provided for @ambitionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Ambitions'**
  String get ambitionsLabel;

  /// No description provided for @ambitionStepToward.
  ///
  /// In en, this message translates to:
  /// **'A step toward: {text}'**
  String ambitionStepToward(Object text);

  /// No description provided for @stateOn.
  ///
  /// In en, this message translates to:
  /// **'on'**
  String get stateOn;

  /// No description provided for @wikiScopeNote.
  ///
  /// In en, this message translates to:
  /// **'Looks up this wiki only (MediaWiki / Fandom). Not Google.'**
  String get wikiScopeNote;

  /// No description provided for @wikiNoneOff.
  ///
  /// In en, this message translates to:
  /// **'None (off for this chat)'**
  String get wikiNoneOff;

  /// No description provided for @memoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Memory'**
  String get memoryTitle;

  /// No description provided for @memoryRagTitle.
  ///
  /// In en, this message translates to:
  /// **'Memory (RAG)'**
  String get memoryRagTitle;

  /// No description provided for @useMemoryRag.
  ///
  /// In en, this message translates to:
  /// **'Use memory (RAG)'**
  String get useMemoryRag;

  /// No description provided for @memoryOffEverywhere.
  ///
  /// In en, this message translates to:
  /// **'Memory is off for every chat. Turn it on in a one-on-one chat\'s sidebar. This group\'s choice is kept.'**
  String get memoryOffEverywhere;

  /// No description provided for @memorySetupDesktopOnly.
  ///
  /// In en, this message translates to:
  /// **'Memory setup runs on the desktop app (one ~550 MB local model).'**
  String get memorySetupDesktopOnly;

  /// No description provided for @memoryEngineReadyWeb.
  ///
  /// In en, this message translates to:
  /// **'Memory engine ready — private on this computer.'**
  String get memoryEngineReadyWeb;

  /// No description provided for @memoryEngineReadyDesktop.
  ///
  /// In en, this message translates to:
  /// **'Memory engine ready'**
  String get memoryEngineReadyDesktop;

  /// No description provided for @memoryRunsFully.
  ///
  /// In en, this message translates to:
  /// **'Runs fully on this computer.'**
  String get memoryRunsFully;

  /// No description provided for @memorySettingUp.
  ///
  /// In en, this message translates to:
  /// **'Setting up memory…'**
  String get memorySettingUp;

  /// No description provided for @memoryPleaseWait.
  ///
  /// In en, this message translates to:
  /// **'Please wait.'**
  String get memoryPleaseWait;

  /// No description provided for @memorySetupFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Setup failed'**
  String get memorySetupFailedTitle;

  /// No description provided for @memorySetupFailedWeb.
  ///
  /// In en, this message translates to:
  /// **'Setup failed: {error}. Use the desktop app to retry the download.'**
  String memorySetupFailedWeb(Object error);

  /// No description provided for @memoryModelFound.
  ///
  /// In en, this message translates to:
  /// **'Model found, but it won\'t start'**
  String get memoryModelFound;

  /// No description provided for @memoryEngineStarting.
  ///
  /// In en, this message translates to:
  /// **'Starting memory engine…'**
  String get memoryEngineStarting;

  /// No description provided for @memoryLoadingLocal.
  ///
  /// In en, this message translates to:
  /// **'Loading the local model.'**
  String get memoryLoadingLocal;

  /// No description provided for @memoryModelMissingTitle.
  ///
  /// In en, this message translates to:
  /// **'Memory model not installed'**
  String get memoryModelMissingTitle;

  /// No description provided for @memoryModelMissingWeb.
  ///
  /// In en, this message translates to:
  /// **'Memory model not installed yet. Open this chat on the desktop app and turn Memory on to download it (~550 MB, one time).'**
  String get memoryModelMissingWeb;

  /// No description provided for @memoryOneFreeDownload.
  ///
  /// In en, this message translates to:
  /// **'One free download (~550 MB). Nothing leaves your machine after that.'**
  String get memoryOneFreeDownload;

  /// No description provided for @ragRetrySetup.
  ///
  /// In en, this message translates to:
  /// **'Retry setup'**
  String get ragRetrySetup;

  /// No description provided for @ragDownloadModel.
  ///
  /// In en, this message translates to:
  /// **'Download model (~550 MB)'**
  String get ragDownloadModel;

  /// No description provided for @receiptNothingScrolled.
  ///
  /// In en, this message translates to:
  /// **'Last reply: nothing had scrolled out of view — no lookup needed.'**
  String get receiptNothingScrolled;

  /// No description provided for @receiptEngineError.
  ///
  /// In en, this message translates to:
  /// **'Last reply: tried to search the archive but the memory engine hit an error — nothing was brought back.'**
  String get receiptEngineError;

  /// No description provided for @receiptNoCues.
  ///
  /// In en, this message translates to:
  /// **'Last reply: older messages had scrolled out of view, but there was no cue to look them up (quote the line to reach back).'**
  String get receiptNoCues;

  /// No description provided for @receiptNotOperationalWeb.
  ///
  /// In en, this message translates to:
  /// **'Last reply: older messages had scrolled out of view, but the memory engine is not ready — install/start Memory on the desktop host to look them up.'**
  String get receiptNotOperationalWeb;

  /// No description provided for @receiptNotOperationalDesktop.
  ///
  /// In en, this message translates to:
  /// **'Last reply: older messages had scrolled out of view, but the memory engine is not ready — install/start Memory to look them up.'**
  String get receiptNotOperationalDesktop;

  /// No description provided for @receiptSearchedNothing.
  ///
  /// In en, this message translates to:
  /// **'Last reply: searched the archive — nothing relevant enough to bring back.'**
  String get receiptSearchedNothing;

  /// No description provided for @receiptWovenIn.
  ///
  /// In en, this message translates to:
  /// **'Last reply: {count} {count, plural, one {memory} other {memories}} woven in.'**
  String receiptWovenIn(num count);

  /// No description provided for @receiptSuffixTrimmed.
  ///
  /// In en, this message translates to:
  /// **'{count} trimmed for space'**
  String receiptSuffixTrimmed(Object count);

  /// No description provided for @receiptSuffixDeduped.
  ///
  /// In en, this message translates to:
  /// **'{count} already covered by the journal'**
  String receiptSuffixDeduped(Object count);

  /// No description provided for @receiptStampOtherChat.
  ///
  /// In en, this message translates to:
  /// **'another chat'**
  String get receiptStampOtherChat;

  /// No description provided for @sourcesLabel.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get sourcesLabel;

  /// No description provided for @sourcesCount.
  ///
  /// In en, this message translates to:
  /// **'Sources ({count})'**
  String sourcesCount(Object count);

  /// No description provided for @dataBankTitle.
  ///
  /// In en, this message translates to:
  /// **'Data Bank'**
  String get dataBankTitle;

  /// No description provided for @bankHeader.
  ///
  /// In en, this message translates to:
  /// **'Data Bank — {owner}'**
  String bankHeader(Object owner);

  /// No description provided for @bankIncludeOthers.
  ///
  /// In en, this message translates to:
  /// **'Include memories from other characters:'**
  String get bankIncludeOthers;

  /// No description provided for @bankNoOthers.
  ///
  /// In en, this message translates to:
  /// **'No other characters available.'**
  String get bankNoOthers;

  /// No description provided for @bankIncludeFromName.
  ///
  /// In en, this message translates to:
  /// **'Include memories from {name}'**
  String bankIncludeFromName(Object name);

  /// No description provided for @bankImportFileAria.
  ///
  /// In en, this message translates to:
  /// **'Import a file into the Data Bank'**
  String get bankImportFileAria;

  /// No description provided for @bankStats.
  ///
  /// In en, this message translates to:
  /// **'{entries} entries, {embedded} embedded'**
  String bankStats(Object embedded, Object entries);

  /// No description provided for @bankStatsUnembedded.
  ///
  /// In en, this message translates to:
  /// **', {count} need embedding'**
  String bankStatsUnembedded(Object count);

  /// No description provided for @bankImporting.
  ///
  /// In en, this message translates to:
  /// **'Importing…'**
  String get bankImporting;

  /// No description provided for @bankDeleting.
  ///
  /// In en, this message translates to:
  /// **'Deleting…'**
  String get bankDeleting;

  /// No description provided for @bankEmbedding.
  ///
  /// In en, this message translates to:
  /// **'Embedding…'**
  String get bankEmbedding;

  /// No description provided for @bankEditEntry.
  ///
  /// In en, this message translates to:
  /// **'Edit Entry'**
  String get bankEditEntry;

  /// No description provided for @bankNewEntry.
  ///
  /// In en, this message translates to:
  /// **'New Entry'**
  String get bankNewEntry;

  /// No description provided for @bankFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get bankFieldTitle;

  /// No description provided for @bankFieldContent.
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get bankFieldContent;

  /// No description provided for @bankTitlePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'e.g., \"Backstory\", \"World Lore\", \"Character History\"'**
  String get bankTitlePlaceholder;

  /// No description provided for @bankContentPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Enter knowledge text...'**
  String get bankContentPlaceholder;

  /// No description provided for @bankAddEntry.
  ///
  /// In en, this message translates to:
  /// **'Add Entry'**
  String get bankAddEntry;

  /// No description provided for @bankImportFileButton.
  ///
  /// In en, this message translates to:
  /// **'Import File'**
  String get bankImportFileButton;

  /// No description provided for @bankEmbedButton.
  ///
  /// In en, this message translates to:
  /// **'Embed ({count})'**
  String bankEmbedButton(Object count);

  /// No description provided for @bankSupports.
  ///
  /// In en, this message translates to:
  /// **'Supports: .txt, .md, .pdf, .json, .csv, .xml, .html, .yml'**
  String get bankSupports;

  /// No description provided for @bankEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No entries yet'**
  String get bankEmptyTitle;

  /// No description provided for @bankEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add text or import files to build a knowledge base.'**
  String get bankEmptyBody;

  /// No description provided for @bankEmptyRag.
  ///
  /// In en, this message translates to:
  /// **'RAG retrieves matching entries during conversations.'**
  String get bankEmptyRag;

  /// No description provided for @bankEmbeddedAria.
  ///
  /// In en, this message translates to:
  /// **'Embedded'**
  String get bankEmbeddedAria;

  /// No description provided for @bankNotEmbeddedAria.
  ///
  /// In en, this message translates to:
  /// **'Not embedded'**
  String get bankNotEmbeddedAria;

  /// No description provided for @bankWords.
  ///
  /// In en, this message translates to:
  /// **'{count}w'**
  String bankWords(Object count);

  /// No description provided for @bankEditAria.
  ///
  /// In en, this message translates to:
  /// **'Edit {title}'**
  String bankEditAria(Object title);

  /// No description provided for @bankDeleteAria.
  ///
  /// In en, this message translates to:
  /// **'Delete {title}'**
  String bankDeleteAria(Object title);

  /// No description provided for @ragPastMoments.
  ///
  /// In en, this message translates to:
  /// **'Past moments per reply'**
  String get ragPastMoments;

  /// No description provided for @ragAllValue.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get ragAllValue;

  /// No description provided for @ragBringBackHint.
  ///
  /// In en, this message translates to:
  /// **'Bring back every strong match (can get long).'**
  String get ragBringBackHint;

  /// No description provided for @ragWeaveHintDesktop.
  ///
  /// In en, this message translates to:
  /// **'How many old moments to weave into each reply.'**
  String get ragWeaveHintDesktop;

  /// No description provided for @ragWeaveHintWeb.
  ///
  /// In en, this message translates to:
  /// **'How many old moments to weave into each reply (0 = all strong matches).'**
  String get ragWeaveHintWeb;

  /// No description provided for @ragMomentKeep.
  ///
  /// In en, this message translates to:
  /// **'How much of a moment to keep'**
  String get ragMomentKeep;

  /// No description provided for @ragWindowHint.
  ///
  /// In en, this message translates to:
  /// **'Each saved memory is a short stretch of chat. Larger keeps more of the original scene; smaller is tighter.'**
  String get ragWindowHint;

  /// No description provided for @ragPrivateNote.
  ///
  /// In en, this message translates to:
  /// **'Private on this computer — uses a local embedding model, not the cloud.'**
  String get ragPrivateNote;

  /// No description provided for @messagesLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} messages'**
  String messagesLabel(Object count);

  /// No description provided for @ragMessagesPerMoment.
  ///
  /// In en, this message translates to:
  /// **'Messages per moment'**
  String get ragMessagesPerMoment;

  /// No description provided for @ragSceneKeepHintWeb.
  ///
  /// In en, this message translates to:
  /// **'How much of each past scene to keep (3–10 messages).'**
  String get ragSceneKeepHintWeb;

  /// No description provided for @journalTitle.
  ///
  /// In en, this message translates to:
  /// **'The Journal'**
  String get journalTitle;

  /// No description provided for @journalAndMemory.
  ///
  /// In en, this message translates to:
  /// **'Journal & Memory'**
  String get journalAndMemory;

  /// No description provided for @journalOn.
  ///
  /// In en, this message translates to:
  /// **'Journal on'**
  String get journalOn;

  /// No description provided for @journalOff.
  ///
  /// In en, this message translates to:
  /// **'Journal off'**
  String get journalOff;

  /// No description provided for @ragOn.
  ///
  /// In en, this message translates to:
  /// **'RAG on'**
  String get ragOn;

  /// No description provided for @ragOff.
  ///
  /// In en, this message translates to:
  /// **'RAG off'**
  String get ragOff;

  /// No description provided for @journalPlantMemory.
  ///
  /// In en, this message translates to:
  /// **'Plant a memory'**
  String get journalPlantMemory;

  /// No description provided for @journalPlantIn.
  ///
  /// In en, this message translates to:
  /// **'Plant a memory in {name}\'s journal'**
  String journalPlantIn(Object name);

  /// No description provided for @journalEditMemory.
  ///
  /// In en, this message translates to:
  /// **'Edit memory'**
  String get journalEditMemory;

  /// No description provided for @journalEmpty.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s journal is empty — plant a memory, or wait for the next pass.'**
  String journalEmpty(Object name);

  /// No description provided for @journalReviewBanner.
  ///
  /// In en, this message translates to:
  /// **'📖 Journal updates ready — {count} proposal(s) waiting. Tap to review.'**
  String journalReviewBanner(Object count);

  /// No description provided for @journalPendingCount.
  ///
  /// In en, this message translates to:
  /// **'{count} proposed update(s) — tap to review'**
  String journalPendingCount(Object count);

  /// No description provided for @journalReadUpTo.
  ///
  /// In en, this message translates to:
  /// **'Journal has read up to message #{count}'**
  String journalReadUpTo(Object count);

  /// No description provided for @journalNoMemories.
  ///
  /// In en, this message translates to:
  /// **'{name} has no memories of this chat yet — entries appear as you talk.'**
  String journalNoMemories(Object name);

  /// No description provided for @journalRetireTooltip.
  ///
  /// In en, this message translates to:
  /// **'Retire this memory'**
  String get journalRetireTooltip;

  /// No description provided for @journalRetireConfirm.
  ///
  /// In en, this message translates to:
  /// **'Retire this memory from the journal? The conversation is untouched.'**
  String get journalRetireConfirm;

  /// No description provided for @journalReceiptGo.
  ///
  /// In en, this message translates to:
  /// **'Go to message #{count}'**
  String journalReceiptGo(Object count);

  /// No description provided for @journalReceiptFrom.
  ///
  /// In en, this message translates to:
  /// **'From message #{count}'**
  String journalReceiptFrom(Object count);

  /// No description provided for @journalCatAboutUser.
  ///
  /// In en, this message translates to:
  /// **'about user'**
  String get journalCatAboutUser;

  /// No description provided for @journalCatAboutUs.
  ///
  /// In en, this message translates to:
  /// **'about us'**
  String get journalCatAboutUs;

  /// No description provided for @journalCatMoment.
  ///
  /// In en, this message translates to:
  /// **'moment'**
  String get journalCatMoment;

  /// No description provided for @journalCatPromise.
  ///
  /// In en, this message translates to:
  /// **'promise'**
  String get journalCatPromise;

  /// No description provided for @journalFeelingLabel.
  ///
  /// In en, this message translates to:
  /// **'Feeling (optional)'**
  String get journalFeelingLabel;

  /// No description provided for @journalFeelingPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'warm, wistful, proud…'**
  String get journalFeelingPlaceholder;

  /// No description provided for @journalMemoryPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'One memory in their words — \"I left my keys on the hall table.\"'**
  String get journalMemoryPlaceholder;

  /// No description provided for @journalOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get journalOpen;

  /// No description provided for @recapWhereWeAre.
  ///
  /// In en, this message translates to:
  /// **'Where we are'**
  String get recapWhereWeAre;

  /// No description provided for @recapJournalOffWeb.
  ///
  /// In en, this message translates to:
  /// **'Journal is off: long-term memory and this recap are paused, so the character only remembers what still fits in the context window.'**
  String get recapJournalOffWeb;

  /// No description provided for @recapJournalOffDesktop.
  ///
  /// In en, this message translates to:
  /// **'Journal is off: long-term memory and this recap are paused, so the character only remembers what still fits in the context window. Turn it back on to resume the diary of what happened and how it felt.'**
  String get recapJournalOffDesktop;

  /// No description provided for @recapJournalOffMemoryWeb.
  ///
  /// In en, this message translates to:
  /// **'Journal off: long-term memory AND the \"Where we are\" recap are paused — the character only remembers what still fits in the context window.'**
  String get recapJournalOffMemoryWeb;

  /// No description provided for @recapTurningOff.
  ///
  /// In en, this message translates to:
  /// **'Turning the Journal off also stops long-term memory AND this \"Where we are\" recap — the character only remembers what still fits in the context window.'**
  String get recapTurningOff;

  /// No description provided for @recapDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get recapDone;

  /// No description provided for @recapGenerating.
  ///
  /// In en, this message translates to:
  /// **'Generating…'**
  String get recapGenerating;

  /// No description provided for @recapNoRecap.
  ///
  /// In en, this message translates to:
  /// **'No recap yet. It will generate after enough messages...'**
  String get recapNoRecap;

  /// No description provided for @recapPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'The character\'s recap of where things stand…'**
  String get recapPlaceholder;

  /// No description provided for @recapDoubleClick.
  ///
  /// In en, this message translates to:
  /// **'Double-click to edit'**
  String get recapDoubleClick;

  /// No description provided for @recapPauseUpdates.
  ///
  /// In en, this message translates to:
  /// **'Pause journal updates'**
  String get recapPauseUpdates;

  /// No description provided for @recapUpdateEvery.
  ///
  /// In en, this message translates to:
  /// **'Update every'**
  String get recapUpdateEvery;

  /// No description provided for @recapRegen.
  ///
  /// In en, this message translates to:
  /// **'Regen'**
  String get recapRegen;

  /// No description provided for @recapReviewFirst.
  ///
  /// In en, this message translates to:
  /// **'Review updates first'**
  String get recapReviewFirst;

  /// No description provided for @recapReviewNote.
  ///
  /// In en, this message translates to:
  /// **'Proposed journal changes wait below for your approval instead of saving automatically.'**
  String get recapReviewNote;

  /// No description provided for @recapMafiaImport.
  ///
  /// In en, this message translates to:
  /// **'Import Mafia game nights'**
  String get recapMafiaImport;

  /// No description provided for @recapMafiaNoteWeb.
  ///
  /// In en, this message translates to:
  /// **'Plant LLMerta Mafia nights into The Journal when you open a matching chat; the character brings up the night on their next reply.'**
  String get recapMafiaNoteWeb;

  /// No description provided for @recapMafiaNoteDesktop.
  ///
  /// In en, this message translates to:
  /// **'When you open a chat, plant diary cards from finished LLMerta games (matching persona + character) and have the character bring up the night on their next reply.'**
  String get recapMafiaNoteDesktop;

  /// No description provided for @recapLlmNote.
  ///
  /// In en, this message translates to:
  /// **'Uses your active LLM — consumes tokens on paid APIs.'**
  String get recapLlmNote;

  /// No description provided for @promiseBadgeOpen.
  ///
  /// In en, this message translates to:
  /// **'⏳ Open'**
  String get promiseBadgeOpen;

  /// No description provided for @promiseBadgeKept.
  ///
  /// In en, this message translates to:
  /// **'✅ Kept'**
  String get promiseBadgeKept;

  /// No description provided for @promiseBadgeBroken.
  ///
  /// In en, this message translates to:
  /// **'💔 Broken'**
  String get promiseBadgeBroken;

  /// No description provided for @promiseYourWord.
  ///
  /// In en, this message translates to:
  /// **'Your word'**
  String get promiseYourWord;

  /// No description provided for @promiseOwnerWord.
  ///
  /// In en, this message translates to:
  /// **'{owner}\'s word'**
  String promiseOwnerWord(Object owner);

  /// No description provided for @promiseOwnerFallback.
  ///
  /// In en, this message translates to:
  /// **'Their'**
  String get promiseOwnerFallback;

  /// No description provided for @promiseEmpty.
  ///
  /// In en, this message translates to:
  /// **'No promises yet. When someone gives their word in this chat, it lands here — and you can mark it kept or broken yourself if the app misses the moment.'**
  String get promiseEmpty;

  /// No description provided for @promiseMarkKept.
  ///
  /// In en, this message translates to:
  /// **'Mark kept'**
  String get promiseMarkKept;

  /// No description provided for @promiseMarkBroken.
  ///
  /// In en, this message translates to:
  /// **'Mark broken'**
  String get promiseMarkBroken;

  /// No description provided for @belongingsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No belongings notes yet. When {name} set something down, hand it over, or change outfits, a short placement memory lands here — so \"where are my keys?\" has an answer without scrolling the whole diary.'**
  String belongingsEmpty(Object name);

  /// No description provided for @belongingsOwnerFallback.
  ///
  /// In en, this message translates to:
  /// **'they'**
  String get belongingsOwnerFallback;

  /// No description provided for @growthSummary.
  ///
  /// In en, this message translates to:
  /// **'Growth 🌱'**
  String get growthSummary;

  /// No description provided for @growthDotName.
  ///
  /// In en, this message translates to:
  /// **'Growth · {name}'**
  String growthDotName(Object name);

  /// No description provided for @growthSettings.
  ///
  /// In en, this message translates to:
  /// **'Growth settings'**
  String get growthSettings;

  /// No description provided for @growthCharacterGrowth.
  ///
  /// In en, this message translates to:
  /// **'Character growth'**
  String get growthCharacterGrowth;

  /// No description provided for @growthRingsNote.
  ///
  /// In en, this message translates to:
  /// **'Characters grow small, evidence-backed \"rings\" as you chat — the original card is always preserved.'**
  String get growthRingsNote;

  /// No description provided for @growthCheckForEvery.
  ///
  /// In en, this message translates to:
  /// **'Check for growth every'**
  String get growthCheckForEvery;

  /// No description provided for @growthCheckEveryMsgs.
  ///
  /// In en, this message translates to:
  /// **'Check every (msgs)'**
  String get growthCheckEveryMsgs;

  /// No description provided for @growthReviewFirst.
  ///
  /// In en, this message translates to:
  /// **'Review growth before it applies'**
  String get growthReviewFirst;

  /// No description provided for @journalReviewFirst.
  ///
  /// In en, this message translates to:
  /// **'Review journal before it applies'**
  String get journalReviewFirst;

  /// No description provided for @growthOffDefault.
  ///
  /// In en, this message translates to:
  /// **'Off (default): characters grow on their own. On: proposed rings wait for your approval.'**
  String get growthOffDefault;

  /// No description provided for @growthCheckNow.
  ///
  /// In en, this message translates to:
  /// **'Check now'**
  String get growthCheckNow;

  /// No description provided for @checkingEllipsis.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get checkingEllipsis;

  /// No description provided for @growthPlantRing.
  ///
  /// In en, this message translates to:
  /// **'Plant a ring'**
  String get growthPlantRing;

  /// No description provided for @growthPlantRingFor.
  ///
  /// In en, this message translates to:
  /// **'Plant a ring for {name}'**
  String growthPlantRingFor(Object name);

  /// No description provided for @growthSeedFromCard.
  ///
  /// In en, this message translates to:
  /// **'Seed from card'**
  String get growthSeedFromCard;

  /// No description provided for @growthResetConfirm.
  ///
  /// In en, this message translates to:
  /// **'Reset {name}\'s growth?'**
  String growthResetConfirm(Object name);

  /// No description provided for @growthResetBody.
  ///
  /// In en, this message translates to:
  /// **'Every ring in this chat is removed — including past growth and the pre-rings archive. The original character card is untouched. This cannot be undone.'**
  String get growthResetBody;

  /// No description provided for @growthLegacyNote.
  ///
  /// In en, this message translates to:
  /// **'Growth recorded under the old system still applies — it converts to rings at the next check.'**
  String get growthLegacyNote;

  /// No description provided for @growthHasntGrown.
  ///
  /// In en, this message translates to:
  /// **'{name} hasn\'t grown yet — rings appear as the story changes them.'**
  String growthHasntGrown(Object name);

  /// No description provided for @growthGrownBanner.
  ///
  /// In en, this message translates to:
  /// **'{name} has grown — {count} proposal(s) waiting. Tap to review.'**
  String growthGrownBanner(Object count, Object name);

  /// No description provided for @growthPastToggle.
  ///
  /// In en, this message translates to:
  /// **'Past growth ({count})'**
  String growthPastToggle(Object count);

  /// No description provided for @growthTierEstablished.
  ///
  /// In en, this message translates to:
  /// **'Established'**
  String get growthTierEstablished;

  /// No description provided for @growthTierDeveloping.
  ///
  /// In en, this message translates to:
  /// **'Developing'**
  String get growthTierDeveloping;

  /// No description provided for @growthTierEmerging.
  ///
  /// In en, this message translates to:
  /// **'Emerging'**
  String get growthTierEmerging;

  /// No description provided for @growthCatTrait.
  ///
  /// In en, this message translates to:
  /// **'trait'**
  String get growthCatTrait;

  /// No description provided for @growthCatStance.
  ///
  /// In en, this message translates to:
  /// **'stance'**
  String get growthCatStance;

  /// No description provided for @growthCatHabit.
  ///
  /// In en, this message translates to:
  /// **'habit'**
  String get growthCatHabit;

  /// No description provided for @growthCatSkill.
  ///
  /// In en, this message translates to:
  /// **'skill'**
  String get growthCatSkill;

  /// No description provided for @growthCatScar.
  ///
  /// In en, this message translates to:
  /// **'scar'**
  String get growthCatScar;

  /// No description provided for @growthCatBogey.
  ///
  /// In en, this message translates to:
  /// **'bogey'**
  String get growthCatBogey;

  /// No description provided for @growthPreRingsChip.
  ///
  /// In en, this message translates to:
  /// **'pre-rings archive'**
  String get growthPreRingsChip;

  /// No description provided for @growthPreRingsHeader.
  ///
  /// In en, this message translates to:
  /// **'PRE-RINGS ARCHIVE'**
  String get growthPreRingsHeader;

  /// No description provided for @growthRingActions.
  ///
  /// In en, this message translates to:
  /// **'Ring actions'**
  String get growthRingActions;

  /// No description provided for @growthEditWording.
  ///
  /// In en, this message translates to:
  /// **'Edit wording'**
  String get growthEditWording;

  /// No description provided for @growthRetireToPast.
  ///
  /// In en, this message translates to:
  /// **'Retire to past'**
  String get growthRetireToPast;

  /// No description provided for @growthBringBack.
  ///
  /// In en, this message translates to:
  /// **'Bring back'**
  String get growthBringBack;

  /// No description provided for @growthDeleteForever.
  ///
  /// In en, this message translates to:
  /// **'Delete forever'**
  String get growthDeleteForever;

  /// No description provided for @growthUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get growthUndo;

  /// No description provided for @growthUndoTooltip.
  ///
  /// In en, this message translates to:
  /// **'Undo the last change'**
  String get growthUndoTooltip;

  /// No description provided for @growthUndoConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Undo the last change?'**
  String get growthUndoConfirmTitle;

  /// No description provided for @growthUndoConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This reverts \"{content}\" to the value it had before the last growth change. There is no redo.'**
  String growthUndoConfirmBody(Object content);

  /// No description provided for @growthKeepIt.
  ///
  /// In en, this message translates to:
  /// **'Keep it'**
  String get growthKeepIt;

  /// No description provided for @growthPinNeverFades.
  ///
  /// In en, this message translates to:
  /// **'Pin (never fades)'**
  String get growthPinNeverFades;

  /// No description provided for @growthPinNeverFadesAlone.
  ///
  /// In en, this message translates to:
  /// **'Pin (never fades on its own)'**
  String get growthPinNeverFadesAlone;

  /// No description provided for @growthUnpin.
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get growthUnpin;

  /// No description provided for @growthPinnedTooltip.
  ///
  /// In en, this message translates to:
  /// **'Pinned — never fades'**
  String get growthPinnedTooltip;

  /// No description provided for @growthDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this ring forever?'**
  String get growthDeleteConfirmTitle;

  /// No description provided for @growthCannotUndone.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone.'**
  String get growthCannotUndone;

  /// No description provided for @growthSeenAgain.
  ///
  /// In en, this message translates to:
  /// **'{old} — seen again'**
  String growthSeenAgain(Object old);

  /// No description provided for @growthMetaKit.
  ///
  /// In en, this message translates to:
  /// **'kit'**
  String get growthMetaKit;

  /// No description provided for @growthMetaCooldown.
  ///
  /// In en, this message translates to:
  /// **'cooldown {count}'**
  String growthMetaCooldown(Object count);

  /// No description provided for @growthEditorPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'One sentence of change — \"Has started guarding {user}\'s sleep.\"'**
  String growthEditorPlaceholder(Object user);

  /// No description provided for @growthEditRing.
  ///
  /// In en, this message translates to:
  /// **'Edit ring'**
  String get growthEditRing;

  /// No description provided for @growthReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'🌱 Growth to review'**
  String get growthReviewTitle;

  /// No description provided for @journalReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'📖 Journal to review'**
  String get journalReviewTitle;

  /// No description provided for @reviewNothingWaiting.
  ///
  /// In en, this message translates to:
  /// **'Nothing waiting — it was settled elsewhere.'**
  String get reviewNothingWaiting;

  /// No description provided for @reviewUncheckHint.
  ///
  /// In en, this message translates to:
  /// **'Uncheck anything that doesn\'t ring true, then apply.'**
  String get reviewUncheckHint;

  /// No description provided for @growthOwnerLabel.
  ///
  /// In en, this message translates to:
  /// **'{owner}\'s growth'**
  String growthOwnerLabel(Object owner);

  /// No description provided for @journalOwnerLabel.
  ///
  /// In en, this message translates to:
  /// **'{owner}\'s journal'**
  String journalOwnerLabel(Object owner);

  /// No description provided for @reviewActionNewRing.
  ///
  /// In en, this message translates to:
  /// **'New ring'**
  String get reviewActionNewRing;

  /// No description provided for @reviewActionStronger.
  ///
  /// In en, this message translates to:
  /// **'Stronger'**
  String get reviewActionStronger;

  /// No description provided for @reviewActionReworded.
  ///
  /// In en, this message translates to:
  /// **'Reworded'**
  String get reviewActionReworded;

  /// No description provided for @reviewActionOutgrown.
  ///
  /// In en, this message translates to:
  /// **'Outgrown'**
  String get reviewActionOutgrown;

  /// No description provided for @reviewActionNewMemory.
  ///
  /// In en, this message translates to:
  /// **'New memory'**
  String get reviewActionNewMemory;

  /// No description provided for @reviewActionRetire.
  ///
  /// In en, this message translates to:
  /// **'Retire'**
  String get reviewActionRetire;

  /// No description provided for @reviewActionPin.
  ///
  /// In en, this message translates to:
  /// **'Pin'**
  String get reviewActionPin;

  /// No description provided for @reviewActionRecap.
  ///
  /// In en, this message translates to:
  /// **'Recap'**
  String get reviewActionRecap;

  /// No description provided for @reviewDiscardAll.
  ///
  /// In en, this message translates to:
  /// **'Discard all'**
  String get reviewDiscardAll;

  /// No description provided for @reviewApplying.
  ///
  /// In en, this message translates to:
  /// **'Applying…'**
  String get reviewApplying;

  /// No description provided for @reviewApplySelected.
  ///
  /// In en, this message translates to:
  /// **'Apply selected'**
  String get reviewApplySelected;

  /// No description provided for @reviewLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load review'**
  String get reviewLoadFailed;

  /// No description provided for @reviewApplyFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to apply'**
  String get reviewApplyFailed;

  /// No description provided for @growthKitBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Kit from the cards'**
  String get growthKitBannerTitle;

  /// No description provided for @kitOfferDesktop.
  ///
  /// In en, this message translates to:
  /// **'The character cards carry a Boons & Bogies kit for {who} ({count} {count, plural, one {entry} other {entries}}). Seed it into this chat?'**
  String kitOfferDesktop(num count, Object who);

  /// No description provided for @kitOfferWeb.
  ///
  /// In en, this message translates to:
  /// **'the character cards carry a Boons & Bogies kit for {who} ({count} {count, plural, one {entry} other {entries}}). Seed it into this chat?'**
  String kitOfferWeb(num count, Object who);

  /// No description provided for @kitNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get kitNotNow;

  /// No description provided for @kitSeedButton.
  ///
  /// In en, this message translates to:
  /// **'Seed kit'**
  String get kitSeedButton;

  /// No description provided for @directorTitle.
  ///
  /// In en, this message translates to:
  /// **'Director'**
  String get directorTitle;

  /// No description provided for @stepOutOfChat.
  ///
  /// In en, this message translates to:
  /// **'Step out to direct'**
  String get stepOutOfChat;

  /// No description provided for @directorOffTooltip.
  ///
  /// In en, this message translates to:
  /// **'Step out of the story to direct it behind the scenes'**
  String get directorOffTooltip;

  /// No description provided for @directorOnTooltip.
  ///
  /// In en, this message translates to:
  /// **'You are directing — step back in to chat'**
  String get directorOnTooltip;

  /// No description provided for @directorGroupOffTooltip.
  ///
  /// In en, this message translates to:
  /// **'Step out to direct; the scene still belongs to all members'**
  String get directorGroupOffTooltip;

  /// No description provided for @directorGroupOnTooltip.
  ///
  /// In en, this message translates to:
  /// **'You are directing; step back in to chat'**
  String get directorGroupOnTooltip;

  /// No description provided for @directorGuestOff.
  ///
  /// In en, this message translates to:
  /// **'Not directing'**
  String get directorGuestOff;

  /// No description provided for @directorGuestOn.
  ///
  /// In en, this message translates to:
  /// **'You are directing'**
  String get directorGuestOn;

  /// No description provided for @directorStatus.
  ///
  /// In en, this message translates to:
  /// **'You\'re directing — the scene is being controlled behind the scenes. Step back in when you want to take part.'**
  String get directorStatus;

  /// No description provided for @directorStatusGroup.
  ///
  /// In en, this message translates to:
  /// **'You\'re directing — the scene is being controlled behind the scenes. Step back in when you want to take part. The scene still belongs to all members; this is just a directing seat.'**
  String get directorStatusGroup;

  /// No description provided for @directorMode.
  ///
  /// In en, this message translates to:
  /// **'🎭 directing'**
  String get directorMode;

  /// No description provided for @directorStepBackIn.
  ///
  /// In en, this message translates to:
  /// **'Step back in'**
  String get directorStepBackIn;

  /// No description provided for @directorYouAreHere.
  ///
  /// In en, this message translates to:
  /// **'You are here'**
  String get directorYouAreHere;

  /// No description provided for @directorStepBackInTooltip.
  ///
  /// In en, this message translates to:
  /// **'You are here. Step back in to join the conversation.'**
  String get directorStepBackInTooltip;

  /// No description provided for @directorOutSeat.
  ///
  /// In en, this message translates to:
  /// **'OUT — directing'**
  String get directorOutSeat;

  /// No description provided for @directorInSeat.
  ///
  /// In en, this message translates to:
  /// **'IN — you are here'**
  String get directorInSeat;

  /// No description provided for @directorCast.
  ///
  /// In en, this message translates to:
  /// **'Cast'**
  String get directorCast;

  /// No description provided for @directorCastMember.
  ///
  /// In en, this message translates to:
  /// **'{name}'**
  String directorCastMember(Object name);

  /// No description provided for @directorCastMemberGroup.
  ///
  /// In en, this message translates to:
  /// **'{name} · {role}'**
  String directorCastMemberGroup(Object name, Object role);

  /// No description provided for @directorCastEmpty.
  ///
  /// In en, this message translates to:
  /// **'No cast yet — every member is directing.'**
  String get directorCastEmpty;

  /// No description provided for @directorCastEmptyGroup.
  ///
  /// In en, this message translates to:
  /// **'No cast — everyone is directing.'**
  String get directorCastEmptyGroup;

  /// No description provided for @directorCastAddMember.
  ///
  /// In en, this message translates to:
  /// **'Add a member'**
  String get directorCastAddMember;

  /// No description provided for @directorCastEditMember.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get directorCastEditMember;

  /// No description provided for @directorCastRemoveMember.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get directorCastRemoveMember;

  /// No description provided for @directorCastNoName.
  ///
  /// In en, this message translates to:
  /// **'unnamed'**
  String get directorCastNoName;

  /// No description provided for @directorCastRoleLabel.
  ///
  /// In en, this message translates to:
  /// **'role'**
  String get directorCastRoleLabel;

  /// No description provided for @directorCastAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get directorCastAdd;

  /// No description provided for @directorCastRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get directorCastRemove;

  /// No description provided for @directorCastEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get directorCastEdit;

  /// No description provided for @directorCastNoRole.
  ///
  /// In en, this message translates to:
  /// **'(no role)'**
  String get directorCastNoRole;

  /// No description provided for @directorCastRoleHint.
  ///
  /// In en, this message translates to:
  /// **'What this character is, e.g. \"the shopkeeper\"'**
  String get directorCastRoleHint;

  /// No description provided for @directorCastPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'e.g. the shopkeeper'**
  String get directorCastPlaceholder;

  /// No description provided for @directorCastMemberAria.
  ///
  /// In en, this message translates to:
  /// **'directing as {name}'**
  String directorCastMemberAria(Object name);

  /// No description provided for @directorCastYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get directorCastYou;

  /// No description provided for @directorCastPinned.
  ///
  /// In en, this message translates to:
  /// **'pinned'**
  String get directorCastPinned;

  /// No description provided for @directorCastNextPillIcon.
  ///
  /// In en, this message translates to:
  /// **'⏭ Next'**
  String get directorCastNextPillIcon;

  /// No description provided for @directorCastQueuedPillIcon.
  ///
  /// In en, this message translates to:
  /// **'✓ NEXT'**
  String get directorCastQueuedPillIcon;

  /// No description provided for @directorCastAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a cast member'**
  String get directorCastAddTitle;

  /// No description provided for @directorCastEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit cast member'**
  String get directorCastEditTitle;

  /// No description provided for @directorCastRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove from cast?'**
  String get directorCastRemoveTitle;

  /// No description provided for @directorCastRemoveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove {name} from the cast? Their lines and beats stay in the story.'**
  String directorCastRemoveConfirm(Object name);

  /// No description provided for @directorCastNextTitle.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get directorCastNextTitle;

  /// No description provided for @directorCastNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get directorCastNext;

  /// No description provided for @directorCastNextHint.
  ///
  /// In en, this message translates to:
  /// **'What this character should do next.'**
  String get directorCastNextHint;

  /// No description provided for @directorCastBeatsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {beat} other {beats}}'**
  String directorCastBeatsCount(num count);

  /// No description provided for @directorCastQueue.
  ///
  /// In en, this message translates to:
  /// **'Queue'**
  String get directorCastQueue;

  /// No description provided for @directorCastEditBeat.
  ///
  /// In en, this message translates to:
  /// **'Edit beat'**
  String get directorCastEditBeat;

  /// No description provided for @directorCastRemoveBeat.
  ///
  /// In en, this message translates to:
  /// **'Remove beat'**
  String get directorCastRemoveBeat;

  /// No description provided for @directorCastBeatPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'A beat for this character…'**
  String get directorCastBeatPlaceholder;

  /// No description provided for @directorCastPinnedTooltip.
  ///
  /// In en, this message translates to:
  /// **'Pinned — stays until you unpin it'**
  String get directorCastPinnedTooltip;

  /// No description provided for @directorCastPinnedAction.
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get directorCastPinnedAction;

  /// No description provided for @directorCastPinnedAria.
  ///
  /// In en, this message translates to:
  /// **'pinned'**
  String get directorCastPinnedAria;

  /// No description provided for @directorCastNextHintAria.
  ///
  /// In en, this message translates to:
  /// **'Next beat: {beat}'**
  String directorCastNextHintAria(Object beat);

  /// No description provided for @chaosModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Chaos mode'**
  String get chaosModeLabel;

  /// No description provided for @chaosOffTooltip.
  ///
  /// In en, this message translates to:
  /// **'Chaos off — this chat stays predictable'**
  String get chaosOffTooltip;

  /// No description provided for @chaosOnTooltip.
  ///
  /// In en, this message translates to:
  /// **'Chaos on — reality keeps surprising you'**
  String get chaosOnTooltip;

  /// No description provided for @chaosGroupOffTooltip.
  ///
  /// In en, this message translates to:
  /// **'Chaos off for this chat; the group stays predictable'**
  String get chaosGroupOffTooltip;

  /// No description provided for @chaosGroupOnTooltip.
  ///
  /// In en, this message translates to:
  /// **'Chaos on for this chat; reality keeps surprising you'**
  String get chaosGroupOnTooltip;

  /// No description provided for @chaosBadge.
  ///
  /// In en, this message translates to:
  /// **'Chaos'**
  String get chaosBadge;

  /// No description provided for @chaosBadgeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Chaos mode — reality may surprise you'**
  String get chaosBadgeTooltip;

  /// No description provided for @afkBadge.
  ///
  /// In en, this message translates to:
  /// **'AFK'**
  String get afkBadge;

  /// No description provided for @afkBadgeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Away from keyboard'**
  String get afkBadgeTooltip;

  /// No description provided for @afkOffTooltip.
  ///
  /// In en, this message translates to:
  /// **'AFK off — they reply immediately'**
  String get afkOffTooltip;

  /// No description provided for @afkOnTooltip.
  ///
  /// In en, this message translates to:
  /// **'AFK on — they reply slowly and distracted'**
  String get afkOnTooltip;

  /// No description provided for @afkGroupOffTooltip.
  ///
  /// In en, this message translates to:
  /// **'AFK off for this chat; they reply immediately'**
  String get afkGroupOffTooltip;

  /// No description provided for @afkGroupOnTooltip.
  ///
  /// In en, this message translates to:
  /// **'AFK on for this chat; they reply slowly and distracted'**
  String get afkGroupOnTooltip;

  /// No description provided for @afkMode.
  ///
  /// In en, this message translates to:
  /// **'AFK — away'**
  String get afkMode;

  /// No description provided for @afkStepBackInTooltip.
  ///
  /// In en, this message translates to:
  /// **'Come back from AFK'**
  String get afkStepBackInTooltip;

  /// No description provided for @objectivesLabel.
  ///
  /// In en, this message translates to:
  /// **'Objectives'**
  String get objectivesLabel;

  /// No description provided for @objectivesGuestOn.
  ///
  /// In en, this message translates to:
  /// **'You are directing — no quests run for you. Step back in to take quests.'**
  String get objectivesGuestOn;

  /// No description provided for @objectivesGuestOff.
  ///
  /// In en, this message translates to:
  /// **'On. Quests are active — you may complete any in your next reply.'**
  String get objectivesGuestOff;

  /// No description provided for @objectivesActiveBadge.
  ///
  /// In en, this message translates to:
  /// **'⚔️ Quests'**
  String get objectivesActiveBadge;

  /// No description provided for @objectivesOnBadgeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Quests on — you may complete any in your next reply'**
  String get objectivesOnBadgeTooltip;

  /// No description provided for @objectivesOffBadgeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Quests off — nothing forces you toward any'**
  String get objectivesOffBadgeTooltip;

  /// No description provided for @questMainBadge.
  ///
  /// In en, this message translates to:
  /// **'🎯 MAIN QUEST'**
  String get questMainBadge;

  /// No description provided for @questMainTooltip.
  ///
  /// In en, this message translates to:
  /// **'Main quest — your next reply may complete it'**
  String get questMainTooltip;

  /// No description provided for @questSubBadge.
  ///
  /// In en, this message translates to:
  /// **'📋 SIDE QUESTS'**
  String get questSubBadge;

  /// No description provided for @questSubTooltip.
  ///
  /// In en, this message translates to:
  /// **'Side quests — your next reply may complete any'**
  String get questSubTooltip;

  /// No description provided for @questStartBadge.
  ///
  /// In en, this message translates to:
  /// **'🚀 STARTING QUEST'**
  String get questStartBadge;

  /// No description provided for @questStartTooltip.
  ///
  /// In en, this message translates to:
  /// **'Starting quest — the first one is about to fire'**
  String get questStartTooltip;

  /// No description provided for @questMainLabel.
  ///
  /// In en, this message translates to:
  /// **'Main quest'**
  String get questMainLabel;

  /// No description provided for @questSubLabel.
  ///
  /// In en, this message translates to:
  /// **'Side quests'**
  String get questSubLabel;

  /// No description provided for @questStartLabel.
  ///
  /// In en, this message translates to:
  /// **'Starting quest'**
  String get questStartLabel;

  /// No description provided for @questStatus.
  ///
  /// In en, this message translates to:
  /// **'📋 Quests'**
  String get questStatus;

  /// No description provided for @questStatusTooltip.
  ///
  /// In en, this message translates to:
  /// **'Quests are active for this chat'**
  String get questStatusTooltip;

  /// No description provided for @questsOnBadge.
  ///
  /// In en, this message translates to:
  /// **'Quests on'**
  String get questsOnBadge;

  /// No description provided for @questsOffBadge.
  ///
  /// In en, this message translates to:
  /// **'Quests off'**
  String get questsOffBadge;

  /// No description provided for @questsBadge.
  ///
  /// In en, this message translates to:
  /// **'Quests'**
  String get questsBadge;

  /// No description provided for @questsOnTooltip.
  ///
  /// In en, this message translates to:
  /// **'Quests on — you may complete any in your next reply'**
  String get questsOnTooltip;

  /// No description provided for @questsOffTooltip.
  ///
  /// In en, this message translates to:
  /// **'Quests off — nothing forces you toward any'**
  String get questsOffTooltip;

  /// No description provided for @goalDescription.
  ///
  /// In en, this message translates to:
  /// **'Describe a quest: \"find the lost heirloom, return to town\"'**
  String get goalDescription;

  /// No description provided for @setAsideBadge.
  ///
  /// In en, this message translates to:
  /// **'Set aside'**
  String get setAsideBadge;

  /// No description provided for @oneShotLabel.
  ///
  /// In en, this message translates to:
  /// **'One-Shot Eval'**
  String get oneShotLabel;

  /// No description provided for @oneShotOffTooltip.
  ///
  /// In en, this message translates to:
  /// **'One-Shot Eval off — this chat keeps evaluating every turn'**
  String get oneShotOffTooltip;

  /// No description provided for @oneShotOnTooltip.
  ///
  /// In en, this message translates to:
  /// **'One-Shot Eval on — this chat evaluates less often'**
  String get oneShotOnTooltip;

  /// No description provided for @oneShotGroupOffTooltip.
  ///
  /// In en, this message translates to:
  /// **'One-Shot Eval off for this chat; every turn is evaluated'**
  String get oneShotGroupOffTooltip;

  /// No description provided for @oneShotGroupOnTooltip.
  ///
  /// In en, this message translates to:
  /// **'One-Shot Eval on for this chat; fewer evaluations'**
  String get oneShotGroupOnTooltip;

  /// No description provided for @oneShotBadge.
  ///
  /// In en, this message translates to:
  /// **'One-Shot'**
  String get oneShotBadge;

  /// No description provided for @oneShotBadgeTooltip.
  ///
  /// In en, this message translates to:
  /// **'One-Shot Eval — this chat evaluates less often'**
  String get oneShotBadgeTooltip;

  /// No description provided for @oneShotOffEverywhere.
  ///
  /// In en, this message translates to:
  /// **'One-Shot Eval is off for every chat. Turn it on in a one-on-one chat\'s sidebar. This group\'s choice is kept.'**
  String get oneShotOffEverywhere;

  /// No description provided for @oneShotAutoTooltip.
  ///
  /// In en, this message translates to:
  /// **'Auto — local models run one-shot when your backend supports it; hosted APIs stay multi-call (one eval per turn).'**
  String get oneShotAutoTooltip;

  /// No description provided for @toolPillGroupTitle.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get toolPillGroupTitle;

  /// No description provided for @autoExpandToSteer.
  ///
  /// In en, this message translates to:
  /// **'Auto-expand to steer'**
  String get autoExpandToSteer;

  /// No description provided for @toolPillDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get toolPillDetails;

  /// No description provided for @toolCallingEnabledAria.
  ///
  /// In en, this message translates to:
  /// **'Tool calling is on'**
  String get toolCallingEnabledAria;

  /// No description provided for @toolCallingDisabledAria.
  ///
  /// In en, this message translates to:
  /// **'Tool calling is off'**
  String get toolCallingDisabledAria;

  /// No description provided for @toolCallingOnTooltip.
  ///
  /// In en, this message translates to:
  /// **'Tools are on: the model can call tools it knows.'**
  String get toolCallingOnTooltip;

  /// No description provided for @toolCallingOffTooltip.
  ///
  /// In en, this message translates to:
  /// **'Tools are off: no tool calls will run this chat.'**
  String get toolCallingOffTooltip;

  /// No description provided for @toolCallingGroupOffTooltip.
  ///
  /// In en, this message translates to:
  /// **'Tools are off for this chat; no tool calls will run.'**
  String get toolCallingGroupOffTooltip;

  /// No description provided for @toolCallingGroupOnTooltip.
  ///
  /// In en, this message translates to:
  /// **'Tools are on for this chat; the model can call tools it knows.'**
  String get toolCallingGroupOnTooltip;

  /// No description provided for @toolCallingOffBadgeTooltip.
  ///
  /// In en, this message translates to:
  /// **'🛠️ Tools are off'**
  String get toolCallingOffBadgeTooltip;

  /// No description provided for @toolCallingOnBadgeTooltip.
  ///
  /// In en, this message translates to:
  /// **'🛠️ Tools are on'**
  String get toolCallingOnBadgeTooltip;

  /// No description provided for @toolCallingBadgeAria.
  ///
  /// In en, this message translates to:
  /// **'🛠️ tool calling'**
  String get toolCallingBadgeAria;

  /// No description provided for @autoExpandOnTooltip.
  ///
  /// In en, this message translates to:
  /// **'🛠️ Auto-steer is on: new tools surface automatically.'**
  String get autoExpandOnTooltip;

  /// No description provided for @autoExpandOffTooltip.
  ///
  /// In en, this message translates to:
  /// **'🛠️ Auto-steer is off: new tools stay collapsed.'**
  String get autoExpandOffTooltip;

  /// No description provided for @toolPillTesting.
  ///
  /// In en, this message translates to:
  /// **'Tool calling: testing…'**
  String get toolPillTesting;

  /// No description provided for @toolPillPaused.
  ///
  /// In en, this message translates to:
  /// **'Tool calling: paused this run'**
  String get toolPillPaused;

  /// No description provided for @toolPillSupportedJson.
  ///
  /// In en, this message translates to:
  /// **'Tool calling: supported — using JSON'**
  String get toolPillSupportedJson;

  /// No description provided for @toolPillSupported.
  ///
  /// In en, this message translates to:
  /// **'Tool calling: supported'**
  String get toolPillSupported;

  /// No description provided for @toolPillUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Tool calling: not supported'**
  String get toolPillUnsupported;

  /// No description provided for @toolPillNotTested.
  ///
  /// In en, this message translates to:
  /// **'Tool calling: not tested'**
  String get toolPillNotTested;

  /// No description provided for @toolPillDetailAsking.
  ///
  /// In en, this message translates to:
  /// **'Asking the model for a tool call'**
  String get toolPillDetailAsking;

  /// No description provided for @toolPillDetailEmpty.
  ///
  /// In en, this message translates to:
  /// **'Empty answers this session — click to retry'**
  String get toolPillDetailEmpty;

  /// No description provided for @toolPillDetailOff.
  ///
  /// In en, this message translates to:
  /// **'You turned native tool calls off in Generation settings'**
  String get toolPillDetailOff;

  /// No description provided for @toolPillDetailNative.
  ///
  /// In en, this message translates to:
  /// **'Realism, Journal & Growth use native tool calls'**
  String get toolPillDetailNative;

  /// No description provided for @toolPillDetailFallback.
  ///
  /// In en, this message translates to:
  /// **'Using the text fallback — still works'**
  String get toolPillDetailFallback;

  /// No description provided for @toolPillDetailClick.
  ///
  /// In en, this message translates to:
  /// **'Click to test the current model'**
  String get toolPillDetailClick;

  /// No description provided for @toolPillDetailSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved from an earlier test. Click to ask again.'**
  String get toolPillDetailSaved;

  /// No description provided for @toolPillTitle.
  ///
  /// In en, this message translates to:
  /// **'Whether the current model can answer engine evaluations (Realism, Journal, Growth Rings) with native tool calls. Without it a text fallback is used — chats still work. Click to retest; retests also run when you switch models.'**
  String get toolPillTitle;

  /// No description provided for @workingNow.
  ///
  /// In en, this message translates to:
  /// **'Working on it now: {step}'**
  String workingNow(Object step);

  /// No description provided for @ambitionsProgressNote.
  ///
  /// In en, this message translates to:
  /// **'Progress moves when quests that serve it complete.'**
  String get ambitionsProgressNote;

  /// No description provided for @realismOffNoteTime.
  ///
  /// In en, this message translates to:
  /// **'Realism off · {time}'**
  String realismOffNoteTime(Object time);

  /// No description provided for @realismOffMemberFallback.
  ///
  /// In en, this message translates to:
  /// **'this character'**
  String get realismOffMemberFallback;

  /// No description provided for @pocketsGateTitleNoName.
  ///
  /// In en, this message translates to:
  /// **'Turn off Pockets & Wardrobe?'**
  String get pocketsGateTitleNoName;

  /// No description provided for @weatherTooltipMain.
  ///
  /// In en, this message translates to:
  /// **'Now ({segment}): {chip}\nToday: {today} · {season}\nTomorrow: {tomorrowEmoji} {tomorrowCondition}'**
  String weatherTooltipMain(
    Object chip,
    Object season,
    Object segment,
    Object today,
    Object tomorrowCondition,
    Object tomorrowEmoji,
  );

  /// No description provided for @weatherClimateLabel.
  ///
  /// In en, this message translates to:
  /// **'Climate: {climate}'**
  String weatherClimateLabel(Object climate);

  /// No description provided for @weatherStoryNote.
  ///
  /// In en, this message translates to:
  /// **'Story weather — deterministic for this chat, day, and hour.'**
  String get weatherStoryNote;

  /// No description provided for @recapPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get recapPaused;

  /// No description provided for @recapAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get recapAuto;

  /// No description provided for @memoryRagOffNote.
  ///
  /// In en, this message translates to:
  /// **'Retrieve relevant past messages that have fallen out of context, including from other characters\' conversations.'**
  String get memoryRagOffNote;

  /// No description provided for @growthCatArchive.
  ///
  /// In en, this message translates to:
  /// **'archive'**
  String get growthCatArchive;

  /// No description provided for @receiptCountsWrap.
  ///
  /// In en, this message translates to:
  /// **' ({parts})'**
  String receiptCountsWrap(Object parts);

  /// No description provided for @bogeyPickerOption.
  ///
  /// In en, this message translates to:
  /// **'{content} ({tier})'**
  String bogeyPickerOption(Object content, Object tier);

  /// No description provided for @oneShotAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get oneShotAuto;

  /// No description provided for @oneShotOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get oneShotOn;

  /// No description provided for @oneShotOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get oneShotOff;

  /// No description provided for @oneShotModeLabel.
  ///
  /// In en, this message translates to:
  /// **'One-Shot Eval {name}'**
  String oneShotModeLabel(Object name);

  /// No description provided for @oneShotDescription.
  ///
  /// In en, this message translates to:
  /// **'Fuses the realism evals into a single LLM call for roughly double the processing speed. Auto uses it on remote AI services that support tool calls, and keeps the safer multi-call path on local models, where small models can struggle with the combined prompt.'**
  String get oneShotDescription;

  /// No description provided for @toolPillEmptyRetry.
  ///
  /// In en, this message translates to:
  /// **'Empty answers this session — tap to retry'**
  String get toolPillEmptyRetry;

  /// No description provided for @toolPillFallbackWorks.
  ///
  /// In en, this message translates to:
  /// **'This model uses the text fallback — still works'**
  String get toolPillFallbackWorks;

  /// No description provided for @toolPillUntestedHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to test the current model'**
  String get toolPillUntestedHint;

  /// No description provided for @toolPillSavedHint.
  ///
  /// In en, this message translates to:
  /// **'Saved from an earlier test. Tap to ask again.'**
  String get toolPillSavedHint;

  /// No description provided for @toolPillTooltip.
  ///
  /// In en, this message translates to:
  /// **'Whether the current model can answer engine evaluations (Realism, Journal, Growth Rings) with native tool calls. Models without tool calling automatically use a text fallback — chats still work, structured results are just a bit less reliable. Turn Native tool calling off under Generation settings to prefer JSON even when tools work. Tap to retest; retests also run automatically when you switch models or backends.'**
  String get toolPillTooltip;

  /// No description provided for @objectivesSubAutoSteer.
  ///
  /// In en, this message translates to:
  /// **'auto · expand to steer'**
  String get objectivesSubAutoSteer;

  /// No description provided for @afkPanelTitle.
  ///
  /// In en, this message translates to:
  /// **'Dynamic Responses (AFK)'**
  String get afkPanelTitle;

  /// No description provided for @afkReplyEvery.
  ///
  /// In en, this message translates to:
  /// **'Reply every'**
  String get afkReplyEvery;

  /// No description provided for @afkMessagesBeforeStop.
  ///
  /// In en, this message translates to:
  /// **'Messages before stopping'**
  String get afkMessagesBeforeStop;

  /// No description provided for @afkStoryTimePerScene.
  ///
  /// In en, this message translates to:
  /// **'Story time per scene'**
  String get afkStoryTimePerScene;

  /// No description provided for @afkPaceFewHours.
  ///
  /// In en, this message translates to:
  /// **'a few hours'**
  String get afkPaceFewHours;

  /// No description provided for @afkPaceHalfDay.
  ///
  /// In en, this message translates to:
  /// **'half the day'**
  String get afkPaceHalfDay;

  /// No description provided for @afkPaceFullDay.
  ///
  /// In en, this message translates to:
  /// **'a full day'**
  String get afkPaceFullDay;

  /// No description provided for @afkStepAwayDescription.
  ///
  /// In en, this message translates to:
  /// **'While you step away, the character keeps living their day — a few short solitary scenes so the world feels alive. Type anything to stop. Also available as /afk.'**
  String get afkStepAwayDescription;

  /// No description provided for @afkSidebarSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Up to {maxMessages} {maxMessages, plural, one {scene} other {scenes}} · one every {interval}'**
  String afkSidebarSubtitle(Object interval, num maxMessages);

  /// No description provided for @afkUnitMinutes.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get afkUnitMinutes;

  /// No description provided for @afkUnitSeconds.
  ///
  /// In en, this message translates to:
  /// **'s'**
  String get afkUnitSeconds;

  /// No description provided for @noteGroupTooltip.
  ///
  /// In en, this message translates to:
  /// **'Author\'s Note — injected for every character in the group.\nFor per-character author\'s notes, go to Edit group → Advanced Prompts.'**
  String get noteGroupTooltip;

  /// No description provided for @noteCharacterTooltip.
  ///
  /// In en, this message translates to:
  /// **'Author\'s Note — injected into the character\'s context.'**
  String get noteCharacterTooltip;

  /// No description provided for @noteSwitchOffTooltip.
  ///
  /// In en, this message translates to:
  /// **'Turn the note off without losing what you wrote.'**
  String get noteSwitchOffTooltip;

  /// No description provided for @noteSwitchOnTooltip.
  ///
  /// In en, this message translates to:
  /// **'The note is kept but not sent. Turn it on to send it again.'**
  String get noteSwitchOnTooltip;

  /// No description provided for @chaosPanelTitle.
  ///
  /// In en, this message translates to:
  /// **'Chaos Mode'**
  String get chaosPanelTitle;

  /// No description provided for @chaosPanelTitleMember.
  ///
  /// In en, this message translates to:
  /// **'Chaos Mode · {name}'**
  String chaosPanelTitleMember(Object name);

  /// No description provided for @chaosPressureLabel.
  ///
  /// In en, this message translates to:
  /// **'Pressure: {pressure}%'**
  String chaosPressureLabel(Object pressure);

  /// No description provided for @chaosIncludeSpicy.
  ///
  /// In en, this message translates to:
  /// **'Include spicy events'**
  String get chaosIncludeSpicy;

  /// No description provided for @chaosEventPending.
  ///
  /// In en, this message translates to:
  /// **'EVENT PENDING'**
  String get chaosEventPending;

  /// No description provided for @chaosSpinNow.
  ///
  /// In en, this message translates to:
  /// **'SPIN NOW'**
  String get chaosSpinNow;

  /// No description provided for @chaosAutoTriggersHint.
  ///
  /// In en, this message translates to:
  /// **'Auto-triggers grow more likely each turn.\nBase: {base}% · +{growth}% per turn · cap: 100%'**
  String chaosAutoTriggersHint(Object base, Object growth);

  /// No description provided for @placesNoSettingYet.
  ///
  /// In en, this message translates to:
  /// **'No setting yet'**
  String get placesNoSettingYet;

  /// No description provided for @placesPickPlaceHint.
  ///
  /// In en, this message translates to:
  /// **'Pick a place to own weather, seasons, and the room description for this chat.'**
  String get placesPickPlaceHint;

  /// No description provided for @placesRoleSetting.
  ///
  /// In en, this message translates to:
  /// **'SETTING'**
  String get placesRoleSetting;

  /// No description provided for @placesRoleLore.
  ///
  /// In en, this message translates to:
  /// **'LORE'**
  String get placesRoleLore;

  /// No description provided for @placesMoveToLoreTooltip.
  ///
  /// In en, this message translates to:
  /// **'Move to lore'**
  String get placesMoveToLoreTooltip;

  /// No description provided for @placesMoveToLoreConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Move to lore?'**
  String get placesMoveToLoreConfirmTitle;

  /// No description provided for @placesMoveToLoreConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Move to lore? Weather will turn off for this chat.'**
  String get placesMoveToLoreConfirmBody;

  /// No description provided for @placesRemoveSetting.
  ///
  /// In en, this message translates to:
  /// **'Remove setting'**
  String get placesRemoveSetting;

  /// No description provided for @placesInsideName.
  ///
  /// In en, this message translates to:
  /// **'inside {name}'**
  String placesInsideName(Object name);

  /// No description provided for @placesMoveSceneLabel.
  ///
  /// In en, this message translates to:
  /// **'Move the scene'**
  String get placesMoveSceneLabel;

  /// No description provided for @placesHereSuffix.
  ///
  /// In en, this message translates to:
  /// **'{name} (here)'**
  String placesHereSuffix(Object name);

  /// No description provided for @placesOldPlaceStays.
  ///
  /// In en, this message translates to:
  /// **'The old place stays as a lore place for the rest of the scene.'**
  String get placesOldPlaceStays;

  /// No description provided for @placesUseAsSetting.
  ///
  /// In en, this message translates to:
  /// **'Use as setting'**
  String get placesUseAsSetting;

  /// No description provided for @placesReplaceSettingTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace setting?'**
  String get placesReplaceSettingTitle;

  /// No description provided for @placesReplaceSettingBody.
  ///
  /// In en, this message translates to:
  /// **'Replace setting? Weather and room description will switch to {name}.'**
  String placesReplaceSettingBody(Object name);

  /// No description provided for @placesPanelTitle.
  ///
  /// In en, this message translates to:
  /// **'Places'**
  String get placesPanelTitle;

  /// No description provided for @placesAttachPlace.
  ///
  /// In en, this message translates to:
  /// **'Attach place'**
  String get placesAttachPlace;

  /// No description provided for @placesOneSettingHint.
  ///
  /// In en, this message translates to:
  /// **'One setting owns the weather and the room. Lore places only add entries.'**
  String get placesOneSettingHint;

  /// No description provided for @placesSettingLabel.
  ///
  /// In en, this message translates to:
  /// **'Setting'**
  String get placesSettingLabel;

  /// No description provided for @placesWeatherOffUntilSetting.
  ///
  /// In en, this message translates to:
  /// **'Weather stays off until you choose a setting.'**
  String get placesWeatherOffUntilSetting;

  /// No description provided for @placesLoreOnlyNote.
  ///
  /// In en, this message translates to:
  /// **'This setting is lore-only — no weather.'**
  String get placesLoreOnlyNote;

  /// No description provided for @placesWeatherOffNote.
  ///
  /// In en, this message translates to:
  /// **'Weather is off for {name}, so this place has none.'**
  String placesWeatherOffNote(Object name);

  /// No description provided for @placesClimateForChat.
  ///
  /// In en, this message translates to:
  /// **'Climate for this chat'**
  String get placesClimateForChat;

  /// No description provided for @placesWeatherFrom.
  ///
  /// In en, this message translates to:
  /// **'Weather from {name}'**
  String placesWeatherFrom(Object name);

  /// No description provided for @placesCustomName.
  ///
  /// In en, this message translates to:
  /// **'{name} (custom)'**
  String placesCustomName(Object name);

  /// No description provided for @placesCustomActive.
  ///
  /// In en, this message translates to:
  /// **'Custom: {name}'**
  String placesCustomActive(Object name);

  /// No description provided for @placesClimateChangedSnack.
  ///
  /// In en, this message translates to:
  /// **'Climate is {climate} from day {day} on. Earlier story days keep the old weather.'**
  String placesClimateChangedSnack(Object climate, Object day);

  /// No description provided for @placesLorePlacesLabel.
  ///
  /// In en, this message translates to:
  /// **'Lore places'**
  String get placesLorePlacesLabel;

  /// No description provided for @placesExtraBooksHint.
  ///
  /// In en, this message translates to:
  /// **'Extra books for the chat. No weather.'**
  String get placesExtraBooksHint;

  /// No description provided for @placesNoPlacesYet.
  ///
  /// In en, this message translates to:
  /// **'No places yet — open Worlds to create one.'**
  String get placesNoPlacesYet;

  /// No description provided for @placesNoneYetLore.
  ///
  /// In en, this message translates to:
  /// **'None yet. Tap + to add a lore place.'**
  String get placesNoneYetLore;

  /// No description provided for @placesAllAttached.
  ///
  /// In en, this message translates to:
  /// **'All places are already attached.'**
  String get placesAllAttached;

  /// No description provided for @placesWillBeSetting.
  ///
  /// In en, this message translates to:
  /// **'Will be used as setting'**
  String get placesWillBeSetting;

  /// No description provided for @placesWillBeLore.
  ///
  /// In en, this message translates to:
  /// **'Will be added as lore'**
  String get placesWillBeLore;

  /// No description provided for @placesAttachName.
  ///
  /// In en, this message translates to:
  /// **'Attach {name}'**
  String placesAttachName(Object name);

  /// No description provided for @placesAttachChooseQuestion.
  ///
  /// In en, this message translates to:
  /// **'Add as lore, or replace the current setting?'**
  String get placesAttachChooseQuestion;

  /// No description provided for @placesAddAsLore.
  ///
  /// In en, this message translates to:
  /// **'Add as lore'**
  String get placesAddAsLore;

  /// No description provided for @objectivesNewPrimary.
  ///
  /// In en, this message translates to:
  /// **'New Primary Objective'**
  String get objectivesNewPrimary;

  /// No description provided for @objectivesNewSecondary.
  ///
  /// In en, this message translates to:
  /// **'New Secondary Objective'**
  String get objectivesNewSecondary;

  /// No description provided for @objectivesGoalHint.
  ///
  /// In en, this message translates to:
  /// **'Goal description'**
  String get objectivesGoalHint;

  /// No description provided for @objectivesMemberPrimary.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s primary objective'**
  String objectivesMemberPrimary(Object name);

  /// No description provided for @objectivesNoPrimary.
  ///
  /// In en, this message translates to:
  /// **'No primary objective set.'**
  String get objectivesNoPrimary;

  /// No description provided for @objectivesSetButton.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get objectivesSetButton;

  /// No description provided for @objectivesSecondariesLabel.
  ///
  /// In en, this message translates to:
  /// **'Secondary objectives'**
  String get objectivesSecondariesLabel;

  /// No description provided for @objectivesNoneSet.
  ///
  /// In en, this message translates to:
  /// **'None set.'**
  String get objectivesNoneSet;

  /// No description provided for @objectivesStartQuestBadge.
  ///
  /// In en, this message translates to:
  /// **'STARTING QUEST'**
  String get objectivesStartQuestBadge;

  /// No description provided for @objectivesStartQuestHint.
  ///
  /// In en, this message translates to:
  /// **'Give them something to be working on, or leave it — they will propose their own goals as the story moves.'**
  String get objectivesStartQuestHint;

  /// No description provided for @objectivesSetStartingQuestHint.
  ///
  /// In en, this message translates to:
  /// **'Set a starting quest...'**
  String get objectivesSetStartingQuestHint;

  /// No description provided for @objectivesAddGoalHint.
  ///
  /// In en, this message translates to:
  /// **'Add new goal...'**
  String get objectivesAddGoalHint;

  /// No description provided for @objectivesAsPrimary.
  ///
  /// In en, this message translates to:
  /// **'As Primary'**
  String get objectivesAsPrimary;

  /// No description provided for @objectivesAsSide.
  ///
  /// In en, this message translates to:
  /// **'As Side'**
  String get objectivesAsSide;

  /// No description provided for @objectivesPrimaryQuestBadge.
  ///
  /// In en, this message translates to:
  /// **'PRIMARY QUEST'**
  String get objectivesPrimaryQuestBadge;

  /// No description provided for @objectivesNsfwTasks.
  ///
  /// In en, this message translates to:
  /// **'NSFW Tasks'**
  String get objectivesNsfwTasks;

  /// No description provided for @objectivesGenerating.
  ///
  /// In en, this message translates to:
  /// **'Generating...'**
  String get objectivesGenerating;

  /// No description provided for @objectivesGenerateTasks.
  ///
  /// In en, this message translates to:
  /// **'Generate Tasks'**
  String get objectivesGenerateTasks;

  /// No description provided for @objectivesAddTaskHint.
  ///
  /// In en, this message translates to:
  /// **'Add a task manually...'**
  String get objectivesAddTaskHint;

  /// No description provided for @objectivesCheckEvery.
  ///
  /// In en, this message translates to:
  /// **'Check every'**
  String get objectivesCheckEvery;

  /// No description provided for @objectivesSideQuestsBadge.
  ///
  /// In en, this message translates to:
  /// **'SIDE QUESTS'**
  String get objectivesSideQuestsBadge;

  /// No description provided for @objectivesSetAsideNowLabel.
  ///
  /// In en, this message translates to:
  /// **'Set aside for now'**
  String get objectivesSetAsideNowLabel;

  /// No description provided for @objectivesSetAsideNowTooltip.
  ///
  /// In en, this message translates to:
  /// **'Set aside for now: the story cannot act on it yet. It comes back when it can.'**
  String get objectivesSetAsideNowTooltip;

  /// No description provided for @objectivesSetAsideTag.
  ///
  /// In en, this message translates to:
  /// **'set aside'**
  String get objectivesSetAsideTag;

  /// No description provided for @chatLorebookThisChat.
  ///
  /// In en, this message translates to:
  /// **'This Chat'**
  String get chatLorebookThisChat;

  /// No description provided for @chatLorebookEmpty.
  ///
  /// In en, this message translates to:
  /// **'Lore for this conversation only — nothing here yet.'**
  String get chatLorebookEmpty;

  /// No description provided for @lorePillSticky.
  ///
  /// In en, this message translates to:
  /// **'sticky {count}'**
  String lorePillSticky(Object count);

  /// No description provided for @lorebookSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Lorebook'**
  String get lorebookSectionTitle;

  /// No description provided for @lorebookNoEntries.
  ///
  /// In en, this message translates to:
  /// **'No lorebook entries.'**
  String get lorebookNoEntries;

  /// No description provided for @lorebookNoEnabled.
  ///
  /// In en, this message translates to:
  /// **'No enabled entries.'**
  String get lorebookNoEnabled;

  /// No description provided for @lorebookAlwaysActive.
  ///
  /// In en, this message translates to:
  /// **'Always Active'**
  String get lorebookAlwaysActive;

  /// No description provided for @lorebookNoActiveEntries.
  ///
  /// In en, this message translates to:
  /// **'No active lorebook entries.'**
  String get lorebookNoActiveEntries;

  /// No description provided for @loreInPrompt.
  ///
  /// In en, this message translates to:
  /// **'lore in prompt: {used} / {budget} tokens'**
  String loreInPrompt(Object budget, Object used);

  /// No description provided for @loreInPromptOverflow.
  ///
  /// In en, this message translates to:
  /// **'lore in prompt: {used} / {budget} tokens — {dropped} dropped'**
  String loreInPromptOverflow(Object budget, Object dropped, Object used);

  /// No description provided for @wouldTriggerNext.
  ///
  /// In en, this message translates to:
  /// **'WOULD TRIGGER NEXT'**
  String get wouldTriggerNext;

  /// No description provided for @moreCountBadge.
  ///
  /// In en, this message translates to:
  /// **'+{count} more'**
  String moreCountBadge(Object count);

  /// No description provided for @storyToolsTitle.
  ///
  /// In en, this message translates to:
  /// **'Story Tools'**
  String get storyToolsTitle;

  /// No description provided for @directorActiveHint.
  ///
  /// In en, this message translates to:
  /// **'The cast plays on without you. Type a note to steer the scene. Bond and trust toward you hold still.'**
  String get directorActiveHint;

  /// No description provided for @directorIdleHint.
  ///
  /// In en, this message translates to:
  /// **'Step out to watch the cast play the scene and steer it with notes.'**
  String get directorIdleHint;

  /// No description provided for @directorAutoChatDelay.
  ///
  /// In en, this message translates to:
  /// **'Auto-chat delay'**
  String get directorAutoChatDelay;

  /// No description provided for @directorPillDirecting.
  ///
  /// In en, this message translates to:
  /// **'You\'re directing'**
  String get directorPillDirecting;

  /// No description provided for @directorPillInScene.
  ///
  /// In en, this message translates to:
  /// **'You\'re in the scene'**
  String get directorPillInScene;

  /// No description provided for @directorCueLabel.
  ///
  /// In en, this message translates to:
  /// **'Cue who speaks next'**
  String get directorCueLabel;

  /// No description provided for @directorCueHeld.
  ///
  /// In en, this message translates to:
  /// **'Cue who speaks next — {name} is held'**
  String directorCueHeld(Object name);

  /// No description provided for @directorFacilitatorsNote.
  ///
  /// In en, this message translates to:
  /// **'Scenario facilitators take turns in Player mode.'**
  String get directorFacilitatorsNote;

  /// No description provided for @directorQuickBeats.
  ///
  /// In en, this message translates to:
  /// **'Quick beats'**
  String get directorQuickBeats;

  /// No description provided for @directorSceneGoal.
  ///
  /// In en, this message translates to:
  /// **'Scene goal'**
  String get directorSceneGoal;

  /// No description provided for @directorClearGoalTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear the scene goal'**
  String get directorClearGoalTooltip;

  /// No description provided for @directorGoalHint.
  ///
  /// In en, this message translates to:
  /// **'Where should the scene go?'**
  String get directorGoalHint;

  /// No description provided for @directorPinGoalTooltip.
  ///
  /// In en, this message translates to:
  /// **'Pin the scene goal'**
  String get directorPinGoalTooltip;

  /// No description provided for @directorWhispers.
  ///
  /// In en, this message translates to:
  /// **'Whispers'**
  String get directorWhispers;

  /// No description provided for @directorWhisperHint.
  ///
  /// In en, this message translates to:
  /// **'/whisper [name] [direction] tells one character something the others don\'t know.'**
  String get directorWhisperHint;

  /// No description provided for @directorClearWhisperTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear the whisper to {name}'**
  String directorClearWhisperTooltip(Object name);

  /// No description provided for @directorAutoChatRun.
  ///
  /// In en, this message translates to:
  /// **'Auto-chat run'**
  String get directorAutoChatRun;

  /// No description provided for @directorNoLimit.
  ///
  /// In en, this message translates to:
  /// **'No limit'**
  String get directorNoLimit;

  /// No description provided for @taskRowStaleDescription.
  ///
  /// In en, this message translates to:
  /// **'{description}  · stale-skipped'**
  String taskRowStaleDescription(Object description);

  /// No description provided for @chipChaos.
  ///
  /// In en, this message translates to:
  /// **'chaos'**
  String get chipChaos;

  /// No description provided for @chipRecap.
  ///
  /// In en, this message translates to:
  /// **'recap'**
  String get chipRecap;

  /// No description provided for @chipPlaces.
  ///
  /// In en, this message translates to:
  /// **'places'**
  String get chipPlaces;

  /// No description provided for @chipLore.
  ///
  /// In en, this message translates to:
  /// **'lore'**
  String get chipLore;

  /// No description provided for @promisesPanelTitle.
  ///
  /// In en, this message translates to:
  /// **'Promises'**
  String get promisesPanelTitle;

  /// No description provided for @belongingsPanelTitle.
  ///
  /// In en, this message translates to:
  /// **'Belongings'**
  String get belongingsPanelTitle;

  /// No description provided for @objectivesOpenCount.
  ///
  /// In en, this message translates to:
  /// **'{count} open'**
  String objectivesOpenCount(Object count);

  /// No description provided for @lorebookHeader.
  ///
  /// In en, this message translates to:
  /// **'Lorebook'**
  String get lorebookHeader;

  /// No description provided for @lorePromptUsage.
  ///
  /// In en, this message translates to:
  /// **'lore in prompt: {tokens} / {budget} tokens'**
  String lorePromptUsage(Object budget, Object tokens);

  /// No description provided for @loreDropped.
  ///
  /// In en, this message translates to:
  /// **'{count} dropped'**
  String loreDropped(Object count);

  /// No description provided for @loreAlways.
  ///
  /// In en, this message translates to:
  /// **'always'**
  String get loreAlways;

  /// No description provided for @loreSticky.
  ///
  /// In en, this message translates to:
  /// **'sticky {count}'**
  String loreSticky(Object count);

  /// No description provided for @loreWouldTrigger.
  ///
  /// In en, this message translates to:
  /// **'Would trigger next'**
  String get loreWouldTrigger;

  /// No description provided for @loreMoreChips.
  ///
  /// In en, this message translates to:
  /// **'+{count} more'**
  String loreMoreChips(Object count);

  /// No description provided for @loreManageChat.
  ///
  /// In en, this message translates to:
  /// **'Manage this chat\'s lore…'**
  String get loreManageChat;

  /// No description provided for @loreImportBook.
  ///
  /// In en, this message translates to:
  /// **'Import a lorebook…'**
  String get loreImportBook;

  /// No description provided for @weatherTodayPrefix.
  ///
  /// In en, this message translates to:
  /// **'Today:'**
  String get weatherTodayPrefix;

  /// No description provided for @weatherTomorrowPrefix.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow:'**
  String get weatherTomorrowPrefix;

  /// No description provided for @growthReceiptEarned.
  ///
  /// In en, this message translates to:
  /// **'Earned at message #{count}'**
  String growthReceiptEarned(Object count);

  /// No description provided for @growthKitOfferAria.
  ///
  /// In en, this message translates to:
  /// **'Card kit offer'**
  String get growthKitOfferAria;

  /// No description provided for @promiseMarkedKept.
  ///
  /// In en, this message translates to:
  /// **'Marked kept — trust and bond updated.'**
  String get promiseMarkedKept;

  /// No description provided for @promiseMarkedBroken.
  ///
  /// In en, this message translates to:
  /// **'Marked broken — trust and bond updated.'**
  String get promiseMarkedBroken;

  /// No description provided for @promiseResolveBusy.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t resolve it right now — wait for the current reply to finish, then try again.'**
  String get promiseResolveBusy;

  /// No description provided for @promiseUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t reach the app — try again.'**
  String get promiseUnreachable;

  /// No description provided for @placesUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not update places'**
  String get placesUpdateFailed;

  /// No description provided for @placesClimateFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not set climate'**
  String get placesClimateFailed;

  /// No description provided for @placesCustomThisChat.
  ///
  /// In en, this message translates to:
  /// **'Custom (this chat)'**
  String get placesCustomThisChat;

  /// No description provided for @placesMoveUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get placesMoveUp;

  /// No description provided for @placesMoveDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get placesMoveDown;

  /// No description provided for @placesDetach.
  ///
  /// In en, this message translates to:
  /// **'Detach'**
  String get placesDetach;

  /// No description provided for @placesChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose…'**
  String get placesChoose;

  /// No description provided for @placesChooseNearby.
  ///
  /// In en, this message translates to:
  /// **'Choose a nearby place…'**
  String get placesChooseNearby;

  /// No description provided for @placesNoPlacesLibrary.
  ///
  /// In en, this message translates to:
  /// **'No places in the library yet.'**
  String get placesNoPlacesLibrary;

  /// No description provided for @placesNoneYet.
  ///
  /// In en, this message translates to:
  /// **'None yet.'**
  String get placesNoneYet;

  /// No description provided for @placesSwitchFromDay.
  ///
  /// In en, this message translates to:
  /// **'Switching applies from day {day} on; earlier days keep the old weather.'**
  String placesSwitchFromDay(Object day);

  /// No description provided for @placesAsSetting.
  ///
  /// In en, this message translates to:
  /// **'(as setting)'**
  String get placesAsSetting;

  /// No description provided for @chatLorebookModalTitle.
  ///
  /// In en, this message translates to:
  /// **'This chat\'s lorebook'**
  String get chatLorebookModalTitle;

  /// No description provided for @chatLorebookModalHint.
  ///
  /// In en, this message translates to:
  /// **'Lore for this conversation only — it never touches the character or your Worlds library.'**
  String get chatLorebookModalHint;

  /// No description provided for @importLorebookTitle.
  ///
  /// In en, this message translates to:
  /// **'Import Lorebook'**
  String get importLorebookTitle;

  /// No description provided for @importStepPickFile.
  ///
  /// In en, this message translates to:
  /// **'Pick a file'**
  String get importStepPickFile;

  /// No description provided for @importStepReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get importStepReview;

  /// No description provided for @importStepDestination.
  ///
  /// In en, this message translates to:
  /// **'Destination'**
  String get importStepDestination;

  /// No description provided for @importNoEntriesFound.
  ///
  /// In en, this message translates to:
  /// **'No entries were found in this file.'**
  String get importNoEntriesFound;

  /// No description provided for @importReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read this file as a lorebook. Supported: SillyTavern, Chub, NovelAI, AgnAI, RisuAI, Front Porch.'**
  String get importReadFailed;

  /// No description provided for @importLorebookFailed.
  ///
  /// In en, this message translates to:
  /// **'Import failed'**
  String get importLorebookFailed;

  /// No description provided for @importWhereWorld.
  ///
  /// In en, this message translates to:
  /// **'the world \"{name}\"'**
  String importWhereWorld(Object name);

  /// No description provided for @importWhereCharacters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {# character} other {# characters}}'**
  String importWhereCharacters(num count);

  /// No description provided for @importWhereGroup.
  ///
  /// In en, this message translates to:
  /// **'the group \"{name}\"'**
  String importWhereGroup(Object name);

  /// No description provided for @importWhereChat.
  ///
  /// In en, this message translates to:
  /// **'this chat'**
  String get importWhereChat;

  /// No description provided for @importReviewSummary.
  ///
  /// In en, this message translates to:
  /// **'{name} · {count, plural, one {# entry} other {# entries}} · ~{tokens, plural, one {# token} other {# tokens}}'**
  String importReviewSummary(num count, Object name, num tokens);

  /// No description provided for @importEntriesButton.
  ///
  /// In en, this message translates to:
  /// **'Import {count, plural, one {# entry} other {# entries}}'**
  String importEntriesButton(num count);

  /// No description provided for @importImportedNote.
  ///
  /// In en, this message translates to:
  /// **'Imported {count, plural, one {# entry} other {# entries}} into {where}.'**
  String importImportedNote(num count, Object where);

  /// No description provided for @importChooseFile.
  ///
  /// In en, this message translates to:
  /// **'Choose a lorebook file…'**
  String get importChooseFile;

  /// No description provided for @importFormatHint.
  ///
  /// In en, this message translates to:
  /// **'JSON from SillyTavern, Chub, NovelAI, AgnAI, RisuAI, or Front Porch — the format is detected automatically.'**
  String get importFormatHint;

  /// No description provided for @importDestNewWorld.
  ///
  /// In en, this message translates to:
  /// **'New World'**
  String get importDestNewWorld;

  /// No description provided for @importDestWorldHint.
  ///
  /// In en, this message translates to:
  /// **'Shared library — attach to any character, group, or chat.'**
  String get importDestWorldHint;

  /// No description provided for @importWorldName.
  ///
  /// In en, this message translates to:
  /// **'World name'**
  String get importWorldName;

  /// No description provided for @importWorldDescription.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get importWorldDescription;

  /// No description provided for @importDestCharacters.
  ///
  /// In en, this message translates to:
  /// **'Into character(s)'**
  String get importDestCharacters;

  /// No description provided for @importDestCharactersHint.
  ///
  /// In en, this message translates to:
  /// **'Becomes part of their card and travels with them.'**
  String get importDestCharactersHint;

  /// No description provided for @importDestGroup.
  ///
  /// In en, this message translates to:
  /// **'This group'**
  String get importDestGroup;

  /// No description provided for @importDestGroupHint.
  ///
  /// In en, this message translates to:
  /// **'Shared by everyone in the current group chat.'**
  String get importDestGroupHint;

  /// No description provided for @importDestChat.
  ///
  /// In en, this message translates to:
  /// **'This chat only'**
  String get importDestChat;

  /// No description provided for @importDestChatHint.
  ///
  /// In en, this message translates to:
  /// **'Try a book in one conversation without touching your library.'**
  String get importDestChatHint;

  /// No description provided for @directorAutoChatDelayAria.
  ///
  /// In en, this message translates to:
  /// **'Auto-chat delay in seconds'**
  String get directorAutoChatDelayAria;

  /// No description provided for @directorPauseAutoChatTooltip.
  ///
  /// In en, this message translates to:
  /// **'Pause auto-chat; Resume picks up the turns left'**
  String get directorPauseAutoChatTooltip;

  /// No description provided for @directorResumePausedTooltip.
  ///
  /// In en, this message translates to:
  /// **'Pick the paused run back up'**
  String get directorResumePausedTooltip;

  /// No description provided for @directorAutoChatStartTooltip.
  ///
  /// In en, this message translates to:
  /// **'Let the cast keep talking on their own'**
  String get directorAutoChatStartTooltip;

  /// No description provided for @directorPauseAutoChat.
  ///
  /// In en, this message translates to:
  /// **'Pause auto-chat'**
  String get directorPauseAutoChat;

  /// No description provided for @directorResumeAutoChat.
  ///
  /// In en, this message translates to:
  /// **'Resume auto-chat'**
  String get directorResumeAutoChat;

  /// No description provided for @directorResumeAutoChatLeft.
  ///
  /// In en, this message translates to:
  /// **'Resume auto-chat ({turnsLeft} left)'**
  String directorResumeAutoChatLeft(Object turnsLeft);

  /// No description provided for @directorAutoChat.
  ///
  /// In en, this message translates to:
  /// **'Auto-chat'**
  String get directorAutoChat;

  /// No description provided for @directorStopAutoChatTooltip.
  ///
  /// In en, this message translates to:
  /// **'End this auto-chat run'**
  String get directorStopAutoChatTooltip;

  /// No description provided for @directorStopAutoChat.
  ///
  /// In en, this message translates to:
  /// **'Stop auto-chat'**
  String get directorStopAutoChat;

  /// No description provided for @directorStepInTooltip.
  ///
  /// In en, this message translates to:
  /// **'Walk back into the scene; a character greets you'**
  String get directorStepInTooltip;

  /// No description provided for @directorStepOutTooltip.
  ///
  /// In en, this message translates to:
  /// **'Leave the scene to direct it; the cast keeps talking'**
  String get directorStepOutTooltip;

  /// No description provided for @directorYouSteppedOut.
  ///
  /// In en, this message translates to:
  /// **'You stepped out to direct'**
  String get directorYouSteppedOut;

  /// No description provided for @directorMemberLeft.
  ///
  /// In en, this message translates to:
  /// **'{name} left the scene'**
  String directorMemberLeft(Object name);

  /// No description provided for @directorCueShort.
  ///
  /// In en, this message translates to:
  /// **'Cue'**
  String get directorCueShort;

  /// No description provided for @directorBeats.
  ///
  /// In en, this message translates to:
  /// **'Beats'**
  String get directorBeats;

  /// No description provided for @directorCueHeldTitle.
  ///
  /// In en, this message translates to:
  /// **'Queued to speak next — click to cancel'**
  String get directorCueHeldTitle;

  /// No description provided for @directorCueHoldTitle.
  ///
  /// In en, this message translates to:
  /// **'Hold {name} for the next turn'**
  String directorCueHoldTitle(Object name);

  /// No description provided for @directorGoalPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Scene goal: where should the scene go?'**
  String get directorGoalPlaceholder;

  /// No description provided for @directorAutoChatRunAria.
  ///
  /// In en, this message translates to:
  /// **'Auto-chat run length'**
  String get directorAutoChatRunAria;

  /// No description provided for @directorTurnsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {# turn} other {# turns}}'**
  String directorTurnsCount(num count);

  /// No description provided for @directorTurnsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count} left'**
  String directorTurnsLeft(Object count);

  /// No description provided for @avatarGalleryTitle.
  ///
  /// In en, this message translates to:
  /// **'Avatar Gallery — {name}'**
  String avatarGalleryTitle(Object name);

  /// No description provided for @pocketsGateConfirmWithName.
  ///
  /// In en, this message translates to:
  /// **'Turn off Pockets & Wardrobe for {name}? There is no catch-up mechanic implemented. If you turn this off, their current inventory and wardrobe will be retained but no longer tracked — changes in the chat will not be reflected when you turn it back on. Are you sure you want to do this?'**
  String pocketsGateConfirmWithName(Object name);

  /// No description provided for @journalToggleLabel.
  ///
  /// In en, this message translates to:
  /// **'Journal (memories + recap)'**
  String get journalToggleLabel;

  /// No description provided for @journalIntervalLabel.
  ///
  /// In en, this message translates to:
  /// **'Every (msgs)'**
  String get journalIntervalLabel;

  /// No description provided for @chaosPressureStat.
  ///
  /// In en, this message translates to:
  /// **'Pressure'**
  String get chaosPressureStat;

  /// No description provided for @chaosEventReadySuffix.
  ///
  /// In en, this message translates to:
  /// **' · event ready'**
  String get chaosEventReadySuffix;

  /// No description provided for @chaosAllowNsfw.
  ///
  /// In en, this message translates to:
  /// **'Allow NSFW events'**
  String get chaosAllowNsfw;

  /// No description provided for @chaosSettlingDown.
  ///
  /// In en, this message translates to:
  /// **'Settling down: no events for {cooldownTurns} more {cooldownTurns, plural, one {message} other {messages}}.'**
  String chaosSettlingDown(num cooldownTurns);

  /// No description provided for @chaosBaseLine.
  ///
  /// In en, this message translates to:
  /// **'Base: {base}% · +{growth}% per turn · cap: 100%'**
  String chaosBaseLine(Object base, Object growth);

  /// No description provided for @journalUpdatesReady.
  ///
  /// In en, this message translates to:
  /// **'Journal updates ready'**
  String get journalUpdatesReady;

  /// No description provided for @journalProposalsWaiting.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {# proposal waiting} other {# proposals waiting}}. Tap to review.'**
  String journalProposalsWaiting(num count);

  /// No description provided for @objCheckingTag.
  ///
  /// In en, this message translates to:
  /// **' · checking…'**
  String get objCheckingTag;

  /// No description provided for @objCheckingCompletion.
  ///
  /// In en, this message translates to:
  /// **'Checking objective & task completion…'**
  String get objCheckingCompletion;

  /// No description provided for @nsfwTasksLabel.
  ///
  /// In en, this message translates to:
  /// **'NSFW tasks'**
  String get nsfwTasksLabel;

  /// No description provided for @generateTasksButton.
  ///
  /// In en, this message translates to:
  /// **'Generate tasks'**
  String get generateTasksButton;

  /// No description provided for @taskCountAria.
  ///
  /// In en, this message translates to:
  /// **'Task count'**
  String get taskCountAria;

  /// No description provided for @addTaskManualPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Add a task manually…'**
  String get addTaskManualPlaceholder;

  /// No description provided for @goalPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Set a goal for this character…'**
  String get goalPlaceholder;

  /// No description provided for @objectivesClearButton.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get objectivesClearButton;

  /// No description provided for @objectivesAddButton.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get objectivesAddButton;

  /// No description provided for @objectivesTaskRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get objectivesTaskRemove;

  /// No description provided for @objectivesMakePrimary.
  ///
  /// In en, this message translates to:
  /// **'Make primary'**
  String get objectivesMakePrimary;

  /// No description provided for @objectivesEmptyTag.
  ///
  /// In en, this message translates to:
  /// **'none'**
  String get objectivesEmptyTag;

  /// No description provided for @oneShotModeAria.
  ///
  /// In en, this message translates to:
  /// **'One-Shot Eval mode'**
  String get oneShotModeAria;

  /// No description provided for @sidebarResetTooltip.
  ///
  /// In en, this message translates to:
  /// **'Restore the shipped sidebar order'**
  String get sidebarResetTooltip;

  /// No description provided for @castFocus.
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get castFocus;

  /// No description provided for @fixationChipHeader.
  ///
  /// In en, this message translates to:
  /// **'Current fixation'**
  String get fixationChipHeader;

  /// No description provided for @fixationFixated.
  ///
  /// In en, this message translates to:
  /// **'Fixated'**
  String get fixationFixated;

  /// No description provided for @tierDevoted.
  ///
  /// In en, this message translates to:
  /// **'Devoted'**
  String get tierDevoted;

  /// No description provided for @tierEnamored.
  ///
  /// In en, this message translates to:
  /// **'Enamored'**
  String get tierEnamored;

  /// No description provided for @tierInseparable.
  ///
  /// In en, this message translates to:
  /// **'Inseparable'**
  String get tierInseparable;

  /// No description provided for @tierIntimate.
  ///
  /// In en, this message translates to:
  /// **'Intimate'**
  String get tierIntimate;

  /// No description provided for @tierClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get tierClose;

  /// No description provided for @tierAmiable.
  ///
  /// In en, this message translates to:
  /// **'Amiable'**
  String get tierAmiable;

  /// No description provided for @tierFriendly.
  ///
  /// In en, this message translates to:
  /// **'Friendly'**
  String get tierFriendly;

  /// No description provided for @tierWarm.
  ///
  /// In en, this message translates to:
  /// **'Warm'**
  String get tierWarm;

  /// No description provided for @tierReceptive.
  ///
  /// In en, this message translates to:
  /// **'Receptive'**
  String get tierReceptive;

  /// No description provided for @tierCordial.
  ///
  /// In en, this message translates to:
  /// **'Cordial'**
  String get tierCordial;

  /// No description provided for @tierNeutral.
  ///
  /// In en, this message translates to:
  /// **'Neutral'**
  String get tierNeutral;

  /// No description provided for @tierReserved.
  ///
  /// In en, this message translates to:
  /// **'Reserved'**
  String get tierReserved;

  /// No description provided for @tierCool.
  ///
  /// In en, this message translates to:
  /// **'Cool'**
  String get tierCool;

  /// No description provided for @tierUnimpressed.
  ///
  /// In en, this message translates to:
  /// **'Unimpressed'**
  String get tierUnimpressed;

  /// No description provided for @tierAnnoyed.
  ///
  /// In en, this message translates to:
  /// **'Annoyed'**
  String get tierAnnoyed;

  /// No description provided for @tierDisliked.
  ///
  /// In en, this message translates to:
  /// **'Disliked'**
  String get tierDisliked;

  /// No description provided for @tierHostile.
  ///
  /// In en, this message translates to:
  /// **'Hostile'**
  String get tierHostile;

  /// No description provided for @tierAdversarial.
  ///
  /// In en, this message translates to:
  /// **'Adversarial'**
  String get tierAdversarial;

  /// No description provided for @tierDisdain.
  ///
  /// In en, this message translates to:
  /// **'Disdain'**
  String get tierDisdain;

  /// No description provided for @tierContempt.
  ///
  /// In en, this message translates to:
  /// **'Contempt'**
  String get tierContempt;

  /// No description provided for @tierVitriolic.
  ///
  /// In en, this message translates to:
  /// **'Vitriolic'**
  String get tierVitriolic;

  /// No description provided for @tierSoulmateDevoted.
  ///
  /// In en, this message translates to:
  /// **'Soulmate / Devoted'**
  String get tierSoulmateDevoted;

  /// No description provided for @tierLifePartner.
  ///
  /// In en, this message translates to:
  /// **'Life Partner'**
  String get tierLifePartner;

  /// No description provided for @tierDeeplyAttached.
  ///
  /// In en, this message translates to:
  /// **'Deeply Attached'**
  String get tierDeeplyAttached;

  /// No description provided for @tierDisappointed.
  ///
  /// In en, this message translates to:
  /// **'Disappointed'**
  String get tierDisappointed;

  /// No description provided for @tierFractured.
  ///
  /// In en, this message translates to:
  /// **'Fractured'**
  String get tierFractured;

  /// No description provided for @tierBrokenTrust.
  ///
  /// In en, this message translates to:
  /// **'Broken Trust'**
  String get tierBrokenTrust;

  /// No description provided for @tierDeepResentment.
  ///
  /// In en, this message translates to:
  /// **'Deep Resentment'**
  String get tierDeepResentment;

  /// No description provided for @tierBlindTrust.
  ///
  /// In en, this message translates to:
  /// **'Blind Trust'**
  String get tierBlindTrust;

  /// No description provided for @tierImplicitTrust.
  ///
  /// In en, this message translates to:
  /// **'Implicit Trust'**
  String get tierImplicitTrust;

  /// No description provided for @tierDeeplyTrusting.
  ///
  /// In en, this message translates to:
  /// **'Deeply Trusting'**
  String get tierDeeplyTrusting;

  /// No description provided for @tierConfidentTrust.
  ///
  /// In en, this message translates to:
  /// **'Confident Trust'**
  String get tierConfidentTrust;

  /// No description provided for @tierTrusting.
  ///
  /// In en, this message translates to:
  /// **'Trusting'**
  String get tierTrusting;

  /// No description provided for @tierLeaningPositive.
  ///
  /// In en, this message translates to:
  /// **'Leaning Positive'**
  String get tierLeaningPositive;

  /// No description provided for @tierWarming.
  ///
  /// In en, this message translates to:
  /// **'Warming'**
  String get tierWarming;

  /// No description provided for @tierCautious.
  ///
  /// In en, this message translates to:
  /// **'Cautious'**
  String get tierCautious;

  /// No description provided for @tierGuarded.
  ///
  /// In en, this message translates to:
  /// **'Guarded'**
  String get tierGuarded;

  /// No description provided for @tierSkeptical.
  ///
  /// In en, this message translates to:
  /// **'Skeptical'**
  String get tierSkeptical;

  /// No description provided for @tierWary.
  ///
  /// In en, this message translates to:
  /// **'Wary'**
  String get tierWary;

  /// No description provided for @tierSuspicious.
  ///
  /// In en, this message translates to:
  /// **'Suspicious'**
  String get tierSuspicious;

  /// No description provided for @tierDistrustful.
  ///
  /// In en, this message translates to:
  /// **'Distrustful'**
  String get tierDistrustful;

  /// No description provided for @tierParanoid.
  ///
  /// In en, this message translates to:
  /// **'Paranoid'**
  String get tierParanoid;

  /// No description provided for @tierUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get tierUnknown;

  /// No description provided for @heatTierCool.
  ///
  /// In en, this message translates to:
  /// **'Cool'**
  String get heatTierCool;

  /// No description provided for @heatTierWarming.
  ///
  /// In en, this message translates to:
  /// **'Warming'**
  String get heatTierWarming;

  /// No description provided for @heatTierBuilding.
  ///
  /// In en, this message translates to:
  /// **'Building'**
  String get heatTierBuilding;

  /// No description provided for @heatTierClimbing.
  ///
  /// In en, this message translates to:
  /// **'Climbing'**
  String get heatTierClimbing;

  /// No description provided for @heatTierClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get heatTierClose;

  /// No description provided for @heatTierOnTheEdge.
  ///
  /// In en, this message translates to:
  /// **'On the edge'**
  String get heatTierOnTheEdge;

  /// No description provided for @arousalTierFeverish.
  ///
  /// In en, this message translates to:
  /// **'Feverish'**
  String get arousalTierFeverish;

  /// No description provided for @arousalTierEcstatic.
  ///
  /// In en, this message translates to:
  /// **'Ecstatic'**
  String get arousalTierEcstatic;

  /// No description provided for @arousalTierOverwhelming.
  ///
  /// In en, this message translates to:
  /// **'Overwhelming'**
  String get arousalTierOverwhelming;

  /// No description provided for @arousalTierOvercome.
  ///
  /// In en, this message translates to:
  /// **'Overcome'**
  String get arousalTierOvercome;

  /// No description provided for @arousalTierIntense.
  ///
  /// In en, this message translates to:
  /// **'Intense'**
  String get arousalTierIntense;

  /// No description provided for @arousalTierAroused.
  ///
  /// In en, this message translates to:
  /// **'Aroused'**
  String get arousalTierAroused;

  /// No description provided for @arousalTierStimulated.
  ///
  /// In en, this message translates to:
  /// **'Stimulated'**
  String get arousalTierStimulated;

  /// No description provided for @arousalTierInterested.
  ///
  /// In en, this message translates to:
  /// **'Interested'**
  String get arousalTierInterested;

  /// No description provided for @arousalTierAware.
  ///
  /// In en, this message translates to:
  /// **'Aware'**
  String get arousalTierAware;

  /// No description provided for @arousalTierNoticed.
  ///
  /// In en, this message translates to:
  /// **'Noticed'**
  String get arousalTierNoticed;

  /// No description provided for @arousalTierNeutral.
  ///
  /// In en, this message translates to:
  /// **'Neutral'**
  String get arousalTierNeutral;

  /// No description provided for @arousalTierDisinterested.
  ///
  /// In en, this message translates to:
  /// **'Disinterested'**
  String get arousalTierDisinterested;

  /// No description provided for @arousalTierApathetic.
  ///
  /// In en, this message translates to:
  /// **'Apathetic'**
  String get arousalTierApathetic;

  /// No description provided for @arousalTierDistant.
  ///
  /// In en, this message translates to:
  /// **'Distant'**
  String get arousalTierDistant;

  /// No description provided for @arousalTierCold.
  ///
  /// In en, this message translates to:
  /// **'Cold'**
  String get arousalTierCold;

  /// No description provided for @arousalTierRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get arousalTierRejected;

  /// No description provided for @arousalTierRepelled.
  ///
  /// In en, this message translates to:
  /// **'Repelled'**
  String get arousalTierRepelled;

  /// No description provided for @arousalTierRevolted.
  ///
  /// In en, this message translates to:
  /// **'Revolted'**
  String get arousalTierRevolted;

  /// No description provided for @arousalTierAbhorrent.
  ///
  /// In en, this message translates to:
  /// **'Abhorrent'**
  String get arousalTierAbhorrent;

  /// No description provided for @arousalTierLoathing.
  ///
  /// In en, this message translates to:
  /// **'Loathing'**
  String get arousalTierLoathing;

  /// No description provided for @arousalTierDeserted.
  ///
  /// In en, this message translates to:
  /// **'Deserted'**
  String get arousalTierDeserted;

  /// No description provided for @arousalTierUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get arousalTierUnknown;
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
