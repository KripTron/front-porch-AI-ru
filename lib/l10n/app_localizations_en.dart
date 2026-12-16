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

  @override
  String get sidebarToggleBar => 'Toggle Sidebar';

  @override
  String hostSubtitleCharacters(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count characters',
      one: '$count character',
    );
    return '$_temp0';
  }

  @override
  String hostSubtitleWithTurn(num count, Object turnOrder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count characters',
      one: '$count character',
    );
    return '$_temp0 • $turnOrder';
  }

  @override
  String get sidebarResetToDefault => 'Reset to default';

  @override
  String get sidebarResetTitleDesktop => 'Reset sidebar to default?';

  @override
  String get sidebarResetBodyDesktop =>
      'Your sidebar order is shared by all chats. Resetting puts every section and accordion leaf back in the order the app shipped with, and the arrangement you set is lost.';

  @override
  String get sidebarResetConfirmWeb =>
      'Reset the sidebar to its shipped order? Your arrangement is shared by all chats and will be lost.';

  @override
  String get sidebarKeepMine => 'Keep mine';

  @override
  String get sidebarResetAction => 'Reset';

  @override
  String get sidebarLockLayout => 'Lock layout';

  @override
  String get sidebarLayoutLocked => 'Layout locked';

  @override
  String get sidebarLockTooltipLocked => 'Allow dragging the sidebar again';

  @override
  String get sidebarLockTooltipUnlocked =>
      'Stop the sidebar from being dragged by accident';

  @override
  String get sidebarDragToReorder => 'Drag to reorder';

  @override
  String get sidebarMainSettings => 'Main Settings';

  @override
  String get sidebarMenuChatSettings => 'Chat Settings';

  @override
  String get sidebarMenuModelSettings => 'Model Settings';

  @override
  String get sidebarMenuUiSettings => 'UI Settings';

  @override
  String get sidebarMenuTtsSettings => 'TTS Settings';

  @override
  String get sidebarMenuEditGroup => 'Edit group…';

  @override
  String get portraitNextLook => 'Next look';

  @override
  String get portraitPrevLook => 'Previous look';

  @override
  String get castPresenceWithYou => 'With you';

  @override
  String get castPresenceAway => 'Away';

  @override
  String get castPresenceAtWork => 'At work';

  @override
  String get castPresenceMarkAway => 'Mark as away';

  @override
  String get castSendAway => 'Send away';

  @override
  String get castBringBack => 'Bring back';

  @override
  String get castQueueToSpeakNext => 'Queue to speak next';

  @override
  String get castCancelQueuedTurn => 'Cancel queued turn';

  @override
  String get castQueuedTooltip => 'Queued to speak next — tap to cancel';

  @override
  String castQueueTooltip(Object name) {
    return 'Queue $name to answer the next turn';
  }

  @override
  String get castPromote => 'Promote';

  @override
  String get castPromoteFull => 'Promote to full member';

  @override
  String get castStatusTooltipWeb =>
      'Status only — right-click (or long-press) to send away or bring back';

  @override
  String get castStatusTooltipDesktop =>
      'Status only — right-click this face (or hold) to send away';

  @override
  String castChaosTooltip(Object name) {
    return '$name rolls with Chaos Mode';
  }

  @override
  String get castNext => 'Next';

  @override
  String get castNextCaps => 'NEXT';

  @override
  String get castNextPillIcon => '⏭ Next';

  @override
  String get castQueuedPillIcon => '✓ NEXT';

  @override
  String get castNewCharacterLead => 'New character mentioned: ';

  @override
  String get castAddToScene => 'Add to scene';

  @override
  String get guestBadge => 'GUEST';

  @override
  String get groupDynamicsTitle => 'Group Dynamics';

  @override
  String groupDynamicsHowFeels(Object member) {
    return 'How $member feels about the others. Read-only.';
  }

  @override
  String groupDynamicsBarTooltip(Object member, Object other) {
    return '$member toward $other. Moves as they talk and act around each other.';
  }

  @override
  String get groupDynamicsTooSmall =>
      'Feelings between characters are tracked in groups of two to four characters.';

  @override
  String timeStripDateDay(Object date, Object day) {
    return '$date · Day $day';
  }

  @override
  String get timeBack30 => 'Back 30 minutes';

  @override
  String get timeForward30 => 'Forward 30 minutes';

  @override
  String get timeClockPaused => 'Story clock is paused';

  @override
  String get timeNudgeEarlier => '◀ Earlier';

  @override
  String get timeNudgeLater => 'Later ▶';

  @override
  String get timeDawn => 'Dawn';

  @override
  String get timeMorning => 'Morning';

  @override
  String get timeLateMorning => 'Late Morning';

  @override
  String get timeAfternoon => 'Afternoon';

  @override
  String get timeEvening => 'Evening';

  @override
  String get timeNight => 'Night';

  @override
  String get timeClearToday => 'Clear today';

  @override
  String get todayClearPlan => 'Clear today\'s plan';

  @override
  String get todayHoldHeader => 'TODAY';

  @override
  String get calendarTitle => '📅 Story Calendar';

  @override
  String get calendarStoryBegins => 'Story begins';

  @override
  String get calendarNow => 'Now';

  @override
  String get calendarMemories => 'Memories: ';

  @override
  String get calendarClearButton => 'Clear';

  @override
  String calendarNoDated(Object owner) {
    return 'No dated memories yet — $owner\'s journal marks the calendar as the story unfolds.';
  }

  @override
  String calendarTapDay(Object owner) {
    return 'Tap a marked day to read what $owner remembers from it.';
  }

  @override
  String calendarDayHeader(Object date, Object day) {
    return 'DAY $day — $date';
  }

  @override
  String calendarFelt(Object feeling) {
    return 'felt $feeling';
  }

  @override
  String calendarFeltPinned(Object feeling) {
    return 'felt $feeling · pinned';
  }

  @override
  String get pinnedSuffix => ' · pinned';

  @override
  String dayLabel(Object day) {
    return 'Day $day';
  }

  @override
  String get undatedLabel => 'Undated';

  @override
  String get loadingEllipsis => 'Loading…';

  @override
  String get failedToLoad => 'Failed to load';

  @override
  String get saveFailed => 'Save failed';

  @override
  String get authorNoteTitle => 'Author\'s Note';

  @override
  String get noteSubOff => 'off';

  @override
  String noteSubActive(Object strength) {
    return 'active · strength $strength';
  }

  @override
  String get noteSaveButton => 'Save note';

  @override
  String get notePlaceholder =>
      'Steer the narrative (injected near the end of context)…';

  @override
  String get noteStrengthPrefix => 'Strength: ';

  @override
  String noteStrengthTier(Object strength, Object tier) {
    return '$strength — $tier';
  }

  @override
  String get noteTierTooltip =>
      'Controls how forcefully the author\'s note is applied.\nSubtle: a gentle suggestion the AI may follow.\nModerate: standard injection into context.\nStrong: an urgent directive the AI should apply immediately.';

  @override
  String get noteTierSubtle => 'Subtle';

  @override
  String get noteTierModerate => 'Moderate';

  @override
  String get noteTierStrong => 'Strong';

  @override
  String get tierOff => 'Off';

  @override
  String get noteInstructionsPlaceholder =>
      'Instructions injected into context...';

  @override
  String get groupLorebookUnreadable =>
      'This group\'s lorebook couldn\'t be read, so its entries aren\'t being used. Open Edit group, Lorebook tab, to bring it back.';

  @override
  String get characterStateTitle => 'Character State';

  @override
  String get realismEngineSwitchAria => 'Realism engine';

  @override
  String get realismOffNote => 'Realism off';

  @override
  String get realismOffPorchLifeNoChat =>
      'The Realism Engine is off in Porch Life, so no chat runs it. This chat\'s own choice is kept.';

  @override
  String get realismOffPorchLifeKept =>
      'The Realism Engine is off in Porch Life. This chat\'s own choice is kept.';

  @override
  String get realismStartsAgain =>
      'Realism starts again when this reply finishes.';

  @override
  String get realismOffThisChat =>
      'The Realism Engine is off for this chat — flip the switch to track bond, trust, mood, and scene time for this character.';

  @override
  String realismOffMember(Object name) {
    return 'The Realism Engine is off for $name in this chat — flip the switch to track bond, trust, mood, and scene time for them.';
  }

  @override
  String get liteNpcNote =>
      'Lite NPC — no realism or needs tracking for this guest.';

  @override
  String get thisCharacter => 'This character';

  @override
  String get bondShortTerm => 'Short-Term Bond';

  @override
  String get bondLongTerm => 'Long-Term Bond';

  @override
  String get bondShortTermTooltip =>
      'Short-term Dynamic: The immediate \"tension in the room\" or how they feel about you right now. Evolves quickly based on recent events.';

  @override
  String get bondLongTermTooltip =>
      'Long-term Relationship: Your deep, overarching history together. Evolves slowly and sets the foundation for your interactions.';

  @override
  String get trustLabel => 'Trust';

  @override
  String get trustTooltip =>
      'Trust: Paranoia vs absolute faith. Dictates whether the character questions your motives or readily believes you.';

  @override
  String get afterglowLabel => 'Afterglow';

  @override
  String get afterglowSwitchAria => 'Afterglow';

  @override
  String get lustLabel => 'Lust';

  @override
  String get lustTooltip =>
      'Lust: how much they want it. It shapes how they act, not when they finish.';

  @override
  String lustBarLabel(Object tier) {
    return 'Lust: $tier';
  }

  @override
  String get heatLabel => 'Heat';

  @override
  String get heatTooltip =>
      'Heat: how close they are to release. It only builds during intimate contact, and falls when it stops.';

  @override
  String heatBarLabel(Object tier) {
    return 'Heat: $tier';
  }

  @override
  String get fixationLabel => 'Fixation';

  @override
  String get needsLabel => 'Needs';

  @override
  String get needsSwitchAria => 'Needs';

  @override
  String get needsOffPorchLife =>
      'Off in Porch Life, so no chat runs Needs. This chat\'s choice is kept.';

  @override
  String get needHunger => 'Hunger';

  @override
  String get needBladder => 'Bladder';

  @override
  String get needEnergy => 'Energy';

  @override
  String get needSocial => 'Social';

  @override
  String get needFun => 'Fun';

  @override
  String get needHygiene => 'Hygiene';

  @override
  String get needComfort => 'Comfort';

  @override
  String get pocketsWardrobeLabel => 'Pockets & Wardrobe';

  @override
  String get pocketsWardrobeSwitchAria => 'Pockets & Wardrobe';

  @override
  String pocketsGateTitleWeb(Object who) {
    return 'Turn off Pockets & Wardrobe for $who?';
  }

  @override
  String get pocketsGateBodyWeb =>
      'There is no catch-up mechanic implemented. If you turn this off, their current inventory and wardrobe will be retained but no longer tracked — changes in the chat will not be reflected when you turn it back on. Are you sure you want to do this?';

  @override
  String pocketsGateBodyDesktop(Object whose) {
    return 'There is no catch-up mechanic implemented. If you turn this off, $whose current inventory and wardrobe will be retained but no longer tracked — changes in the chat will not be reflected when you turn it back on. Are you sure you want to do this?';
  }

  @override
  String get pocketsGateNoKeep => 'No, keep on';

  @override
  String get pocketsGateYesOff => 'Yes, turn off';

  @override
  String get pocketsGateOffWeb =>
      'Off in Porch Life, so no chat tracks pockets. This chat\'s choice is kept.';

  @override
  String get pocketsGateOffDesktop =>
      'Pockets & Wardrobe is off in Porch Life. This chat keeps its own choice for when it comes back.';

  @override
  String pocketsRetainedNamed(Object name) {
    return '$name\'s inventory is retained, not tracked. Turn it back on to follow the story again.';
  }

  @override
  String get pocketsRetainedNoName =>
      'Inventory retained, not tracked. Turn it back on to follow the story again.';

  @override
  String get pocketsNameFallbackUpper => 'Your character';

  @override
  String get pocketsNameFallbackLower => 'your character';

  @override
  String get pocketsWearing => 'Wearing';

  @override
  String get pocketsCarrying => 'Carrying';

  @override
  String get pocketsSetAside => 'Set aside';

  @override
  String get pocketsPutClothesOn => 'Put clothes on';

  @override
  String get pocketsPutOn => 'Put on';

  @override
  String get pocketsGive => 'Give';

  @override
  String get pocketsAdd => 'Add';

  @override
  String get pocketsGiveTooltip =>
      'Hand it over in-scene — they\'ll know it came from you';

  @override
  String get pocketsAddTooltip =>
      'Slip it in quietly — they\'ll be surprised to find it';

  @override
  String get pocketsPutOnTooltip =>
      'Record that they\'re wearing this — next reply they\'re just dressed';

  @override
  String get pocketsRemoveTooltip => 'Remove from the record';

  @override
  String get pocketPlaceholderWorn => 'red sundress';

  @override
  String get pocketPlaceholderCarried => 'brass key (scuffed)';

  @override
  String get boonsBogiesTitle => 'Boons & Bogies';

  @override
  String get boonsBogiesSwitchAria => 'Boons & Bogies';

  @override
  String get boonsHeader => 'Boons';

  @override
  String get bogiesHeader => 'Bogies';

  @override
  String get bbOffDesktop =>
      'Off in Porch Life — this chat keeps its choice for when it returns.';

  @override
  String get bbOffWeb =>
      'Off in Porch Life, so no chat runs Boons & Bogies. This chat\'s choice is kept.';

  @override
  String get bbEmpty =>
      'No boons or bogies yet — a card kit seeds when a chat opens.';

  @override
  String get bbChipBoonUpper => 'BOON';

  @override
  String get bbChipBogeyUpper => 'BOGEY';

  @override
  String get bbChipBoon => 'Boon';

  @override
  String get bbChipBogey => 'Bogey';

  @override
  String get bbTierNovice => 'Novice';

  @override
  String get bbTierSkilled => 'Skilled';

  @override
  String get bbTierMaster => 'Master';

  @override
  String bbBogeyCap(Object cap, Object count) {
    return '$count of $cap';
  }

  @override
  String get bogeyNotLinked => 'Not linked to a boon';

  @override
  String bogeyHeldBy(Object content, Object tier) {
    return 'Held back by $content ($tier)';
  }

  @override
  String get bogeyLinkButton => 'Link';

  @override
  String get bogeyChangeButton => 'Change';

  @override
  String get bogeyPickerTitle => 'Which boon holds this back?';

  @override
  String get bogeyPickerNoBoon => 'No boon';

  @override
  String get momentsHeader => 'Moments';

  @override
  String momentsUnread(Object count) {
    return '$count new';
  }

  @override
  String get momentsAsksBadge => 'ASKS';

  @override
  String get momentsReject => 'Reject';

  @override
  String get momentsAccept => 'Accept';

  @override
  String get momentsReplay => 'Replay';

  @override
  String bogeyCapFullNotice(Object owner) {
    return '$owner already carries three bogies — overcome one first.';
  }

  @override
  String get ambitionsLabel => 'Ambitions';

  @override
  String ambitionStepToward(Object text) {
    return 'A step toward: $text';
  }

  @override
  String get stateOn => 'on';

  @override
  String get wikiScopeNote =>
      'Looks up this wiki only (MediaWiki / Fandom). Not Google.';

  @override
  String get wikiNoneOff => 'None (off for this chat)';

  @override
  String get memoryTitle => 'Memory';

  @override
  String get memoryRagTitle => 'Memory (RAG)';

  @override
  String get useMemoryRag => 'Use memory (RAG)';

  @override
  String get memoryOffEverywhere =>
      'Memory is off for every chat. Turn it on in a one-on-one chat\'s sidebar. This group\'s choice is kept.';

  @override
  String get memorySetupDesktopOnly =>
      'Memory setup runs on the desktop app (one ~550 MB local model).';

  @override
  String get memoryEngineReadyWeb =>
      'Memory engine ready — private on this computer.';

  @override
  String get memoryEngineReadyDesktop => 'Memory engine ready';

  @override
  String get memoryRunsFully => 'Runs fully on this computer.';

  @override
  String get memorySettingUp => 'Setting up memory…';

  @override
  String get memoryPleaseWait => 'Please wait.';

  @override
  String get memorySetupFailedTitle => 'Setup failed';

  @override
  String memorySetupFailedWeb(Object error) {
    return 'Setup failed: $error. Use the desktop app to retry the download.';
  }

  @override
  String get memoryModelFound => 'Model found, but it won\'t start';

  @override
  String get memoryEngineStarting => 'Starting memory engine…';

  @override
  String get memoryLoadingLocal => 'Loading the local model.';

  @override
  String get memoryModelMissingTitle => 'Memory model not installed';

  @override
  String get memoryModelMissingWeb =>
      'Memory model not installed yet. Open this chat on the desktop app and turn Memory on to download it (~550 MB, one time).';

  @override
  String get memoryOneFreeDownload =>
      'One free download (~550 MB). Nothing leaves your machine after that.';

  @override
  String get ragRetrySetup => 'Retry setup';

  @override
  String get ragDownloadModel => 'Download model (~550 MB)';

  @override
  String get receiptNothingScrolled =>
      'Last reply: nothing had scrolled out of view — no lookup needed.';

  @override
  String get receiptEngineError =>
      'Last reply: tried to search the archive but the memory engine hit an error — nothing was brought back.';

  @override
  String get receiptNoCues =>
      'Last reply: older messages had scrolled out of view, but there was no cue to look them up (quote the line to reach back).';

  @override
  String get receiptNotOperationalWeb =>
      'Last reply: older messages had scrolled out of view, but the memory engine is not ready — install/start Memory on the desktop host to look them up.';

  @override
  String get receiptNotOperationalDesktop =>
      'Last reply: older messages had scrolled out of view, but the memory engine is not ready — install/start Memory to look them up.';

  @override
  String get receiptSearchedNothing =>
      'Last reply: searched the archive — nothing relevant enough to bring back.';

  @override
  String receiptWovenIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'memories',
      one: 'memory',
    );
    return 'Last reply: $count $_temp0 woven in.';
  }

  @override
  String receiptSuffixTrimmed(Object count) {
    return '$count trimmed for space';
  }

  @override
  String receiptSuffixDeduped(Object count) {
    return '$count already covered by the journal';
  }

  @override
  String get receiptStampOtherChat => 'another chat';

  @override
  String get sourcesLabel => 'Sources';

  @override
  String sourcesCount(Object count) {
    return 'Sources ($count)';
  }

  @override
  String get dataBankTitle => 'Data Bank';

  @override
  String bankHeader(Object owner) {
    return 'Data Bank — $owner';
  }

  @override
  String get bankIncludeOthers => 'Include memories from other characters:';

  @override
  String get bankNoOthers => 'No other characters available.';

  @override
  String bankIncludeFromName(Object name) {
    return 'Include memories from $name';
  }

  @override
  String get bankImportFileAria => 'Import a file into the Data Bank';

  @override
  String bankStats(Object embedded, Object entries) {
    return '$entries entries, $embedded embedded';
  }

  @override
  String bankStatsUnembedded(Object count) {
    return ', $count need embedding';
  }

  @override
  String get bankImporting => 'Importing…';

  @override
  String get bankDeleting => 'Deleting…';

  @override
  String get bankEmbedding => 'Embedding…';

  @override
  String get bankEditEntry => 'Edit Entry';

  @override
  String get bankNewEntry => 'New Entry';

  @override
  String get bankFieldTitle => 'Title';

  @override
  String get bankFieldContent => 'Content';

  @override
  String get bankTitlePlaceholder =>
      'e.g., \"Backstory\", \"World Lore\", \"Character History\"';

  @override
  String get bankContentPlaceholder => 'Enter knowledge text...';

  @override
  String get bankAddEntry => 'Add Entry';

  @override
  String get bankImportFileButton => 'Import File';

  @override
  String bankEmbedButton(Object count) {
    return 'Embed ($count)';
  }

  @override
  String get bankSupports =>
      'Supports: .txt, .md, .pdf, .json, .csv, .xml, .html, .yml';

  @override
  String get bankEmptyTitle => 'No entries yet';

  @override
  String get bankEmptyBody =>
      'Add text or import files to build a knowledge base.';

  @override
  String get bankEmptyRag =>
      'RAG retrieves matching entries during conversations.';

  @override
  String get bankEmbeddedAria => 'Embedded';

  @override
  String get bankNotEmbeddedAria => 'Not embedded';

  @override
  String bankWords(Object count) {
    return '${count}w';
  }

  @override
  String bankEditAria(Object title) {
    return 'Edit $title';
  }

  @override
  String bankDeleteAria(Object title) {
    return 'Delete $title';
  }

  @override
  String get ragPastMoments => 'Past moments per reply';

  @override
  String get ragAllValue => 'All';

  @override
  String get ragBringBackHint =>
      'Bring back every strong match (can get long).';

  @override
  String get ragWeaveHintDesktop =>
      'How many old moments to weave into each reply.';

  @override
  String get ragWeaveHintWeb =>
      'How many old moments to weave into each reply (0 = all strong matches).';

  @override
  String get ragMomentKeep => 'How much of a moment to keep';

  @override
  String get ragWindowHint =>
      'Each saved memory is a short stretch of chat. Larger keeps more of the original scene; smaller is tighter.';

  @override
  String get ragPrivateNote =>
      'Private on this computer — uses a local embedding model, not the cloud.';

  @override
  String messagesLabel(Object count) {
    return '$count messages';
  }

  @override
  String get ragMessagesPerMoment => 'Messages per moment';

  @override
  String get ragSceneKeepHintWeb =>
      'How much of each past scene to keep (3–10 messages).';

  @override
  String get journalTitle => 'The Journal';

  @override
  String get journalAndMemory => 'Journal & Memory';

  @override
  String get journalOn => 'Journal on';

  @override
  String get journalOff => 'Journal off';

  @override
  String get ragOn => 'RAG on';

  @override
  String get ragOff => 'RAG off';

  @override
  String get journalPlantMemory => 'Plant a memory';

  @override
  String journalPlantIn(Object name) {
    return 'Plant a memory in $name\'s journal';
  }

  @override
  String get journalEditMemory => 'Edit memory';

  @override
  String journalEmpty(Object name) {
    return '$name\'s journal is empty — plant a memory, or wait for the next pass.';
  }

  @override
  String journalReviewBanner(Object count) {
    return '📖 Journal updates ready — $count proposal(s) waiting. Tap to review.';
  }

  @override
  String journalPendingCount(Object count) {
    return '$count proposed update(s) — tap to review';
  }

  @override
  String journalReadUpTo(Object count) {
    return 'Journal has read up to message #$count';
  }

  @override
  String journalNoMemories(Object name) {
    return '$name has no memories of this chat yet — entries appear as you talk.';
  }

  @override
  String get journalRetireTooltip => 'Retire this memory';

  @override
  String get journalRetireConfirm =>
      'Retire this memory from the journal? The conversation is untouched.';

  @override
  String journalReceiptGo(Object count) {
    return 'Go to message #$count';
  }

  @override
  String journalReceiptFrom(Object count) {
    return 'From message #$count';
  }

  @override
  String get journalCatAboutUser => 'about user';

  @override
  String get journalCatAboutUs => 'about us';

  @override
  String get journalCatMoment => 'moment';

  @override
  String get journalCatPromise => 'promise';

  @override
  String get journalFeelingLabel => 'Feeling (optional)';

  @override
  String get journalFeelingPlaceholder => 'warm, wistful, proud…';

  @override
  String get journalMemoryPlaceholder =>
      'One memory in their words — \"I left my keys on the hall table.\"';

  @override
  String get journalOpen => 'Open';

  @override
  String get recapWhereWeAre => 'Where we are';

  @override
  String get recapJournalOffWeb =>
      'Journal is off: long-term memory and this recap are paused, so the character only remembers what still fits in the context window.';

  @override
  String get recapJournalOffDesktop =>
      'Journal is off: long-term memory and this recap are paused, so the character only remembers what still fits in the context window. Turn it back on to resume the diary of what happened and how it felt.';

  @override
  String get recapJournalOffMemoryWeb =>
      'Journal off: long-term memory AND the \"Where we are\" recap are paused — the character only remembers what still fits in the context window.';

  @override
  String get recapTurningOff =>
      'Turning the Journal off also stops long-term memory AND this \"Where we are\" recap — the character only remembers what still fits in the context window.';

  @override
  String get recapDone => 'Done';

  @override
  String get recapGenerating => 'Generating…';

  @override
  String get recapNoRecap =>
      'No recap yet. It will generate after enough messages...';

  @override
  String get recapPlaceholder =>
      'The character\'s recap of where things stand…';

  @override
  String get recapDoubleClick => 'Double-click to edit';

  @override
  String get recapPauseUpdates => 'Pause journal updates';

  @override
  String get recapUpdateEvery => 'Update every';

  @override
  String get recapRegen => 'Regen';

  @override
  String get recapReviewFirst => 'Review updates first';

  @override
  String get recapReviewNote =>
      'Proposed journal changes wait below for your approval instead of saving automatically.';

  @override
  String get recapMafiaImport => 'Import Mafia game nights';

  @override
  String get recapMafiaNoteWeb =>
      'Plant LLMerta Mafia nights into The Journal when you open a matching chat; the character brings up the night on their next reply.';

  @override
  String get recapMafiaNoteDesktop =>
      'When you open a chat, plant diary cards from finished LLMerta games (matching persona + character) and have the character bring up the night on their next reply.';

  @override
  String get recapLlmNote =>
      'Uses your active LLM — consumes tokens on paid APIs.';

  @override
  String get promiseBadgeOpen => '⏳ Open';

  @override
  String get promiseBadgeKept => '✅ Kept';

  @override
  String get promiseBadgeBroken => '💔 Broken';

  @override
  String get promiseYourWord => 'Your word';

  @override
  String promiseOwnerWord(Object owner) {
    return '$owner\'s word';
  }

  @override
  String get promiseOwnerFallback => 'Their';

  @override
  String get promiseEmpty =>
      'No promises yet. When someone gives their word in this chat, it lands here — and you can mark it kept or broken yourself if the app misses the moment.';

  @override
  String get promiseMarkKept => 'Mark kept';

  @override
  String get promiseMarkBroken => 'Mark broken';

  @override
  String belongingsEmpty(Object name) {
    return 'No belongings notes yet. When $name set something down, hand it over, or change outfits, a short placement memory lands here — so \"where are my keys?\" has an answer without scrolling the whole diary.';
  }

  @override
  String get belongingsOwnerFallback => 'they';

  @override
  String get growthSummary => 'Growth 🌱';

  @override
  String growthDotName(Object name) {
    return 'Growth · $name';
  }

  @override
  String get growthSettings => 'Growth settings';

  @override
  String get growthCharacterGrowth => 'Character growth';

  @override
  String get growthRingsNote =>
      'Characters grow small, evidence-backed \"rings\" as you chat — the original card is always preserved.';

  @override
  String get growthCheckForEvery => 'Check for growth every';

  @override
  String get growthCheckEveryMsgs => 'Check every (msgs)';

  @override
  String get growthReviewFirst => 'Review growth before it applies';

  @override
  String get journalReviewFirst => 'Review journal before it applies';

  @override
  String get growthOffDefault =>
      'Off (default): characters grow on their own. On: proposed rings wait for your approval.';

  @override
  String get growthCheckNow => 'Check now';

  @override
  String get checkingEllipsis => 'Checking…';

  @override
  String get growthPlantRing => 'Plant a ring';

  @override
  String growthPlantRingFor(Object name) {
    return 'Plant a ring for $name';
  }

  @override
  String get growthSeedFromCard => 'Seed from card';

  @override
  String growthResetConfirm(Object name) {
    return 'Reset $name\'s growth?';
  }

  @override
  String get growthResetBody =>
      'Every ring in this chat is removed — including past growth and the pre-rings archive. The original character card is untouched. This cannot be undone.';

  @override
  String get growthLegacyNote =>
      'Growth recorded under the old system still applies — it converts to rings at the next check.';

  @override
  String growthHasntGrown(Object name) {
    return '$name hasn\'t grown yet — rings appear as the story changes them.';
  }

  @override
  String growthGrownBanner(Object count, Object name) {
    return '$name has grown — $count proposal(s) waiting. Tap to review.';
  }

  @override
  String growthPastToggle(Object count) {
    return 'Past growth ($count)';
  }

  @override
  String get growthTierEstablished => 'Established';

  @override
  String get growthTierDeveloping => 'Developing';

  @override
  String get growthTierEmerging => 'Emerging';

  @override
  String get growthCatTrait => 'trait';

  @override
  String get growthCatStance => 'stance';

  @override
  String get growthCatHabit => 'habit';

  @override
  String get growthCatSkill => 'skill';

  @override
  String get growthCatScar => 'scar';

  @override
  String get growthCatBogey => 'bogey';

  @override
  String get growthPreRingsChip => 'pre-rings archive';

  @override
  String get growthPreRingsHeader => 'PRE-RINGS ARCHIVE';

  @override
  String get growthRingActions => 'Ring actions';

  @override
  String get growthEditWording => 'Edit wording';

  @override
  String get growthRetireToPast => 'Retire to past';

  @override
  String get growthBringBack => 'Bring back';

  @override
  String get growthDeleteForever => 'Delete forever';

  @override
  String get growthUndo => 'Undo';

  @override
  String get growthUndoTooltip => 'Undo the last change';

  @override
  String get growthUndoConfirmTitle => 'Undo the last change?';

  @override
  String growthUndoConfirmBody(Object content) {
    return 'This reverts \"$content\" to the value it had before the last growth change. There is no redo.';
  }

  @override
  String get growthKeepIt => 'Keep it';

  @override
  String get growthPinNeverFades => 'Pin (never fades)';

  @override
  String get growthPinNeverFadesAlone => 'Pin (never fades on its own)';

  @override
  String get growthUnpin => 'Unpin';

  @override
  String get growthPinnedTooltip => 'Pinned — never fades';

  @override
  String get growthDeleteConfirmTitle => 'Delete this ring forever?';

  @override
  String get growthCannotUndone => 'This cannot be undone.';

  @override
  String growthSeenAgain(Object old) {
    return '$old — seen again';
  }

  @override
  String get growthMetaKit => 'kit';

  @override
  String growthMetaCooldown(Object count) {
    return 'cooldown $count';
  }

  @override
  String growthEditorPlaceholder(Object user) {
    return 'One sentence of change — \"Has started guarding $user\'s sleep.\"';
  }

  @override
  String get growthEditRing => 'Edit ring';

  @override
  String get growthReviewTitle => '🌱 Growth to review';

  @override
  String get journalReviewTitle => '📖 Journal to review';

  @override
  String get reviewNothingWaiting =>
      'Nothing waiting — it was settled elsewhere.';

  @override
  String get reviewUncheckHint =>
      'Uncheck anything that doesn\'t ring true, then apply.';

  @override
  String growthOwnerLabel(Object owner) {
    return '$owner\'s growth';
  }

  @override
  String journalOwnerLabel(Object owner) {
    return '$owner\'s journal';
  }

  @override
  String get reviewActionNewRing => 'New ring';

  @override
  String get reviewActionStronger => 'Stronger';

  @override
  String get reviewActionReworded => 'Reworded';

  @override
  String get reviewActionOutgrown => 'Outgrown';

  @override
  String get reviewActionNewMemory => 'New memory';

  @override
  String get reviewActionRetire => 'Retire';

  @override
  String get reviewActionPin => 'Pin';

  @override
  String get reviewActionRecap => 'Recap';

  @override
  String get reviewDiscardAll => 'Discard all';

  @override
  String get reviewApplying => 'Applying…';

  @override
  String get reviewApplySelected => 'Apply selected';

  @override
  String get reviewLoadFailed => 'Failed to load review';

  @override
  String get reviewApplyFailed => 'Failed to apply';

  @override
  String get growthKitBannerTitle => 'Kit from the cards';

  @override
  String kitOfferDesktop(num count, Object who) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'entries',
      one: 'entry',
    );
    return 'The character cards carry a Boons & Bogies kit for $who ($count $_temp0). Seed it into this chat?';
  }

  @override
  String kitOfferWeb(num count, Object who) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'entries',
      one: 'entry',
    );
    return 'the character cards carry a Boons & Bogies kit for $who ($count $_temp0). Seed it into this chat?';
  }

  @override
  String get kitNotNow => 'Not now';

  @override
  String get kitSeedButton => 'Seed kit';

  @override
  String get directorTitle => 'Director';

  @override
  String get stepOutOfChat => 'Step out to direct';

  @override
  String get directorOffTooltip =>
      'Step out of the story to direct it behind the scenes';

  @override
  String get directorOnTooltip => 'You are directing — step back in to chat';

  @override
  String get directorGroupOffTooltip =>
      'Step out to direct; the scene still belongs to all members';

  @override
  String get directorGroupOnTooltip =>
      'You are directing; step back in to chat';

  @override
  String get directorGuestOff => 'Not directing';

  @override
  String get directorGuestOn => 'You are directing';

  @override
  String get directorStatus =>
      'You\'re directing — the scene is being controlled behind the scenes. Step back in when you want to take part.';

  @override
  String get directorStatusGroup =>
      'You\'re directing — the scene is being controlled behind the scenes. Step back in when you want to take part. The scene still belongs to all members; this is just a directing seat.';

  @override
  String get directorMode => '🎭 directing';

  @override
  String get directorStepBackIn => 'Step back in';

  @override
  String get directorYouAreHere => 'You are here';

  @override
  String get directorStepBackInTooltip =>
      'You are here. Step back in to join the conversation.';

  @override
  String get directorOutSeat => 'OUT — directing';

  @override
  String get directorInSeat => 'IN — you are here';

  @override
  String get directorCast => 'Cast';

  @override
  String directorCastMember(Object name) {
    return '$name';
  }

  @override
  String directorCastMemberGroup(Object name, Object role) {
    return '$name · $role';
  }

  @override
  String get directorCastEmpty => 'No cast yet — every member is directing.';

  @override
  String get directorCastEmptyGroup => 'No cast — everyone is directing.';

  @override
  String get directorCastAddMember => 'Add a member';

  @override
  String get directorCastEditMember => 'Edit';

  @override
  String get directorCastRemoveMember => 'Remove';

  @override
  String get directorCastNoName => 'unnamed';

  @override
  String get directorCastRoleLabel => 'role';

  @override
  String get directorCastAdd => 'Add';

  @override
  String get directorCastRemove => 'Remove';

  @override
  String get directorCastEdit => 'Edit';

  @override
  String get directorCastNoRole => '(no role)';

  @override
  String get directorCastRoleHint =>
      'What this character is, e.g. \"the shopkeeper\"';

  @override
  String get directorCastPlaceholder => 'e.g. the shopkeeper';

  @override
  String directorCastMemberAria(Object name) {
    return 'directing as $name';
  }

  @override
  String get directorCastYou => 'You';

  @override
  String get directorCastPinned => 'pinned';

  @override
  String get directorCastNextPillIcon => '⏭ Next';

  @override
  String get directorCastQueuedPillIcon => '✓ NEXT';

  @override
  String get directorCastAddTitle => 'Add a cast member';

  @override
  String get directorCastEditTitle => 'Edit cast member';

  @override
  String get directorCastRemoveTitle => 'Remove from cast?';

  @override
  String directorCastRemoveConfirm(Object name) {
    return 'Remove $name from the cast? Their lines and beats stay in the story.';
  }

  @override
  String get directorCastNextTitle => 'Next';

  @override
  String get directorCastNext => 'Next';

  @override
  String get directorCastNextHint => 'What this character should do next.';

  @override
  String directorCastBeatsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'beats',
      one: 'beat',
    );
    return '$_temp0';
  }

  @override
  String get directorCastQueue => 'Queue';

  @override
  String get directorCastEditBeat => 'Edit beat';

  @override
  String get directorCastRemoveBeat => 'Remove beat';

  @override
  String get directorCastBeatPlaceholder => 'A beat for this character…';

  @override
  String get directorCastPinnedTooltip => 'Pinned — stays until you unpin it';

  @override
  String get directorCastPinnedAction => 'Unpin';

  @override
  String get directorCastPinnedAria => 'pinned';

  @override
  String directorCastNextHintAria(Object beat) {
    return 'Next beat: $beat';
  }

  @override
  String get chaosModeLabel => 'Chaos mode';

  @override
  String get chaosOffTooltip => 'Chaos off — this chat stays predictable';

  @override
  String get chaosOnTooltip => 'Chaos on — reality keeps surprising you';

  @override
  String get chaosGroupOffTooltip =>
      'Chaos off for this chat; the group stays predictable';

  @override
  String get chaosGroupOnTooltip =>
      'Chaos on for this chat; reality keeps surprising you';

  @override
  String get chaosBadge => 'Chaos';

  @override
  String get chaosBadgeTooltip => 'Chaos mode — reality may surprise you';

  @override
  String get afkBadge => 'AFK';

  @override
  String get afkBadgeTooltip => 'Away from keyboard';

  @override
  String get afkOffTooltip => 'AFK off — they reply immediately';

  @override
  String get afkOnTooltip => 'AFK on — they reply slowly and distracted';

  @override
  String get afkGroupOffTooltip =>
      'AFK off for this chat; they reply immediately';

  @override
  String get afkGroupOnTooltip =>
      'AFK on for this chat; they reply slowly and distracted';

  @override
  String get afkMode => 'AFK — away';

  @override
  String get afkStepBackInTooltip => 'Come back from AFK';

  @override
  String get objectivesLabel => 'Objectives';

  @override
  String get objectivesGuestOn =>
      'You are directing — no quests run for you. Step back in to take quests.';

  @override
  String get objectivesGuestOff =>
      'On. Quests are active — you may complete any in your next reply.';

  @override
  String get objectivesActiveBadge => '⚔️ Quests';

  @override
  String get objectivesOnBadgeTooltip =>
      'Quests on — you may complete any in your next reply';

  @override
  String get objectivesOffBadgeTooltip =>
      'Quests off — nothing forces you toward any';

  @override
  String get questMainBadge => '🎯 MAIN QUEST';

  @override
  String get questMainTooltip => 'Main quest — your next reply may complete it';

  @override
  String get questSubBadge => '📋 SIDE QUESTS';

  @override
  String get questSubTooltip =>
      'Side quests — your next reply may complete any';

  @override
  String get questStartBadge => '🚀 STARTING QUEST';

  @override
  String get questStartTooltip =>
      'Starting quest — the first one is about to fire';

  @override
  String get questMainLabel => 'Main quest';

  @override
  String get questSubLabel => 'Side quests';

  @override
  String get questStartLabel => 'Starting quest';

  @override
  String get questStatus => '📋 Quests';

  @override
  String get questStatusTooltip => 'Quests are active for this chat';

  @override
  String get questsOnBadge => 'Quests on';

  @override
  String get questsOffBadge => 'Quests off';

  @override
  String get questsBadge => 'Quests';

  @override
  String get questsOnTooltip =>
      'Quests on — you may complete any in your next reply';

  @override
  String get questsOffTooltip => 'Quests off — nothing forces you toward any';

  @override
  String get goalDescription =>
      'Describe a quest: \"find the lost heirloom, return to town\"';

  @override
  String get setAsideBadge => 'Set aside';

  @override
  String get oneShotLabel => 'One-Shot Eval';

  @override
  String get oneShotOffTooltip =>
      'One-Shot Eval off — this chat keeps evaluating every turn';

  @override
  String get oneShotOnTooltip =>
      'One-Shot Eval on — this chat evaluates less often';

  @override
  String get oneShotGroupOffTooltip =>
      'One-Shot Eval off for this chat; every turn is evaluated';

  @override
  String get oneShotGroupOnTooltip =>
      'One-Shot Eval on for this chat; fewer evaluations';

  @override
  String get oneShotBadge => 'One-Shot';

  @override
  String get oneShotBadgeTooltip =>
      'One-Shot Eval — this chat evaluates less often';

  @override
  String get oneShotOffEverywhere =>
      'One-Shot Eval is off for every chat. Turn it on in a one-on-one chat\'s sidebar. This group\'s choice is kept.';

  @override
  String get oneShotAutoTooltip =>
      'Auto — local models run one-shot when your backend supports it; hosted APIs stay multi-call (one eval per turn).';

  @override
  String get toolPillGroupTitle => 'Tools';

  @override
  String get autoExpandToSteer => 'Auto-expand to steer';

  @override
  String get toolPillDetails => 'Details';

  @override
  String get toolCallingEnabledAria => 'Tool calling is on';

  @override
  String get toolCallingDisabledAria => 'Tool calling is off';

  @override
  String get toolCallingOnTooltip =>
      'Tools are on: the model can call tools it knows.';

  @override
  String get toolCallingOffTooltip =>
      'Tools are off: no tool calls will run this chat.';

  @override
  String get toolCallingGroupOffTooltip =>
      'Tools are off for this chat; no tool calls will run.';

  @override
  String get toolCallingGroupOnTooltip =>
      'Tools are on for this chat; the model can call tools it knows.';

  @override
  String get toolCallingOffBadgeTooltip => '🛠️ Tools are off';

  @override
  String get toolCallingOnBadgeTooltip => '🛠️ Tools are on';

  @override
  String get toolCallingBadgeAria => '🛠️ tool calling';

  @override
  String get autoExpandOnTooltip =>
      '🛠️ Auto-steer is on: new tools surface automatically.';

  @override
  String get autoExpandOffTooltip =>
      '🛠️ Auto-steer is off: new tools stay collapsed.';

  @override
  String get toolPillTesting => 'Tool calling: testing…';

  @override
  String get toolPillPaused => 'Tool calling: paused this run';

  @override
  String get toolPillSupportedJson => 'Tool calling: supported — using JSON';

  @override
  String get toolPillSupported => 'Tool calling: supported';

  @override
  String get toolPillUnsupported => 'Tool calling: not supported';

  @override
  String get toolPillNotTested => 'Tool calling: not tested';

  @override
  String get toolPillDetailAsking => 'Asking the model for a tool call';

  @override
  String get toolPillDetailEmpty =>
      'Empty answers this session — click to retry';

  @override
  String get toolPillDetailOff =>
      'You turned native tool calls off in Generation settings';

  @override
  String get toolPillDetailNative =>
      'Realism, Journal & Growth use native tool calls';

  @override
  String get toolPillDetailFallback => 'Using the text fallback — still works';

  @override
  String get toolPillDetailClick => 'Click to test the current model';

  @override
  String get toolPillDetailSaved =>
      'Saved from an earlier test. Click to ask again.';

  @override
  String get toolPillTitle =>
      'Whether the current model can answer engine evaluations (Realism, Journal, Growth Rings) with native tool calls. Without it a text fallback is used — chats still work. Click to retest; retests also run when you switch models.';

  @override
  String workingNow(Object step) {
    return 'Working on it now: $step';
  }

  @override
  String get ambitionsProgressNote =>
      'Progress moves when quests that serve it complete.';

  @override
  String realismOffNoteTime(Object time) {
    return 'Realism off · $time';
  }

  @override
  String get realismOffMemberFallback => 'this character';

  @override
  String get pocketsGateTitleNoName => 'Turn off Pockets & Wardrobe?';

  @override
  String weatherTooltipMain(
    Object chip,
    Object season,
    Object segment,
    Object today,
    Object tomorrowCondition,
    Object tomorrowEmoji,
  ) {
    return 'Now ($segment): $chip\nToday: $today · $season\nTomorrow: $tomorrowEmoji $tomorrowCondition';
  }

  @override
  String weatherClimateLabel(Object climate) {
    return 'Climate: $climate';
  }

  @override
  String get weatherStoryNote =>
      'Story weather — deterministic for this chat, day, and hour.';

  @override
  String get recapPaused => 'Paused';

  @override
  String get recapAuto => 'Auto';

  @override
  String get memoryRagOffNote =>
      'Retrieve relevant past messages that have fallen out of context, including from other characters\' conversations.';

  @override
  String get growthCatArchive => 'archive';

  @override
  String receiptCountsWrap(Object parts) {
    return ' ($parts)';
  }

  @override
  String bogeyPickerOption(Object content, Object tier) {
    return '$content ($tier)';
  }

  @override
  String get oneShotAuto => 'Auto';

  @override
  String get oneShotOn => 'On';

  @override
  String get oneShotOff => 'Off';

  @override
  String oneShotModeLabel(Object name) {
    return 'One-Shot Eval $name';
  }

  @override
  String get oneShotDescription =>
      'Fuses the realism evals into a single LLM call for roughly double the processing speed. Auto uses it on remote AI services that support tool calls, and keeps the safer multi-call path on local models, where small models can struggle with the combined prompt.';

  @override
  String get toolPillEmptyRetry => 'Empty answers this session — tap to retry';

  @override
  String get toolPillFallbackWorks =>
      'This model uses the text fallback — still works';

  @override
  String get toolPillUntestedHint => 'Tap to test the current model';

  @override
  String get toolPillSavedHint =>
      'Saved from an earlier test. Tap to ask again.';

  @override
  String get toolPillTooltip =>
      'Whether the current model can answer engine evaluations (Realism, Journal, Growth Rings) with native tool calls. Models without tool calling automatically use a text fallback — chats still work, structured results are just a bit less reliable. Turn Native tool calling off under Generation settings to prefer JSON even when tools work. Tap to retest; retests also run automatically when you switch models or backends.';

  @override
  String get objectivesSubAutoSteer => 'auto · expand to steer';

  @override
  String get afkPanelTitle => 'Dynamic Responses (AFK)';

  @override
  String get afkReplyEvery => 'Reply every';

  @override
  String get afkMessagesBeforeStop => 'Messages before stopping';

  @override
  String get afkStoryTimePerScene => 'Story time per scene';

  @override
  String get afkPaceFewHours => 'a few hours';

  @override
  String get afkPaceHalfDay => 'half the day';

  @override
  String get afkPaceFullDay => 'a full day';

  @override
  String get afkStepAwayDescription =>
      'While you step away, the character keeps living their day — a few short solitary scenes so the world feels alive. Type anything to stop. Also available as /afk.';

  @override
  String afkSidebarSubtitle(Object interval, num maxMessages) {
    String _temp0 = intl.Intl.pluralLogic(
      maxMessages,
      locale: localeName,
      other: 'scenes',
      one: 'scene',
    );
    return 'Up to $maxMessages $_temp0 · one every $interval';
  }

  @override
  String get afkUnitMinutes => 'min';

  @override
  String get afkUnitSeconds => 's';

  @override
  String get noteGroupTooltip =>
      'Author\'s Note — injected for every character in the group.\nFor per-character author\'s notes, go to Edit group → Advanced Prompts.';

  @override
  String get noteCharacterTooltip =>
      'Author\'s Note — injected into the character\'s context.';

  @override
  String get noteSwitchOffTooltip =>
      'Turn the note off without losing what you wrote.';

  @override
  String get noteSwitchOnTooltip =>
      'The note is kept but not sent. Turn it on to send it again.';

  @override
  String get chaosPanelTitle => 'Chaos Mode';

  @override
  String chaosPanelTitleMember(Object name) {
    return 'Chaos Mode · $name';
  }

  @override
  String chaosPressureLabel(Object pressure) {
    return 'Pressure: $pressure%';
  }

  @override
  String get chaosIncludeSpicy => 'Include spicy events';

  @override
  String get chaosEventPending => 'EVENT PENDING';

  @override
  String get chaosSpinNow => 'SPIN NOW';

  @override
  String chaosAutoTriggersHint(Object base, Object growth) {
    return 'Auto-triggers grow more likely each turn.\nBase: $base% · +$growth% per turn · cap: 100%';
  }

  @override
  String get placesNoSettingYet => 'No setting yet';

  @override
  String get placesPickPlaceHint =>
      'Pick a place to own weather, seasons, and the room description for this chat.';

  @override
  String get placesRoleSetting => 'SETTING';

  @override
  String get placesRoleLore => 'LORE';

  @override
  String get placesMoveToLoreTooltip => 'Move to lore';

  @override
  String get placesMoveToLoreConfirmTitle => 'Move to lore?';

  @override
  String get placesMoveToLoreConfirmBody =>
      'Move to lore? Weather will turn off for this chat.';

  @override
  String get placesRemoveSetting => 'Remove setting';

  @override
  String placesInsideName(Object name) {
    return 'inside $name';
  }

  @override
  String get placesMoveSceneLabel => 'Move the scene';

  @override
  String placesHereSuffix(Object name) {
    return '$name (here)';
  }

  @override
  String get placesOldPlaceStays =>
      'The old place stays as a lore place for the rest of the scene.';

  @override
  String get placesUseAsSetting => 'Use as setting';

  @override
  String get placesReplaceSettingTitle => 'Replace setting?';

  @override
  String placesReplaceSettingBody(Object name) {
    return 'Replace setting? Weather and room description will switch to $name.';
  }

  @override
  String get placesPanelTitle => 'Places';

  @override
  String get placesAttachPlace => 'Attach place';

  @override
  String get placesOneSettingHint =>
      'One setting owns the weather and the room. Lore places only add entries.';

  @override
  String get placesSettingLabel => 'Setting';

  @override
  String get placesWeatherOffUntilSetting =>
      'Weather stays off until you choose a setting.';

  @override
  String get placesLoreOnlyNote => 'This setting is lore-only — no weather.';

  @override
  String placesWeatherOffNote(Object name) {
    return 'Weather is off for $name, so this place has none.';
  }

  @override
  String get placesClimateForChat => 'Climate for this chat';

  @override
  String placesWeatherFrom(Object name) {
    return 'Weather from $name';
  }

  @override
  String placesCustomName(Object name) {
    return '$name (custom)';
  }

  @override
  String placesCustomActive(Object name) {
    return 'Custom: $name';
  }

  @override
  String placesClimateChangedSnack(Object climate, Object day) {
    return 'Climate is $climate from day $day on. Earlier story days keep the old weather.';
  }

  @override
  String get placesLorePlacesLabel => 'Lore places';

  @override
  String get placesExtraBooksHint => 'Extra books for the chat. No weather.';

  @override
  String get placesNoPlacesYet => 'No places yet — open Worlds to create one.';

  @override
  String get placesNoneYetLore => 'None yet. Tap + to add a lore place.';

  @override
  String get placesAllAttached => 'All places are already attached.';

  @override
  String get placesWillBeSetting => 'Will be used as setting';

  @override
  String get placesWillBeLore => 'Will be added as lore';

  @override
  String placesAttachName(Object name) {
    return 'Attach $name';
  }

  @override
  String get placesAttachChooseQuestion =>
      'Add as lore, or replace the current setting?';

  @override
  String get placesAddAsLore => 'Add as lore';

  @override
  String get objectivesNewPrimary => 'New Primary Objective';

  @override
  String get objectivesNewSecondary => 'New Secondary Objective';

  @override
  String get objectivesGoalHint => 'Goal description';

  @override
  String objectivesMemberPrimary(Object name) {
    return '$name\'s primary objective';
  }

  @override
  String get objectivesNoPrimary => 'No primary objective set.';

  @override
  String get objectivesSetButton => 'Set';

  @override
  String get objectivesSecondariesLabel => 'Secondary objectives';

  @override
  String get objectivesNoneSet => 'None set.';

  @override
  String get objectivesStartQuestBadge => 'STARTING QUEST';

  @override
  String get objectivesStartQuestHint =>
      'Give them something to be working on, or leave it — they will propose their own goals as the story moves.';

  @override
  String get objectivesSetStartingQuestHint => 'Set a starting quest...';

  @override
  String get objectivesAddGoalHint => 'Add new goal...';

  @override
  String get objectivesAsPrimary => 'As Primary';

  @override
  String get objectivesAsSide => 'As Side';

  @override
  String get objectivesPrimaryQuestBadge => 'PRIMARY QUEST';

  @override
  String get objectivesNsfwTasks => 'NSFW Tasks';

  @override
  String get objectivesGenerating => 'Generating...';

  @override
  String get objectivesGenerateTasks => 'Generate Tasks';

  @override
  String get objectivesAddTaskHint => 'Add a task manually...';

  @override
  String get objectivesCheckEvery => 'Check every';

  @override
  String get objectivesSideQuestsBadge => 'SIDE QUESTS';

  @override
  String get objectivesSetAsideNowLabel => 'Set aside for now';

  @override
  String get objectivesSetAsideNowTooltip =>
      'Set aside for now: the story cannot act on it yet. It comes back when it can.';

  @override
  String get objectivesSetAsideTag => 'set aside';

  @override
  String get chatLorebookThisChat => 'This Chat';

  @override
  String get chatLorebookEmpty =>
      'Lore for this conversation only — nothing here yet.';

  @override
  String lorePillSticky(Object count) {
    return 'sticky $count';
  }

  @override
  String get lorebookSectionTitle => 'Lorebook';

  @override
  String get lorebookNoEntries => 'No lorebook entries.';

  @override
  String get lorebookNoEnabled => 'No enabled entries.';

  @override
  String get lorebookAlwaysActive => 'Always Active';

  @override
  String get lorebookNoActiveEntries => 'No active lorebook entries.';

  @override
  String loreInPrompt(Object budget, Object used) {
    return 'lore in prompt: $used / $budget tokens';
  }

  @override
  String loreInPromptOverflow(Object budget, Object dropped, Object used) {
    return 'lore in prompt: $used / $budget tokens — $dropped dropped';
  }

  @override
  String get wouldTriggerNext => 'WOULD TRIGGER NEXT';

  @override
  String moreCountBadge(Object count) {
    return '+$count more';
  }

  @override
  String get storyToolsTitle => 'Story Tools';

  @override
  String get directorActiveHint =>
      'The cast plays on without you. Type a note to steer the scene. Bond and trust toward you hold still.';

  @override
  String get directorIdleHint =>
      'Step out to watch the cast play the scene and steer it with notes.';

  @override
  String get directorAutoChatDelay => 'Auto-chat delay';

  @override
  String get directorPillDirecting => 'You\'re directing';

  @override
  String get directorPillInScene => 'You\'re in the scene';

  @override
  String get directorCueLabel => 'Cue who speaks next';

  @override
  String directorCueHeld(Object name) {
    return 'Cue who speaks next — $name is held';
  }

  @override
  String get directorFacilitatorsNote =>
      'Scenario facilitators take turns in Player mode.';

  @override
  String get directorQuickBeats => 'Quick beats';

  @override
  String get directorSceneGoal => 'Scene goal';

  @override
  String get directorClearGoalTooltip => 'Clear the scene goal';

  @override
  String get directorGoalHint => 'Where should the scene go?';

  @override
  String get directorPinGoalTooltip => 'Pin the scene goal';

  @override
  String get directorWhispers => 'Whispers';

  @override
  String get directorWhisperHint =>
      '/whisper [name] [direction] tells one character something the others don\'t know.';

  @override
  String directorClearWhisperTooltip(Object name) {
    return 'Clear the whisper to $name';
  }

  @override
  String get directorAutoChatRun => 'Auto-chat run';

  @override
  String get directorNoLimit => 'No limit';

  @override
  String taskRowStaleDescription(Object description) {
    return '$description  · stale-skipped';
  }

  @override
  String get chipChaos => 'chaos';

  @override
  String get chipRecap => 'recap';

  @override
  String get chipPlaces => 'places';

  @override
  String get chipLore => 'lore';

  @override
  String get promisesPanelTitle => 'Promises';

  @override
  String get belongingsPanelTitle => 'Belongings';

  @override
  String objectivesOpenCount(Object count) {
    return '$count open';
  }

  @override
  String get lorebookHeader => 'Lorebook';

  @override
  String lorePromptUsage(Object budget, Object tokens) {
    return 'lore in prompt: $tokens / $budget tokens';
  }

  @override
  String loreDropped(Object count) {
    return '$count dropped';
  }

  @override
  String get loreAlways => 'always';

  @override
  String loreSticky(Object count) {
    return 'sticky $count';
  }

  @override
  String get loreWouldTrigger => 'Would trigger next';

  @override
  String loreMoreChips(Object count) {
    return '+$count more';
  }

  @override
  String get loreManageChat => 'Manage this chat\'s lore…';

  @override
  String get loreImportBook => 'Import a lorebook…';

  @override
  String get weatherTodayPrefix => 'Today:';

  @override
  String get weatherTomorrowPrefix => 'Tomorrow:';

  @override
  String growthReceiptEarned(Object count) {
    return 'Earned at message #$count';
  }

  @override
  String get growthKitOfferAria => 'Card kit offer';

  @override
  String get promiseMarkedKept => 'Marked kept — trust and bond updated.';

  @override
  String get promiseMarkedBroken => 'Marked broken — trust and bond updated.';

  @override
  String get promiseResolveBusy =>
      'Couldn’t resolve it right now — wait for the current reply to finish, then try again.';

  @override
  String get promiseUnreachable => 'Couldn’t reach the app — try again.';

  @override
  String get placesUpdateFailed => 'Could not update places';

  @override
  String get placesClimateFailed => 'Could not set climate';

  @override
  String get placesCustomThisChat => 'Custom (this chat)';

  @override
  String get placesMoveUp => 'Move up';

  @override
  String get placesMoveDown => 'Move down';

  @override
  String get placesDetach => 'Detach';

  @override
  String get placesChoose => 'Choose…';

  @override
  String get placesChooseNearby => 'Choose a nearby place…';

  @override
  String get placesNoPlacesLibrary => 'No places in the library yet.';

  @override
  String get placesNoneYet => 'None yet.';

  @override
  String placesSwitchFromDay(Object day) {
    return 'Switching applies from day $day on; earlier days keep the old weather.';
  }

  @override
  String get placesAsSetting => '(as setting)';

  @override
  String get chatLorebookModalTitle => 'This chat\'s lorebook';

  @override
  String get chatLorebookModalHint =>
      'Lore for this conversation only — it never touches the character or your Worlds library.';

  @override
  String get importLorebookTitle => 'Import Lorebook';

  @override
  String get importStepPickFile => 'Pick a file';

  @override
  String get importStepReview => 'Review';

  @override
  String get importStepDestination => 'Destination';

  @override
  String get importNoEntriesFound => 'No entries were found in this file.';

  @override
  String get importReadFailed =>
      'Could not read this file as a lorebook. Supported: SillyTavern, Chub, NovelAI, AgnAI, RisuAI, Front Porch.';

  @override
  String get importLorebookFailed => 'Import failed';

  @override
  String importWhereWorld(Object name) {
    return 'the world \"$name\"';
  }

  @override
  String importWhereCharacters(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# characters',
      one: '# character',
    );
    return '$_temp0';
  }

  @override
  String importWhereGroup(Object name) {
    return 'the group \"$name\"';
  }

  @override
  String get importWhereChat => 'this chat';

  @override
  String importReviewSummary(num count, Object name, num tokens) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# entries',
      one: '# entry',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tokens,
      locale: localeName,
      other: '# tokens',
      one: '# token',
    );
    return '$name · $_temp0 · ~$_temp1';
  }

  @override
  String importEntriesButton(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# entries',
      one: '# entry',
    );
    return 'Import $_temp0';
  }

  @override
  String importImportedNote(num count, Object where) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# entries',
      one: '# entry',
    );
    return 'Imported $_temp0 into $where.';
  }

  @override
  String get importChooseFile => 'Choose a lorebook file…';

  @override
  String get importFormatHint =>
      'JSON from SillyTavern, Chub, NovelAI, AgnAI, RisuAI, or Front Porch — the format is detected automatically.';

  @override
  String get importDestNewWorld => 'New World';

  @override
  String get importDestWorldHint =>
      'Shared library — attach to any character, group, or chat.';

  @override
  String get importWorldName => 'World name';

  @override
  String get importWorldDescription => 'Description (optional)';

  @override
  String get importDestCharacters => 'Into character(s)';

  @override
  String get importDestCharactersHint =>
      'Becomes part of their card and travels with them.';

  @override
  String get importDestGroup => 'This group';

  @override
  String get importDestGroupHint =>
      'Shared by everyone in the current group chat.';

  @override
  String get importDestChat => 'This chat only';

  @override
  String get importDestChatHint =>
      'Try a book in one conversation without touching your library.';

  @override
  String get directorAutoChatDelayAria => 'Auto-chat delay in seconds';

  @override
  String get directorPauseAutoChatTooltip =>
      'Pause auto-chat; Resume picks up the turns left';

  @override
  String get directorResumePausedTooltip => 'Pick the paused run back up';

  @override
  String get directorAutoChatStartTooltip =>
      'Let the cast keep talking on their own';

  @override
  String get directorPauseAutoChat => 'Pause auto-chat';

  @override
  String get directorResumeAutoChat => 'Resume auto-chat';

  @override
  String directorResumeAutoChatLeft(Object turnsLeft) {
    return 'Resume auto-chat ($turnsLeft left)';
  }

  @override
  String get directorAutoChat => 'Auto-chat';

  @override
  String get directorStopAutoChatTooltip => 'End this auto-chat run';

  @override
  String get directorStopAutoChat => 'Stop auto-chat';

  @override
  String get directorStepInTooltip =>
      'Walk back into the scene; a character greets you';

  @override
  String get directorStepOutTooltip =>
      'Leave the scene to direct it; the cast keeps talking';

  @override
  String get directorYouSteppedOut => 'You stepped out to direct';

  @override
  String directorMemberLeft(Object name) {
    return '$name left the scene';
  }

  @override
  String get directorCueShort => 'Cue';

  @override
  String get directorBeats => 'Beats';

  @override
  String get directorCueHeldTitle => 'Queued to speak next — click to cancel';

  @override
  String directorCueHoldTitle(Object name) {
    return 'Hold $name for the next turn';
  }

  @override
  String get directorGoalPlaceholder =>
      'Scene goal: where should the scene go?';

  @override
  String get directorAutoChatRunAria => 'Auto-chat run length';

  @override
  String directorTurnsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# turns',
      one: '# turn',
    );
    return '$_temp0';
  }

  @override
  String directorTurnsLeft(Object count) {
    return '$count left';
  }

  @override
  String avatarGalleryTitle(Object name) {
    return 'Avatar Gallery — $name';
  }

  @override
  String pocketsGateConfirmWithName(Object name) {
    return 'Turn off Pockets & Wardrobe for $name? There is no catch-up mechanic implemented. If you turn this off, their current inventory and wardrobe will be retained but no longer tracked — changes in the chat will not be reflected when you turn it back on. Are you sure you want to do this?';
  }

  @override
  String get journalToggleLabel => 'Journal (memories + recap)';

  @override
  String get journalIntervalLabel => 'Every (msgs)';

  @override
  String get chaosPressureStat => 'Pressure';

  @override
  String get chaosEventReadySuffix => ' · event ready';

  @override
  String get chaosAllowNsfw => 'Allow NSFW events';

  @override
  String chaosSettlingDown(num cooldownTurns) {
    String _temp0 = intl.Intl.pluralLogic(
      cooldownTurns,
      locale: localeName,
      other: 'messages',
      one: 'message',
    );
    return 'Settling down: no events for $cooldownTurns more $_temp0.';
  }

  @override
  String chaosBaseLine(Object base, Object growth) {
    return 'Base: $base% · +$growth% per turn · cap: 100%';
  }

  @override
  String get journalUpdatesReady => 'Journal updates ready';

  @override
  String journalProposalsWaiting(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# proposals waiting',
      one: '# proposal waiting',
    );
    return '$_temp0. Tap to review.';
  }

  @override
  String get objCheckingTag => ' · checking…';

  @override
  String get objCheckingCompletion => 'Checking objective & task completion…';

  @override
  String get nsfwTasksLabel => 'NSFW tasks';

  @override
  String get generateTasksButton => 'Generate tasks';

  @override
  String get taskCountAria => 'Task count';

  @override
  String get addTaskManualPlaceholder => 'Add a task manually…';

  @override
  String get goalPlaceholder => 'Set a goal for this character…';

  @override
  String get objectivesClearButton => 'Clear';

  @override
  String get objectivesAddButton => 'Add';

  @override
  String get objectivesTaskRemove => 'Remove';

  @override
  String get objectivesMakePrimary => 'Make primary';

  @override
  String get objectivesEmptyTag => 'none';

  @override
  String get oneShotModeAria => 'One-Shot Eval mode';

  @override
  String get sidebarResetTooltip => 'Restore the shipped sidebar order';

  @override
  String get castFocus => 'Focus';

  @override
  String get fixationChipHeader => 'Current fixation';

  @override
  String get fixationFixated => 'Fixated';

  @override
  String get tierDevoted => 'Devoted';

  @override
  String get tierEnamored => 'Enamored';

  @override
  String get tierInseparable => 'Inseparable';

  @override
  String get tierIntimate => 'Intimate';

  @override
  String get tierClose => 'Close';

  @override
  String get tierAmiable => 'Amiable';

  @override
  String get tierFriendly => 'Friendly';

  @override
  String get tierWarm => 'Warm';

  @override
  String get tierReceptive => 'Receptive';

  @override
  String get tierCordial => 'Cordial';

  @override
  String get tierNeutral => 'Neutral';

  @override
  String get tierReserved => 'Reserved';

  @override
  String get tierCool => 'Cool';

  @override
  String get tierUnimpressed => 'Unimpressed';

  @override
  String get tierAnnoyed => 'Annoyed';

  @override
  String get tierDisliked => 'Disliked';

  @override
  String get tierHostile => 'Hostile';

  @override
  String get tierAdversarial => 'Adversarial';

  @override
  String get tierDisdain => 'Disdain';

  @override
  String get tierContempt => 'Contempt';

  @override
  String get tierVitriolic => 'Vitriolic';

  @override
  String get tierSoulmateDevoted => 'Soulmate / Devoted';

  @override
  String get tierLifePartner => 'Life Partner';

  @override
  String get tierDeeplyAttached => 'Deeply Attached';

  @override
  String get tierDisappointed => 'Disappointed';

  @override
  String get tierFractured => 'Fractured';

  @override
  String get tierBrokenTrust => 'Broken Trust';

  @override
  String get tierDeepResentment => 'Deep Resentment';

  @override
  String get tierBlindTrust => 'Blind Trust';

  @override
  String get tierImplicitTrust => 'Implicit Trust';

  @override
  String get tierDeeplyTrusting => 'Deeply Trusting';

  @override
  String get tierConfidentTrust => 'Confident Trust';

  @override
  String get tierTrusting => 'Trusting';

  @override
  String get tierLeaningPositive => 'Leaning Positive';

  @override
  String get tierWarming => 'Warming';

  @override
  String get tierCautious => 'Cautious';

  @override
  String get tierGuarded => 'Guarded';

  @override
  String get tierSkeptical => 'Skeptical';

  @override
  String get tierWary => 'Wary';

  @override
  String get tierSuspicious => 'Suspicious';

  @override
  String get tierDistrustful => 'Distrustful';

  @override
  String get tierParanoid => 'Paranoid';

  @override
  String get tierUnknown => 'Unknown';

  @override
  String get heatTierCool => 'Cool';

  @override
  String get heatTierWarming => 'Warming';

  @override
  String get heatTierBuilding => 'Building';

  @override
  String get heatTierClimbing => 'Climbing';

  @override
  String get heatTierClose => 'Close';

  @override
  String get heatTierOnTheEdge => 'On the edge';

  @override
  String get arousalTierFeverish => 'Feverish';

  @override
  String get arousalTierEcstatic => 'Ecstatic';

  @override
  String get arousalTierOverwhelming => 'Overwhelming';

  @override
  String get arousalTierOvercome => 'Overcome';

  @override
  String get arousalTierIntense => 'Intense';

  @override
  String get arousalTierAroused => 'Aroused';

  @override
  String get arousalTierStimulated => 'Stimulated';

  @override
  String get arousalTierInterested => 'Interested';

  @override
  String get arousalTierAware => 'Aware';

  @override
  String get arousalTierNoticed => 'Noticed';

  @override
  String get arousalTierNeutral => 'Neutral';

  @override
  String get arousalTierDisinterested => 'Disinterested';

  @override
  String get arousalTierApathetic => 'Apathetic';

  @override
  String get arousalTierDistant => 'Distant';

  @override
  String get arousalTierCold => 'Cold';

  @override
  String get arousalTierRejected => 'Rejected';

  @override
  String get arousalTierRepelled => 'Repelled';

  @override
  String get arousalTierRevolted => 'Revolted';

  @override
  String get arousalTierAbhorrent => 'Abhorrent';

  @override
  String get arousalTierLoathing => 'Loathing';

  @override
  String get arousalTierDeserted => 'Deserted';

  @override
  String get arousalTierUnknown => 'Unknown';
}
