// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get settings => 'Settings';

  @override
  String get settingsSections => 'Settings sections';

  @override
  String get general => 'General';

  @override
  String get applicationSystem => 'Application & System';

  @override
  String get language => 'Language';

  @override
  String get interfaceLanguage => 'Interface language';

  @override
  String get generatedContentLanguage => 'Generated content language';

  @override
  String get speechRecognitionLanguage => 'Speech recognition language';

  @override
  String get automatic => 'Automatic';

  @override
  String get languageSupportPending =>
      'This choice will apply when language support is available.';

  @override
  String get saving => 'Saving…';

  @override
  String get saveError => 'Could not save. Please try again.';

  @override
  String get navHome => 'Home';

  @override
  String get navImageStudio => 'Image Studio';

  @override
  String get navStoop => 'The Stoop';

  @override
  String get navAiCreator => 'AI Character Creator';

  @override
  String get navCreateCharacter => 'Create Character';

  @override
  String get navCreateGroup => 'Create Group Chat';

  @override
  String get navManageModels => 'Manage Models';

  @override
  String get navUserPersona => 'User Persona';

  @override
  String get navWorlds => 'Worlds';

  @override
  String get navBackups => 'Backups & Restore';

  @override
  String get navDiscord => 'Join the Discord';

  @override
  String get navCoffee => 'Buy Me a Coffee ☕';

  @override
  String get navAccount => 'Account';

  @override
  String get logout => 'Log out';

  @override
  String get openMenu => 'Open menu';

  @override
  String get closeMenu => 'Close menu';

  @override
  String get loading => 'Loading';

  @override
  String get groupChats => 'Group chats';

  @override
  String get characters => 'Characters';

  @override
  String get noCharacters => 'No characters here.';

  @override
  String get emptyLibraryTitle => 'Get started by creating a new character!';

  @override
  String get createNew => 'Create New';

  @override
  String get importCard => 'Import Card';

  @override
  String get aiCreate => 'AI Create';

  @override
  String get bulkImport => 'Bulk Import';

  @override
  String get importByaf => 'Import BYAF';

  @override
  String get homeView => 'Home view';

  @override
  String get chatsView => 'Chats';

  @override
  String get porchStories => 'Porch Stories';

  @override
  String get searchCharacters => 'Search characters…';

  @override
  String get searchFolder => 'Search this folder...';

  @override
  String get searchNameTag => 'Search by name or tag...';

  @override
  String get sortCharacters => 'Sort characters';

  @override
  String get sortName => 'Name';

  @override
  String get sortRecent => 'Recent';

  @override
  String get sortMostMessages => 'Most messages';

  @override
  String get sortImportDate => 'Import date';

  @override
  String get searchScope => 'Search scope';

  @override
  String get whereToSearch => 'Where to search';

  @override
  String get scopeThisFolder => 'This folder';

  @override
  String get scopeSubfolders => '+ Subfolders';

  @override
  String get scopeEverywhere => 'Everywhere';

  @override
  String get scopeTopLevelOnly => 'Top level only';

  @override
  String get scopeThisFolderOnly => 'This Folder Only';

  @override
  String get scopeFolderSubfolders => 'Folder & Subfolders';

  @override
  String get scopeAllCharacters => 'All Characters';

  @override
  String get cardSize => 'Card size';

  @override
  String get refreshTooltip =>
      'Refresh character list (pick up external changes, e.g. Character Card Forge)';

  @override
  String get refreshMenuItem => 'Refresh list';

  @override
  String get multiSelectTooltip =>
      'Multi-select characters (for organizing, moving, etc.)';

  @override
  String get multiSelectMenuItem => 'Multi-select';

  @override
  String get organizeTooltip => 'Organize into folders';

  @override
  String get organizeMenuItem => 'Organize';

  @override
  String get newFolderCaps => 'New Folder';

  @override
  String get newSubfolderCaps => 'New Subfolder';

  @override
  String get importTooltip => 'Import or discover characters';

  @override
  String get importMenuCards => 'Import Cards';

  @override
  String get importMenuFolder => 'Import Folder';

  @override
  String get importMenuByaf => 'Import Backyard AI (.byaf)';

  @override
  String get importMenuPorch => 'Import .porch / .porchpack';

  @override
  String get moreLibraryActions => 'More library actions';

  @override
  String get importBusy => 'Importing…';

  @override
  String get importButton => '⬆ Import ▾';

  @override
  String get exportBusy => 'Exporting…';

  @override
  String get exportButton => '⬇ Export';

  @override
  String get cancelSelection => 'Cancel selection';

  @override
  String selectedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selected',
    );
    return '$_temp0';
  }

  @override
  String hiddenSelected(Object count) {
    return ' ($count hidden)';
  }

  @override
  String get selectAll => 'Select all';

  @override
  String get selectNone => 'Select none';

  @override
  String get moveButton => '📁 Move to folder';

  @override
  String get deleteButton => '🗑 Delete';

  @override
  String get moreActions => 'More actions';

  @override
  String countCharacters(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count characters',
      one: '$count character',
    );
    return '$_temp0';
  }

  @override
  String countGroups(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count groups',
      one: '$count group',
    );
    return '· $_temp0';
  }

  @override
  String countMembers(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '$count member',
    );
    return '$_temp0';
  }

  @override
  String get guest => 'Guest';

  @override
  String get turnRandom => 'Random';

  @override
  String get turnRoundRobin => 'Round Robin';

  @override
  String get menuStartNewChat => 'Start New Chat';

  @override
  String get menuManageChats => 'Manage Chats';

  @override
  String get menuEditCharacter => 'Edit Character';

  @override
  String get menuAiEnhance => 'AI Enhance';

  @override
  String get menuAvatarGallery => 'Avatar Gallery';

  @override
  String get menuDuplicateCharacter => 'Duplicate Character';

  @override
  String get menuUseAsPersona => 'Use as Persona';

  @override
  String get menuExportPng => 'Export PNG';

  @override
  String get menuExportJson => 'Export JSON';

  @override
  String get menuMoveFolderEllipsis => 'Move to Folder…';

  @override
  String get menuMoveFolder => 'Move to Folder';

  @override
  String get menuRemoveFromFolder => 'Remove from Folder';

  @override
  String get delete => 'Delete';

  @override
  String get menuEditGroup => 'Edit Group';

  @override
  String get menuDuplicateGroup => 'Duplicate Group';

  @override
  String get menuExtract => 'Extract Characters';

  @override
  String get menuRenameFolder => 'Rename Folder';

  @override
  String get menuDeleteFolderEllipsis => 'Delete Folder…';

  @override
  String get folderActionsTooltip => 'Folder actions (rename, delete)';

  @override
  String get create => 'Create';

  @override
  String get rename => 'Rename';

  @override
  String get close => 'Close';

  @override
  String get cancel => 'Cancel';

  @override
  String get ok => 'OK';

  @override
  String get newFolderTitle => 'New folder';

  @override
  String get newSubfolderTitle => 'New subfolder';

  @override
  String newSubfolderIn(Object folder) {
    return 'New subfolder in \"$folder\"';
  }

  @override
  String get renameFolderTitle => 'Rename folder';

  @override
  String get deleteFolderChoiceTitle => 'Delete Folder';

  @override
  String get deleteFolderOnly => 'Delete Folder Only';

  @override
  String get deleteFolderPlusChars => 'Delete Folder + Characters…';

  @override
  String get deleteFolderTitle => 'Delete folder';

  @override
  String deleteFolderMessage(Object name) {
    return 'Delete \"$name\"? Subfolders are also removed and the characters and groups inside move back to the root (the characters and groups themselves are kept).';
  }

  @override
  String get deleteFolderDeepTitle => 'Delete folder + characters';

  @override
  String deleteFolderDeepMessage(Object name) {
    return 'This will PERMANENTLY delete the folder \"$name\", its subfolders, and EVERY character inside them — cards, images, and chat histories. Group chats inside are kept and move back to the root. There is no undo and no recycle bin.';
  }

  @override
  String desktopDeleteFolderDeepMessage(
    num count,
    String hasSubfolders,
    Object name,
  ) {
    String _temp0 = intl.Intl.selectLogic(hasSubfolders, {
      'true': ', its subfolders,',
      'false': '',
      'other': '',
    });
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count characters',
      one: '$count character',
    );
    return 'This will PERMANENTLY delete the folder \"$name\"$_temp0 and ALL $_temp1 inside — their cards, image files, chat histories, and any linked worlds. There is no undo and no recycle bin.';
  }

  @override
  String get deleteEverything => 'Delete everything';

  @override
  String deleteSelectedTitle(num count, String kind) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count items',
      one: 'Delete $count item',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count characters',
      one: 'Delete $count character',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'items': '$_temp0',
      'characters': '$_temp1',
      'other': '',
    });
    return '$_temp2';
  }

  @override
  String deleteSelectedMessage(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selected items',
      one: '$count selected item',
    );
    return 'This will PERMANENTLY delete the $_temp0 — character cards, images, chat histories, and group chats (deleting a group keeps its member characters). There is no undo and no recycle bin.';
  }

  @override
  String deleteSelectedConfirm(Object count) {
    return 'Delete $count';
  }

  @override
  String get deleteCharTitle => 'Delete character';

  @override
  String get deleteCharTitleCaps => 'Delete Character';

  @override
  String deleteCharMessage(Object name) {
    return 'Permanently delete \"$name\" and its card, image and chat history? This cannot be undone.';
  }

  @override
  String get deleteGroupTitle => 'Delete group';

  @override
  String get deleteGroupTitleCaps => 'Delete Group';

  @override
  String deleteGroupMessage(Object name) {
    return 'Delete group \"$name\"? This removes the group and its chats (the member characters are not deleted).';
  }

  @override
  String get extractTitle => 'Extract characters';

  @override
  String extractMessage(Object name) {
    return 'Copy every member of \"$name\" into your library as independent characters?';
  }

  @override
  String get extractConfirm => 'Extract';

  @override
  String get collisionTitle => 'Character already exists';

  @override
  String collisionMulti(num count, Object name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count characters',
      one: '$count character',
    );
    return 'You already have $_temp0 named \"$name\". Keep both (add another), or replace one — replacing keeps that card\'s chat history.';
  }

  @override
  String collisionSingle(Object name) {
    return 'You already have a character named \"$name\". Keep both (add another copy), or replace the existing card and keep its chat history.';
  }

  @override
  String get keepBoth => 'Keep both';

  @override
  String get replaceExisting => 'Replace existing';

  @override
  String typeConfirmLabel(Object keyword) {
    return 'Type $keyword to confirm:';
  }

  @override
  String get deleteKeyword => 'DELETE';

  @override
  String personaPickTitle(Object subject) {
    return 'Start a new chat with $subject as…';
  }

  @override
  String get badgeRecommended => 'Recommended';

  @override
  String get badgeDefault => 'Default';

  @override
  String get noPersonas => 'No personas yet — your default will be used.';

  @override
  String get moveDialogTitle => 'Move to folder';

  @override
  String get moveNoFolderRoot => 'No folder (root)';

  @override
  String get moveDialogHome => 'Home (no folder)';

  @override
  String get moveRootSubtitle => 'Move back out to the library top level';

  @override
  String get noFoldersYet => 'No folders yet. Create one first.';

  @override
  String get noFoldersCreateBelow => 'No folders yet. Create one below.';

  @override
  String personaNotice(Object name) {
    return '\"$name\" is now a persona. Pick it under your personas to play as it.';
  }

  @override
  String moveCharTitle(Object name) {
    return 'Move \"$name\" to folder';
  }

  @override
  String get charDuplicated => 'Character duplicated successfully.';

  @override
  String get groupDuplicated => 'Group duplicated successfully.';

  @override
  String duplicateFailed(Object error) {
    return 'Failed to duplicate: $error';
  }

  @override
  String get importSuccess => 'Character imported successfully!';

  @override
  String importFailed(Object error) {
    return 'Import failed: $error';
  }

  @override
  String importedByaf(Object name, Object note) {
    return 'Imported \"$name\" from Backyard AI$note!';
  }

  @override
  String importedChatNote(String branch, Object chats, Object messages) {
    String _temp0 = intl.Intl.selectLogic(branch, {
      'none': '',
      'one': ' with $messages chat messages',
      'many': ' with $chats chats ($messages messages)',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String byafFailed(Object error) {
    return 'Failed to import .byaf: $error';
  }

  @override
  String get importByafTitle => 'Import Backyard AI';

  @override
  String get importDropped => 'Import dropped files';

  @override
  String importByafChars(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Backyard AI characters',
    );
    return 'Import $_temp0?';
  }

  @override
  String importCount(Object count) {
    return 'Import $count';
  }

  @override
  String get alsoImportHistory => 'Also import chat history';

  @override
  String get applyByafSettings => 'Apply Backyard model settings';

  @override
  String get importFromFolder => 'Import from folder';

  @override
  String get folderContains => 'This folder contains:';

  @override
  String openChatFailed(Object error) {
    return 'Could not open chat: $error';
  }

  @override
  String personaCreateFailed(Object error) {
    return 'Could not create the persona: $error';
  }

  @override
  String exportedTo(Object file) {
    return 'Exported to $file';
  }

  @override
  String exportFailed(Object error) {
    return 'Export failed: $error';
  }

  @override
  String get groupImportFailed =>
      'Group import failed — no members could be created.';

  @override
  String get noCharsInGroup => 'No characters found in this group.';

  @override
  String get emptyGroupExport => 'Cannot export empty group';

  @override
  String groupCardExported(Object file) {
    return 'Group card exported to $file';
  }

  @override
  String groupExportFailed(Object error) {
    return 'Group export failed: $error';
  }

  @override
  String deleteBulkTitle(num count, String kind) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count Characters',
      one: 'Delete $count Character',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count Groups',
      one: 'Delete $count Group',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count Items',
      one: 'Delete $count Item',
    );
    String _temp3 = intl.Intl.selectLogic(kind, {
      'characters': '$_temp0',
      'groups': '$_temp1',
      'items': '$_temp2',
      'other': '',
    });
    return '$_temp3?';
  }

  @override
  String deleteBulkMessage(num count, String hasHidden, Object hidden) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selected items',
      one: '$count selected item',
    );
    String _temp1 = intl.Intl.selectLogic(hasHidden, {
      'true': ' ($hidden of them hidden by your search or folder)',
      'false': '',
      'other': '',
    });
    return 'This will PERMANENTLY delete the $_temp0$_temp1 — character cards, image files, chat histories, any linked worlds, and group chats (a deleted group does NOT delete its member characters, but its chats are gone). There is no undo and no recycle bin.';
  }

  @override
  String deletingProgress(Object done, Object total) {
    return 'Deleting… $done of $total';
  }

  @override
  String deletedItems(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '$count item',
    );
    return 'Deleted $_temp0.';
  }

  @override
  String extractedIndividuals(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count characters as individuals',
      one: '$count character as an individual',
    );
    return 'Extracted $_temp0.';
  }

  @override
  String get startNewChatPlus => '+ Start new chat';

  @override
  String get noPastChats => 'No previous chats found.';

  @override
  String sessionMsgs(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count msgs',
    );
    return '$_temp0';
  }

  @override
  String get deleteChatTooltip => 'Delete chat';

  @override
  String get deleteChatTitle => 'Delete Chat?';

  @override
  String deleteChatMessage(Object preview) {
    return 'This will permanently delete this chat and all its messages.\n\n\"$preview\"';
  }

  @override
  String get editSessionTooltip => 'Edit name & description';

  @override
  String get editSessionTitle => 'Edit Chat Session';

  @override
  String get installHintTitle => 'Install Front Porch';

  @override
  String get installHintBody =>
      'Add it to your home screen for a full-screen, app-like experience.';

  @override
  String get installBtn => 'Install';

  @override
  String get dismiss => 'Dismiss';

  @override
  String get loadFailed => 'Failed to load characters';

  @override
  String get openChatFailedHook => 'Could not open chat';

  @override
  String get openGroupFailed => 'Could not open group';

  @override
  String get startChatFailed => 'Could not start the chat';

  @override
  String get createFolderFailed => 'Could not create folder';

  @override
  String get renameFolderFailed => 'Could not rename folder';

  @override
  String get deleteFolderFailed => 'Could not delete folder';

  @override
  String get duplicateFailedHook => 'Could not duplicate';

  @override
  String get deleteFailedHook => 'Could not delete';

  @override
  String get moveFailed => 'Could not move';

  @override
  String get deleteSelectionFailed => 'Could not delete selection';

  @override
  String get extractFailed => 'Could not extract characters';

  @override
  String extractedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count characters',
      one: '$count character',
    );
    return 'Extracted $_temp0 into your library.';
  }

  @override
  String importChatsTitle(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Backyard chats',
      one: '$count Backyard chat',
    );
    return 'Import these $_temp0 as…';
  }

  @override
  String importSummary(Object failed, Object ok) {
    return 'Imported $ok, failed $failed. PNG (V2), .json and .byaf are supported.';
  }

  @override
  String get noImportableCards =>
      'No PNG (V2), .json or .byaf cards found to import.';

  @override
  String porchAndMore(Object count) {
    return ' and $count more';
  }

  @override
  String exportNotice(num count, Object file, String hasGroups) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count characters',
      one: '$count character',
    );
    String _temp1 = intl.Intl.selectLogic(hasGroups, {
      'true': ' Groups were left out.',
      'false': '',
      'other': '',
    });
    return 'Saved $_temp0 to $file.$_temp1';
  }

  @override
  String importNotice(num chats, num count, String hasChats) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count characters',
      one: '$count character',
    );
    String _temp1 = intl.Intl.pluralLogic(
      chats,
      locale: localeName,
      other: '$count chats',
      one: '$count chat',
    );
    String _temp2 = intl.Intl.selectLogic(hasChats, {
      'true': ' with $_temp1',
      'false': '',
      'other': '',
    });
    return 'Imported $_temp0$_temp2.';
  }

  @override
  String skippedNotice(Object count, Object names) {
    return 'Skipped $count you already have: $names.';
  }

  @override
  String get noCharsInFiles => 'Those files held no characters.';

  @override
  String get exportIncomplete => 'The export didn’t finish. Try again.';

  @override
  String porchImportFailed(Object name) {
    return '“$name” couldn’t be imported. Try again.';
  }

  @override
  String get sessionExpiredSend =>
      'Your web session has expired. Sign in again on this device, then tap Try again.';

  @override
  String appProblemRetry(Object error) {
    return 'Front Porch AI ran into a problem on your computer ($error). Check it is still running, then tap Try again.';
  }

  @override
  String messageRejected(Object error) {
    return 'Front Porch AI would not accept that message: $error';
  }

  @override
  String get unreachable =>
      'Couldn\'t reach Front Porch AI. Check the app is still open on your computer and that this device is still on the same network, then tap Try again.';

  @override
  String get sessionEnded =>
      'Your web session has ended. Please sign in again.';

  @override
  String chatOpenFailed(Object error) {
    return 'Front Porch AI could not open this chat: $error';
  }

  @override
  String actionFailedLead(Object what) {
    return 'Couldn\'t $what.';
  }

  @override
  String get actionSessionSuffix =>
      'Your web session has expired — sign in again on this device.';

  @override
  String actionServerSuffix(Object error) {
    return 'Front Porch AI ran into a problem on your computer ($error). Check it is still running, then try again.';
  }

  @override
  String get actionNoAnswerSuffix =>
      'Front Porch AI didn\'t answer — check the app is still open on your computer and this device is on the same network, then try again.';

  @override
  String get whatRegenerate => 'regenerate that reply';

  @override
  String get whatContinue => 'continue that reply';

  @override
  String get whatDeleteMessage => 'delete that message';

  @override
  String get whatSwipe => 'swipe that reply';

  @override
  String get whatSaveEdit => 'save your edit';

  @override
  String get send => 'Send';

  @override
  String get stop => 'Stop';

  @override
  String get stopGeneration => 'Stop Generation';

  @override
  String get sendMessageTooltip => 'Send message';

  @override
  String get sendDirectorTooltip => 'Send director note';

  @override
  String get noApiConnection => 'No API connection';

  @override
  String get placeholderMessage => 'Message…';

  @override
  String get placeholderDirect => 'Direct the scene…';

  @override
  String get desktopHintType => 'Type a message...';

  @override
  String get desktopHintDirect => 'Direct the scene...';

  @override
  String get regenerate => 'Regenerate';

  @override
  String get desktopContinueGeneration => 'Continue generation';

  @override
  String get generateReply => 'Generate reply';

  @override
  String generateReplyTooltip(Object shortcut) {
    return 'Generate reply ($shortcut)';
  }

  @override
  String get regenMainTooltip =>
      'Regenerate main character (removes the NPC’s reply)';

  @override
  String get previous => 'Previous';

  @override
  String get nextGreet => 'Next greet';

  @override
  String get nextSwipe => 'Next / new swipe';

  @override
  String get selectGreet => 'Select greet';

  @override
  String get selectVariant => 'Select variant';

  @override
  String get edit => 'Edit';

  @override
  String get editMessageTooltip => 'Edit message';

  @override
  String get back => 'Back';

  @override
  String get toggleSidebar => 'Toggle sidebar';

  @override
  String get chatTitleFallback => 'Chat';

  @override
  String get noCharacterSelected => 'No character selected.';

  @override
  String get chooseCharacter => 'Choose a character';

  @override
  String get tryAgain => 'Try again';

  @override
  String get sending => 'Sending…';

  @override
  String stillNotSent(Object text) {
    return 'Still here, not sent: “$text”';
  }

  @override
  String get deleteMessageTitle => 'Delete Message';

  @override
  String get deleteMessageConfirm =>
      'This can\'t be undone. Are you sure you want to delete this message?';

  @override
  String get regenNote =>
      'Optional note for this swipe. Leave blank to just try again.';

  @override
  String get regenPlaceholder => 'why this take was wrong — optional';

  @override
  String get regenLookup => 'Look this up';

  @override
  String get whereToLook => 'Where to look';

  @override
  String get lookupPlaceholder => 'the exact words to look up — optional';

  @override
  String get webChip => 'Web';

  @override
  String get wikiChip => 'Wiki';

  @override
  String get discardUnsaved => 'Discard unsaved changes?';

  @override
  String get editMessageTitle => 'Edit Message';

  @override
  String get thinkingToggle => '💭 Thinking';

  @override
  String get editReasoningLabel => 'Edit model reasoning (no tags needed)';

  @override
  String get reasoningPlaceholder => 'Model reasoning / chain-of-thought…';

  @override
  String get messageLabel => 'Message';

  @override
  String get messagePlaceholder =>
      'Message text…  \"dialogue\" and *actions* are highlighted';

  @override
  String charCountShort(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chars',
    );
    return '$_temp0';
  }

  @override
  String charCountLong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count characters',
    );
    return '$_temp0';
  }

  @override
  String get unsavedSuffix => ' · Unsaved';

  @override
  String get editFooter => 'Esc cancel · ⌘/Ctrl+Enter save';

  @override
  String get deleteGroupFailedHook => 'Could not delete group';

  @override
  String desktopDeleteDeepTitle(num count, Object name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Characters',
    );
    return 'Delete \"$name\" & $_temp0?';
  }

  @override
  String get updateAvailableTooltip => 'Update available!';

  @override
  String dropToMoveHere(Object count) {
    return 'Drop to move $count here';
  }

  @override
  String get sessionNameLabel => 'Session Name';

  @override
  String get sessionNameHint => 'e.g. \"Adventure in the forest\"';

  @override
  String get sessionDescriptionLabel => 'Description';

  @override
  String get sessionDescriptionHint => 'Optional — appears under the timestamp';

  @override
  String continueChatTitle(Object name) {
    return 'Continue a chat with $name?';
  }

  @override
  String badgeTotal(Object count) {
    return '$count total';
  }

  @override
  String badgeUser(Object count) {
    return '$count user';
  }

  @override
  String get noCardsInFolder =>
      'No character cards (.png) or Backyard AI files (.byaf) found in the selected folder.';

  @override
  String bulkImportPartial(Object failed, num imported) {
    String _temp0 = intl.Intl.pluralLogic(
      imported,
      locale: localeName,
      other: '$imported characters',
      one: '$imported character',
    );
    return 'Imported $_temp0 ($failed failed)';
  }

  @override
  String bulkImportDone(num imported) {
    String _temp0 = intl.Intl.pluralLogic(
      imported,
      locale: localeName,
      other: '$imported characters',
      one: '$imported character',
    );
    return 'Imported $_temp0 successfully!';
  }

  @override
  String get startingImport => 'Starting import...';

  @override
  String importingProgress(Object current, Object total) {
    return 'Importing $current of $total...';
  }

  @override
  String statImported(Object count) {
    return '$count imported';
  }

  @override
  String get cancelling => 'Cancelling...';

  @override
  String deleteCharBody(Object name) {
    return 'Are you sure you want to delete \"$name\"?\n\nThis will permanently remove the character card and its image file. This action cannot be undone.';
  }

  @override
  String characterDeleted(Object name) {
    return '$name has been deleted.';
  }

  @override
  String deleteGroupBody(Object name) {
    return 'Delete group \"$name\"?\n\nThe characters themselves will NOT be deleted.';
  }

  @override
  String get folderNameHint => 'Folder name...';

  @override
  String deleteFolderDeepBody(num count, String hasSubfolders, Object name) {
    String _temp0 = intl.Intl.selectLogic(hasSubfolders, {
      'true': ', its subfolders,',
      'false': '',
      'other': '',
    });
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count characters',
      one: '$count character',
    );
    return 'This will PERMANENTLY delete the folder \"$name\"$_temp0 and ALL $_temp1 inside — their cards, image files, chat histories, and any linked worlds. There is no undo and no recycle bin.';
  }

  @override
  String get byafBatchNote =>
      'Each .byaf will be imported as a character card. (No per-file preview is shown for batch imports.)';

  @override
  String get byafSettingsSubtitle =>
      'Each import uses its archive\'s sampler values (temperature, min-p, …) for the imported chat';

  @override
  String folderImportPngCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count character cards (V2 PNG)',
      one: '$count character card (V2 PNG)',
    );
    return '$_temp0';
  }

  @override
  String folderImportByafCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Backyard AI files (.byaf)',
      one: '$count Backyard AI file (.byaf)',
    );
    return '$_temp0';
  }

  @override
  String get alsoImportHistoryTheirs => 'also import their chat history';

  @override
  String get applySettingsTheirs => 'apply their Backyard model settings';

  @override
  String folderItemCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '$count item',
    );
    return '$_temp0';
  }

  @override
  String get folderNameHintPlain => 'Folder name';

  @override
  String movedOutOfFolder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '$count item',
    );
    return 'Moved $_temp0 out of the folder';
  }

  @override
  String movedToFolder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '$count item',
    );
    return 'Moved $_temp0 to folder';
  }

  @override
  String moveSelectionTitle(
    num count,
    String hasHidden,
    Object hidden,
    String kind,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count characters',
      one: '$count character',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count groups',
      one: '$count group',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'characters': '$_temp0',
      'groups': '$_temp1',
      'items': '$count items',
      'other': '',
    });
    String _temp3 = intl.Intl.selectLogic(hasHidden, {
      'true': ' ($hidden hidden)',
      'false': '',
      'other': '',
    });
    return 'Move $_temp2 to folder$_temp3';
  }

  @override
  String personaCreated(Object name) {
    return '\"$name\" is now a persona. Pick it in Personas to play as it.';
  }

  @override
  String get nothingToExport => 'Nothing to export';

  @override
  String get pickAtLeastOne =>
      'Pick at least one character. Groups can’t be exported to a .porch file yet.';

  @override
  String get exportingCharacters => 'Exporting characters';

  @override
  String get exportFailedWords =>
      'The export didn’t finish. Try again; if it keeps failing, export fewer characters at a time.';

  @override
  String get saveCharactersDlg => 'Save characters';

  @override
  String get importPorchDlg => 'Import Front Porch characters';

  @override
  String get importingCharacters => 'Importing characters';

  @override
  String get importFailedWords =>
      'The import didn’t finish. Try again; if it keeps failing, import fewer files at a time.';

  @override
  String get nothingNewImported => 'Nothing new imported';

  @override
  String get charactersImported => 'Characters imported';

  @override
  String get startingStatus => 'Starting…';

  @override
  String get finishingStatus => 'Finishing…';

  @override
  String progressLine(Object done, Object name, Object total) {
    return '$name ($done of $total)';
  }

  @override
  String workStoppedTitle(Object title) {
    return '$title stopped';
  }

  @override
  String get exportCharCardDlg => 'Export Character Card';

  @override
  String get exportCharJsonDlg => 'Export Character Card (JSON)';

  @override
  String groupPartialImport(Object failed, Object name, num success) {
    String _temp0 = intl.Intl.pluralLogic(
      success,
      locale: localeName,
      other: '$success member(s)',
      one: '$success member(s)',
    );
    return 'Partially imported group \"$name\": $_temp0 succeeded, $failed failed. The group shell was created with the successful members only (their data + private avatars are fully usable; use \"Separate to my library\" to extract any as solo characters).';
  }

  @override
  String get exportGroupCardDlg => 'Export Group Card';

  @override
  String get suggestActionsThinking => 'Thinking...';

  @override
  String get suggestActionsLabel => 'Suggest actions';

  @override
  String get suggestPillTooltip =>
      'Click to put it in your message box. Hold to send it now.';

  @override
  String get inspectPromptTooltip => 'Inspect prompt';

  @override
  String get otherWordsTooltip => 'Other words';

  @override
  String get deletePermanently => 'Delete Permanently';

  @override
  String get whatSwitchGreetings => 'switch greetings';

  @override
  String get editChangesKept => 'Your changes are still here.';

  @override
  String groupImported(num count, Object name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
    );
    return 'Imported group \"$name\" with $_temp0!';
  }

  @override
  String statFailed(Object count) {
    return '$count failed';
  }

  @override
  String folderDeleteChoice(
    num chars,
    num groups,
    String hasGroups,
    Object name,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      chars,
      locale: localeName,
      other: '$chars characters',
      one: '$chars character',
    );
    String _temp1 = intl.Intl.pluralLogic(
      groups,
      locale: localeName,
      other: '$groups groups',
      one: '$groups group',
    );
    String _temp2 = intl.Intl.selectLogic(hasGroups, {
      'true': ' and $_temp1',
      'false': '',
      'other': '',
    });
    String _temp3 = intl.Intl.selectLogic(hasGroups, {
      'true': '; groups are kept and return to the top level',
      'false': '',
      'other': '',
    });
    return 'Delete \"$name\"?\n\n• Delete Folder Only: the $_temp0$_temp2 inside return to the top level.\n• Delete Folder + Characters: PERMANENTLY deletes the folder AND every character inside it (including subfolders)$_temp3.';
  }

  @override
  String get continueAction => 'Continue';

  @override
  String get save => 'Save';
}
