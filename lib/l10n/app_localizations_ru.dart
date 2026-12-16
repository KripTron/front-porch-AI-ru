// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get settings => 'Настройки';

  @override
  String get settingsSections => 'Разделы настроек';

  @override
  String get general => 'Общие';

  @override
  String get applicationSystem => 'Приложение и система';

  @override
  String get language => 'Язык';

  @override
  String get interfaceLanguage => 'Язык интерфейса';

  @override
  String get generatedContentLanguage => 'Язык генерации';

  @override
  String get speechRecognitionLanguage => 'Язык распознавания речи';

  @override
  String get automatic => 'Автоматически';

  @override
  String get languageSupportPending =>
      'Выбор будет применён после подключения языковой поддержки.';

  @override
  String get saving => 'Сохранение…';

  @override
  String get saveError => 'Не удалось сохранить. Попробуйте ещё раз.';

  @override
  String get navHome => 'Главная';

  @override
  String get navImageStudio => 'Студия изображений';

  @override
  String get navStoop => 'The Stoop';

  @override
  String get navAiCreator => 'ИИ-создатель персонажей';

  @override
  String get navCreateCharacter => 'Создать персонажа';

  @override
  String get navCreateGroup => 'Создать групповой чат';

  @override
  String get navManageModels => 'Управление моделями';

  @override
  String get navUserPersona => 'Персона пользователя';

  @override
  String get navWorlds => 'Миры';

  @override
  String get navBackups => 'Бэкапы и восстановление';

  @override
  String get navDiscord => 'Присоединиться к Discord';

  @override
  String get navCoffee => 'Buy Me a Coffee ☕';

  @override
  String get navAccount => 'Аккаунт';

  @override
  String get logout => 'Выйти';

  @override
  String get openMenu => 'Открыть меню';

  @override
  String get closeMenu => 'Закрыть меню';

  @override
  String get loading => 'Загрузка';

  @override
  String get groupChats => 'Групповые чаты';

  @override
  String get characters => 'Персонажи';

  @override
  String get noCharacters => 'Здесь пока нет персонажей.';

  @override
  String get emptyLibraryTitle => 'Начните с создания нового персонажа!';

  @override
  String get createNew => 'Создать нового';

  @override
  String get importCard => 'Импортировать карточку';

  @override
  String get aiCreate => 'Создать с ИИ';

  @override
  String get bulkImport => 'Пакетный импорт';

  @override
  String get importByaf => 'Импорт BYAF';

  @override
  String get homeView => 'Домашний вид';

  @override
  String get chatsView => 'Чаты';

  @override
  String get porchStories => 'Porch Stories';

  @override
  String get searchCharacters => 'Поиск персонажей…';

  @override
  String get searchFolder => 'Поиск в этой папке...';

  @override
  String get searchNameTag => 'Поиск по имени или тегу...';

  @override
  String get sortCharacters => 'Сортировка персонажей';

  @override
  String get sortName => 'Имя';

  @override
  String get sortRecent => 'Недавние';

  @override
  String get sortMostMessages => 'Больше сообщений';

  @override
  String get sortImportDate => 'Дата импорта';

  @override
  String get searchScope => 'Область поиска';

  @override
  String get whereToSearch => 'Где искать';

  @override
  String get scopeThisFolder => 'Эта папка';

  @override
  String get scopeSubfolders => '+ Вложенные папки';

  @override
  String get scopeEverywhere => 'Везде';

  @override
  String get scopeTopLevelOnly => 'Только верхний уровень';

  @override
  String get scopeThisFolderOnly => 'Только эта папка';

  @override
  String get scopeFolderSubfolders => 'Папка и вложенные';

  @override
  String get scopeAllCharacters => 'Все персонажи';

  @override
  String get cardSize => 'Размер карточек';

  @override
  String get refreshTooltip =>
      'Обновить список персонажей (внешние изменения, например Character Card Forge)';

  @override
  String get refreshMenuItem => 'Обновить список';

  @override
  String get multiSelectTooltip =>
      'Мультивыбор персонажей (для организации, переноса и т.д.)';

  @override
  String get multiSelectMenuItem => 'Мультивыбор';

  @override
  String get organizeTooltip => 'Разложить по папкам';

  @override
  String get organizeMenuItem => 'Разложить';

  @override
  String get newFolderCaps => 'Новая папка';

  @override
  String get newSubfolderCaps => 'Новая подпапка';

  @override
  String get importTooltip => 'Импорт или поиск персонажей';

  @override
  String get importMenuCards => 'Импорт карточек';

  @override
  String get importMenuFolder => 'Импорт папки';

  @override
  String get importMenuByaf => 'Импорт Backyard AI (.byaf)';

  @override
  String get importMenuPorch => 'Импорт .porch / .porchpack';

  @override
  String get moreLibraryActions => 'Другие действия библиотеки';

  @override
  String get importBusy => 'Импорт…';

  @override
  String get importButton => '⬆ Импорт ▾';

  @override
  String get exportBusy => 'Экспорт…';

  @override
  String get exportButton => '⬇ Экспорт';

  @override
  String get cancelSelection => 'Отменить выделение';

  @override
  String selectedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выбрано $count',
      many: 'Выбрано $count',
      few: 'Выбрано $count',
      one: 'Выбран $count',
    );
    return '$_temp0';
  }

  @override
  String hiddenSelected(Object count) {
    return ' ($count скрыто)';
  }

  @override
  String get selectAll => 'Выбрать все';

  @override
  String get selectNone => 'Снять выделение';

  @override
  String get moveButton => '📁 Переместить в папку';

  @override
  String get deleteButton => '🗑 Удалить';

  @override
  String get moreActions => 'Другие действия';

  @override
  String countCharacters(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count персонажей',
      many: '$count персонажей',
      few: '$count персонажа',
      one: '$count персонаж',
    );
    return '$_temp0';
  }

  @override
  String countGroups(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count групп',
      many: '$count групп',
      few: '$count группы',
      one: '$count группа',
    );
    return '· $_temp0';
  }

  @override
  String countMembers(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участников',
      many: '$count участников',
      few: '$count участника',
      one: '$count участник',
    );
    return '$_temp0';
  }

  @override
  String get guest => 'Гость';

  @override
  String get turnRandom => 'Случайный';

  @override
  String get turnRoundRobin => 'По очереди';

  @override
  String get menuStartNewChat => 'Начать новый чат';

  @override
  String get menuManageChats => 'Управление чатами';

  @override
  String get menuEditCharacter => 'Редактировать персонажа';

  @override
  String get menuAiEnhance => 'ИИ-улучшение';

  @override
  String get menuAvatarGallery => 'Галерея аватаров';

  @override
  String get menuDuplicateCharacter => 'Дублировать персонажа';

  @override
  String get menuUseAsPersona => 'Использовать как персону';

  @override
  String get menuExportPng => 'Экспорт PNG';

  @override
  String get menuExportJson => 'Экспорт JSON';

  @override
  String get menuMoveFolderEllipsis => 'Переместить в папку…';

  @override
  String get menuMoveFolder => 'Переместить в папку';

  @override
  String get menuRemoveFromFolder => 'Убрать из папки';

  @override
  String get delete => 'Удалить';

  @override
  String get menuEditGroup => 'Редактировать группу';

  @override
  String get menuDuplicateGroup => 'Дублировать группу';

  @override
  String get menuExtract => 'Извлечь персонажей';

  @override
  String get menuRenameFolder => 'Переименовать папку';

  @override
  String get menuDeleteFolderEllipsis => 'Удалить папку…';

  @override
  String get folderActionsTooltip =>
      'Действия с папкой (переименовать, удалить)';

  @override
  String get create => 'Создать';

  @override
  String get rename => 'Переименовать';

  @override
  String get close => 'Закрыть';

  @override
  String get cancel => 'Отмена';

  @override
  String get ok => 'ОК';

  @override
  String get newFolderTitle => 'Новая папка';

  @override
  String get newSubfolderTitle => 'Новая подпапка';

  @override
  String newSubfolderIn(Object folder) {
    return 'Новая подпапка в «$folder»';
  }

  @override
  String get renameFolderTitle => 'Переименовать папку';

  @override
  String get deleteFolderChoiceTitle => 'Удалить папку';

  @override
  String get deleteFolderOnly => 'Удалить только папку';

  @override
  String get deleteFolderPlusChars => 'Удалить папку и персонажей…';

  @override
  String get deleteFolderTitle => 'Удалить папку';

  @override
  String deleteFolderMessage(Object name) {
    return 'Удалить «$name»? Вложенные папки тоже будут удалены, а персонажи и группы внутри вернутся в корень (сами персонажи и группы сохраняются).';
  }

  @override
  String get deleteFolderDeepTitle => 'Удалить папку и персонажей';

  @override
  String deleteFolderDeepMessage(Object name) {
    return 'Это БЕЗВОЗВРАТНО удалит папку «$name», её вложенные папки и ВСЕХ персонажей внутри — карточки, изображения и история чатов. Групповые чаты внутри сохраняются и возвращаются в корень. Отмены и корзины нет.';
  }

  @override
  String desktopDeleteFolderDeepMessage(
    num count,
    String hasSubfolders,
    Object name,
  ) {
    String _temp0 = intl.Intl.selectLogic(hasSubfolders, {
      'true': ', её вложенные папки,',
      'false': '',
      'other': '',
    });
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count персонажей',
      many: '$count персонажей',
      few: '$count персонажа',
      one: '$count персонаж',
    );
    return 'Это БЕЗВОЗВРАТНО удалит папку «$name»$_temp0 и ВСЕ $_temp1 внутри — их карточки, файлы изображений, история чатов и связанные миры. Отмены и корзины нет.';
  }

  @override
  String get deleteEverything => 'Удалить всё';

  @override
  String deleteSelectedTitle(num count, String kind) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Удалить $count элементов',
      many: 'Удалить $count элементов',
      few: 'Удалить $count элемента',
      one: 'Удалить $count элемент',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Удалить $count персонажей',
      many: 'Удалить $count персонажей',
      few: 'Удалить $count персонажа',
      one: 'Удалить $count персонаж',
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
      other: '$count выбранных элементов',
      many: '$count выбранных элементов',
      few: '$count выбранных элемента',
      one: '$count выбранный элемент',
    );
    return 'Это БЕЗВОЗВРАТНО удалит $_temp0 — карточки персонажей, изображения, история чатов и групповые чаты (удаление группы сохраняет её персонажей-участников). Отмены и корзины нет.';
  }

  @override
  String deleteSelectedConfirm(Object count) {
    return 'Удалить $count';
  }

  @override
  String get deleteCharTitle => 'Удалить персонажа';

  @override
  String get deleteCharTitleCaps => 'Удалить персонажа';

  @override
  String deleteCharMessage(Object name) {
    return 'Безвозвратно удалить «$name» — карточку, изображение и история чата? Это нельзя отменить.';
  }

  @override
  String get deleteGroupTitle => 'Удалить группу';

  @override
  String get deleteGroupTitleCaps => 'Удалить группу';

  @override
  String deleteGroupMessage(Object name) {
    return 'Удалить группу «$name»? Группа и её чаты будут удалены (персонажи-участники не удаляются).';
  }

  @override
  String get extractTitle => 'Извлечь персонажей';

  @override
  String extractMessage(Object name) {
    return 'Скопировать всех участников «$name» в библиотеку как отдельных персонажей?';
  }

  @override
  String get extractConfirm => 'Извлечь';

  @override
  String get collisionTitle => 'Персонаж уже существует';

  @override
  String collisionMulti(num count, Object name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count персонажей',
      many: '$count персонажей',
      few: '$count персонажа',
      one: '$count персонаж',
    );
    return 'У вас уже есть $_temp0 с именем «$name». Оставить обоих (добавить ещё одного) или заменить одного — замена сохранит история чатов этой карточки.';
  }

  @override
  String collisionSingle(Object name) {
    return 'У вас уже есть персонаж с именем «$name». Оставить обоих (добавить ещё одну копию) или заменить существующую карточку, сохранив её история чатов.';
  }

  @override
  String get keepBoth => 'Оставить обоих';

  @override
  String get replaceExisting => 'Заменить существующий';

  @override
  String typeConfirmLabel(Object keyword) {
    return 'Введите $keyword для подтверждения:';
  }

  @override
  String get deleteKeyword => 'УДАЛИТЬ';

  @override
  String personaPickTitle(Object subject) {
    return 'Начать новый чат с $subject в качестве…';
  }

  @override
  String get badgeRecommended => 'Рекомендуется';

  @override
  String get badgeDefault => 'По умолчанию';

  @override
  String get noPersonas =>
      'Персон пока нет — будет использована ваша по умолчанию.';

  @override
  String get moveDialogTitle => 'Переместить в папку';

  @override
  String get moveNoFolderRoot => 'Без папки (корень)';

  @override
  String get moveDialogHome => 'Без папки (корень)';

  @override
  String get moveRootSubtitle => 'Вернуть на верхний уровень библиотеки';

  @override
  String get noFoldersYet => 'Папок пока нет. Сначала создайте одну.';

  @override
  String get noFoldersCreateBelow => 'Папок пока нет. Создайте одну ниже.';

  @override
  String personaNotice(Object name) {
    return '«$name» теперь персона. Выберите его в списке персон, чтобы играть от его лица.';
  }

  @override
  String moveCharTitle(Object name) {
    return 'Переместить «$name» в папку';
  }

  @override
  String get charDuplicated => 'Персонаж успешно дублирован.';

  @override
  String get groupDuplicated => 'Группа успешно дублирована.';

  @override
  String duplicateFailed(Object error) {
    return 'Не удалось дублировать: $error';
  }

  @override
  String get importSuccess => 'Персонаж успешно импортирован!';

  @override
  String importFailed(Object error) {
    return 'Импорт не удался: $error';
  }

  @override
  String importedByaf(Object name, Object note) {
    return 'Импортирован «$name» из Backyard AI$note!';
  }

  @override
  String importedChatNote(String branch, Object chats, Object messages) {
    String _temp0 = intl.Intl.selectLogic(branch, {
      'none': '',
      'one': ' с $messages сообщениями чата',
      'many': ' с $chats чатами ($messages сообщениями)',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String byafFailed(Object error) {
    return 'Не удалось импортировать .byaf: $error';
  }

  @override
  String get importByafTitle => 'Импорт Backyard AI';

  @override
  String get importDropped => 'Импорт перетащенных файлов';

  @override
  String importByafChars(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count персонажей',
      many: '$count персонажей',
      few: '$count персонажа',
      one: '$count персонаж',
    );
    return 'Импортировать $_temp0 Backyard AI?';
  }

  @override
  String importCount(Object count) {
    return 'Импортировать $count';
  }

  @override
  String get alsoImportHistory => 'Также импортировать историю чатов';

  @override
  String get applyByafSettings => 'Применить настройки моделей Backyard';

  @override
  String get importFromFolder => 'Импорт из папки';

  @override
  String get folderContains => 'Содержимое этой папки:';

  @override
  String openChatFailed(Object error) {
    return 'Не удалось открыть чат: $error';
  }

  @override
  String personaCreateFailed(Object error) {
    return 'Не удалось создать персону: $error';
  }

  @override
  String exportedTo(Object file) {
    return 'Экспортировано в $file';
  }

  @override
  String exportFailed(Object error) {
    return 'Экспорт не удался: $error';
  }

  @override
  String get groupImportFailed =>
      'Импорт группы не удался — ни одного участника не удалось создать.';

  @override
  String get noCharsInGroup => 'В этой группе не найдено персонажей.';

  @override
  String get emptyGroupExport => 'Нельзя экспортировать пустую группу';

  @override
  String groupCardExported(Object file) {
    return 'Карточка группы экспортирована в $file';
  }

  @override
  String groupExportFailed(Object error) {
    return 'Экспорт группы не удался: $error';
  }

  @override
  String deleteBulkTitle(num count, String kind) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Удалить $count персонажей',
      many: 'Удалить $count персонажей',
      few: 'Удалить $count персонажа',
      one: 'Удалить $count персонаж',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Удалить $count групп',
      many: 'Удалить $count групп',
      few: 'Удалить $count группы',
      one: 'Удалить $count группу',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Удалить $count элементов',
      many: 'Удалить $count элементов',
      few: 'Удалить $count элемента',
      one: 'Удалить $count элемент',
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
      other: '$count выбранных элементов',
      many: '$count выбранных элементов',
      few: '$count выбранных элемента',
      one: '$count выбранный элемент',
    );
    String _temp1 = intl.Intl.selectLogic(hasHidden, {
      'true': ' (из них $hidden скрыто вашим поиском или папкой)',
      'false': '',
      'other': '',
    });
    return 'Это БЕЗВОЗВРАТНО удалит $_temp0$_temp1 — карточки персонажей, файлы изображений, история чатов, связанные миры и групповые чаты (удаление группы НЕ удаляет её персонажей-участников, но её чаты пропадают). Отмены и корзины нет.';
  }

  @override
  String deletingProgress(Object done, Object total) {
    return 'Удаление… $done из $total';
  }

  @override
  String deletedItems(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Удалено $count элементов',
      many: 'Удалено $count элементов',
      few: 'Удалено $count элемента',
      one: 'Удалён $count элемент',
    );
    return '$_temp0.';
  }

  @override
  String extractedIndividuals(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Извлечено $count персонажей как отдельные.',
      many: 'Извлечено $count персонажей как отдельные.',
      few: 'Извлечено $count персонажа как отдельные.',
      one: 'Извлечён $count персонаж как отдельный.',
    );
    return '$_temp0';
  }

  @override
  String get startNewChatPlus => '+ Начать новый чат';

  @override
  String get noPastChats => 'Предыдущих чатов не найдено.';

  @override
  String sessionMsgs(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сообщений',
      many: '$count сообщений',
      few: '$count сообщения',
      one: '$count сообщение',
    );
    return '$_temp0';
  }

  @override
  String get deleteChatTooltip => 'Удалить чат';

  @override
  String get deleteChatTitle => 'Удалить чат?';

  @override
  String deleteChatMessage(Object preview) {
    return 'Этот чат и все его сообщения будут безвозвратно удалены.\n\n«$preview»';
  }

  @override
  String get editSessionTooltip => 'Изменить имя и описание';

  @override
  String get editSessionTitle => 'Изменить сессию чата';

  @override
  String get installHintTitle => 'Установить Front Porch';

  @override
  String get installHintBody =>
      'Добавьте его на домашний экран ради полноэкранного режима как приложения.';

  @override
  String get installBtn => 'Установить';

  @override
  String get dismiss => 'Скрыть';

  @override
  String get loadFailed => 'Не удалось загрузить персонажей';

  @override
  String get openChatFailedHook => 'Не удалось открыть чат';

  @override
  String get openGroupFailed => 'Не удалось открыть группу';

  @override
  String get startChatFailed => 'Не удалось запустить чат';

  @override
  String get createFolderFailed => 'Не удалось создать папку';

  @override
  String get renameFolderFailed => 'Не удалось переименовать папку';

  @override
  String get deleteFolderFailed => 'Не удалось удалить папку';

  @override
  String get duplicateFailedHook => 'Не удалось дублировать';

  @override
  String get deleteFailedHook => 'Не удалось удалить';

  @override
  String get moveFailed => 'Не удалось переместить';

  @override
  String get deleteSelectionFailed => 'Не удалось удалить выделенное';

  @override
  String get extractFailed => 'Не удалось извлечь персонажей';

  @override
  String extractedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Извлечено $count персонажей в библиотеку.',
      many: 'Извлечено $count персонажей в библиотеку.',
      few: 'Извлечено $count персонажа в библиотеку.',
      one: 'Извлечён $count персонаж в библиотеку.',
    );
    return '$_temp0';
  }

  @override
  String importChatsTitle(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count чатов',
      many: '$count чатов',
      few: '$count чата',
      one: '$count чат',
    );
    return 'Импортировать эти $_temp0 Backyard как…';
  }

  @override
  String importSummary(Object failed, Object ok) {
    return 'Импортировано $ok, не удалось: $failed. Поддерживаются PNG (V2), .json и .byaf.';
  }

  @override
  String get noImportableCards =>
      'Не найдено карточек PNG (V2), .json или .byaf для импорта.';

  @override
  String porchAndMore(Object count) {
    return ' и ещё $count';
  }

  @override
  String exportNotice(num count, Object file, String hasGroups) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count персонажей',
      many: '$count персонажей',
      few: '$count персонажа',
      one: '$count персонаж',
    );
    String _temp1 = intl.Intl.selectLogic(hasGroups, {
      'true': ' Группы были пропущены.',
      'false': '',
      'other': '',
    });
    return 'Сохранено $_temp0 в $file.$_temp1';
  }

  @override
  String importNotice(num chats, num count, String hasChats) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count персонажей',
      many: '$count персонажей',
      few: '$count персонажа',
      one: '$count персонаж',
    );
    String _temp1 = intl.Intl.pluralLogic(
      chats,
      locale: localeName,
      other: '$count чатами',
      many: '$count чатами',
      few: '$count чатами',
      one: '$count чатом',
    );
    String _temp2 = intl.Intl.selectLogic(hasChats, {
      'true': ' с $_temp1',
      'false': '',
      'other': '',
    });
    return 'Импортировано $_temp0$_temp2.';
  }

  @override
  String skippedNotice(Object count, Object names) {
    return 'Пропущено $count, которые у вас уже есть: $names.';
  }

  @override
  String get noCharsInFiles => 'В этих файлах не было персонажей.';

  @override
  String get exportIncomplete => 'Экспорт не завершился. Попробуйте снова.';

  @override
  String porchImportFailed(Object name) {
    return '«$name» не удалось импортировать. Попробуйте снова.';
  }

  @override
  String get sessionExpiredSend =>
      'Срок действия веб-сессии истёк. Войдите снова на этом устройстве, затем нажмите «Повторить».';

  @override
  String appProblemRetry(Object error) {
    return 'Front Porch AI столкнулся с проблемой на вашем компьютере ($error). Проверьте, что оно запущено, затем нажмите «Повторить».';
  }

  @override
  String messageRejected(Object error) {
    return 'Front Porch AI не принял это сообщение: $error';
  }

  @override
  String get unreachable =>
      'Не удалось подключиться к Front Porch AI. Проверьте, что приложение открыто на вашем компьютере и это устройство в той же сети, затем нажмите «Повторить».';

  @override
  String get sessionEnded => 'Ваша веб-сессия завершена. Войдите снова.';

  @override
  String chatOpenFailed(Object error) {
    return 'Front Porch AI не смог открыть этот чат: $error';
  }

  @override
  String actionFailedLead(Object what) {
    return 'Не удалось $what.';
  }

  @override
  String get actionSessionSuffix =>
      'Срок действия вашей веб-сессии истёк — войдите снова на этом устройстве.';

  @override
  String actionServerSuffix(Object error) {
    return 'Front Porch AI столкнулся с проблемой на вашем компьютере ($error). Проверьте, что оно запущено, затем попробуйте снова.';
  }

  @override
  String get actionNoAnswerSuffix =>
      'Front Porch AI не ответил — проверьте, что приложение открыто на вашем компьютере и это устройство в той же сети, затем попробуйте снова.';

  @override
  String get whatRegenerate => 'пересоздать тот ответ';

  @override
  String get whatContinue => 'продолжить тот ответ';

  @override
  String get whatDeleteMessage => 'удалить то сообщение';

  @override
  String get whatSwipe => 'пролистнуть тот ответ';

  @override
  String get whatSaveEdit => 'сохранить вашу правку';

  @override
  String get send => 'Отправить';

  @override
  String get stop => 'Остановить';

  @override
  String get stopGeneration => 'Остановить генерацию';

  @override
  String get sendMessageTooltip => 'Отправить сообщение';

  @override
  String get sendDirectorTooltip => 'Отправить режиссёрскую заметку';

  @override
  String get noApiConnection => 'Нет подключения к API';

  @override
  String get placeholderMessage => 'Сообщение…';

  @override
  String get placeholderDirect => 'Управляйте сценой…';

  @override
  String get desktopHintType => 'Введите сообщение...';

  @override
  String get desktopHintDirect => 'Управляйте сценой...';

  @override
  String get regenerate => 'Перегенерировать';

  @override
  String get desktopContinueGeneration => 'Продолжить генерацию';

  @override
  String get generateReply => 'Сгенерировать ответ';

  @override
  String generateReplyTooltip(Object shortcut) {
    return 'Сгенерировать ответ ($shortcut)';
  }

  @override
  String get regenMainTooltip =>
      'Перегенерировать главного персонажа (удалит ответ NPC)';

  @override
  String get previous => 'Предыдущий';

  @override
  String get nextGreet => 'Следующее приветствие';

  @override
  String get nextSwipe => 'Следующий / новый вариант';

  @override
  String get selectGreet => 'Выбрать приветствие';

  @override
  String get selectVariant => 'Выбрать вариант';

  @override
  String get edit => 'Редактировать';

  @override
  String get editMessageTooltip => 'Редактировать сообщение';

  @override
  String get back => 'Назад';

  @override
  String get toggleSidebar => 'Переключить боковую панель';

  @override
  String get chatTitleFallback => 'Чат';

  @override
  String get noCharacterSelected => 'Персонаж не выбран.';

  @override
  String get chooseCharacter => 'Выберите персонажа';

  @override
  String get tryAgain => 'Повторить';

  @override
  String get sending => 'Отправка…';

  @override
  String stillNotSent(Object text) {
    return 'Осталось здесь, не отправлено: «$text»';
  }

  @override
  String get deleteMessageTitle => 'Удалить сообщение';

  @override
  String get deleteMessageConfirm =>
      'Это нельзя отменить. Вы уверены, что хотите удалить это сообщение?';

  @override
  String get regenNote =>
      'Необязательная заметка к этому варианту. Оставьте пустым, чтобы просто попробовать снова.';

  @override
  String get regenPlaceholder =>
      'почему этот вариант не подошёл — необязательно';

  @override
  String get regenLookup => 'Найти это';

  @override
  String get whereToLook => 'Где искать';

  @override
  String get lookupPlaceholder => 'точные слова для поиска — необязательно';

  @override
  String get webChip => 'Web';

  @override
  String get wikiChip => 'Wiki';

  @override
  String get discardUnsaved => 'Отменить несохранённые изменения?';

  @override
  String get editMessageTitle => 'Редактировать сообщение';

  @override
  String get thinkingToggle => '💭 Размышления';

  @override
  String get editReasoningLabel =>
      'Редактировать размышления модели (теги не нужны)';

  @override
  String get reasoningPlaceholder =>
      'Размышления модели / цепочка рассуждений…';

  @override
  String get messageLabel => 'Сообщение';

  @override
  String get messagePlaceholder =>
      'Текст сообщения…  «диалог» и *действия* подсвечиваются';

  @override
  String charCountShort(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count символов',
      many: '$count символов',
      few: '$count символа',
      one: '$count символ',
    );
    return '$_temp0';
  }

  @override
  String charCountLong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count символов',
      many: '$count символов',
      few: '$count символа',
      one: '$count символ',
    );
    return '$_temp0';
  }

  @override
  String get unsavedSuffix => ' · Не сохранено';

  @override
  String get editFooter => 'Esc отмена · ⌘/Ctrl+Enter сохранить';

  @override
  String get deleteGroupFailedHook => 'Не удалось удалить группу';

  @override
  String desktopDeleteDeepTitle(num count, Object name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count персонажей',
      many: '$count персонажей',
      few: '$count персонажа',
      one: '$count персонаж',
    );
    return 'Удалить «$name» и $_temp0?';
  }

  @override
  String get updateAvailableTooltip => 'Доступно обновление!';

  @override
  String dropToMoveHere(Object count) {
    return 'Отпустите, чтобы переместить $count сюда';
  }

  @override
  String get sessionNameLabel => 'Название сессии';

  @override
  String get sessionNameHint => 'Например: «Приключение в лесу»';

  @override
  String get sessionDescriptionLabel => 'Описание';

  @override
  String get sessionDescriptionHint =>
      'Необязательно — отображается под отметкой времени';

  @override
  String continueChatTitle(Object name) {
    return 'Продолжить чат с $name?';
  }

  @override
  String badgeTotal(Object count) {
    return '$count всего';
  }

  @override
  String badgeUser(Object count) {
    return '$count от пользователя';
  }

  @override
  String get noCardsInFolder =>
      'В выбранной папке не найдено карточек персонажей (.png) или файлов Backyard AI (.byaf).';

  @override
  String bulkImportPartial(Object failed, num imported) {
    String _temp0 = intl.Intl.pluralLogic(
      imported,
      locale: localeName,
      other: '$imported персонажей',
      many: '$imported персонажей',
      few: '$imported персонажа',
      one: '$imported персонаж',
    );
    return 'Импортировано $_temp0 ($failed не удалось)';
  }

  @override
  String bulkImportDone(num imported) {
    String _temp0 = intl.Intl.pluralLogic(
      imported,
      locale: localeName,
      other: '$imported персонажей',
      many: '$imported персонажей',
      few: '$imported персонажа',
      one: '$imported персонаж',
    );
    return 'Импортировано $_temp0 успешно!';
  }

  @override
  String get startingImport => 'Запуск импорта…';

  @override
  String importingProgress(Object current, Object total) {
    return 'Идёт импорт $current из $total…';
  }

  @override
  String statImported(Object count) {
    return '$count импортировано';
  }

  @override
  String get cancelling => 'Отмена…';

  @override
  String deleteCharBody(Object name) {
    return 'Удалить «$name»?\n\nЭто безвозвратно удалит карточку персонажа и его изображение. Это действие нельзя отменить.';
  }

  @override
  String characterDeleted(Object name) {
    return '$name удалён.';
  }

  @override
  String deleteGroupBody(Object name) {
    return 'Удалить группу «$name»?\n\nСами персонажи НЕ будут удалены.';
  }

  @override
  String get folderNameHint => 'Название папки...';

  @override
  String deleteFolderDeepBody(num count, String hasSubfolders, Object name) {
    String _temp0 = intl.Intl.selectLogic(hasSubfolders, {
      'true': ', его вложенные папки,',
      'false': '',
      'other': '',
    });
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count персонажей',
      many: '$count персонажей',
      few: '$count персонажа',
      one: '$count персонаж',
    );
    return 'Это БЕЗВОЗВРАТНО удалит папку «$name»$_temp0 и ВСЕХ $_temp1 внутри — их карточки, файлы изображений, история чатов и любые связанные миры. Отмены и корзины нет.';
  }

  @override
  String get byafBatchNote =>
      'Каждый .byaf будет импортирован как карточка персонажа. (При пакетном импорте пофайловый предпросмотр не показывается.)';

  @override
  String get byafSettingsSubtitle =>
      'Каждый импорт использует значения сэмплера из своего архива (temperature, min-p, …) для импортированного чата';

  @override
  String folderImportPngCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count карточек персонажа (V2 PNG)',
      many: '$count карточек персонажа (V2 PNG)',
      few: '$count карточки персонажа (V2 PNG)',
      one: '$count карточка персонажа (V2 PNG)',
    );
    return '$_temp0';
  }

  @override
  String folderImportByafCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файлов Backyard AI (.byaf)',
      many: '$count файлов Backyard AI (.byaf)',
      few: '$count файла Backyard AI (.byaf)',
      one: '$count файл Backyard AI (.byaf)',
    );
    return '$_temp0';
  }

  @override
  String get alsoImportHistoryTheirs => 'также импортировать их историю чатов';

  @override
  String get applySettingsTheirs => 'применить их настройки моделей Backyard';

  @override
  String folderItemCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элементов',
      many: '$count элементов',
      few: '$count элемента',
      one: '$count элемент',
    );
    return '$_temp0';
  }

  @override
  String get folderNameHintPlain => 'Название папки';

  @override
  String movedOutOfFolder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элементов',
      many: '$count элементов',
      few: '$count элемента',
      one: '$count элемент',
    );
    return 'Перемещено $_temp0 из папки';
  }

  @override
  String movedToFolder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элементов',
      many: '$count элементов',
      few: '$count элемента',
      one: '$count элемент',
    );
    return 'Перемещено $_temp0 в папку';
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
      other: '$count персонажей',
      many: '$count персонажей',
      few: '$count персонажа',
      one: '$count персонаж',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count групп',
      many: '$count групп',
      few: '$count группы',
      one: '$count группу',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элементов',
      many: '$count элементов',
      few: '$count элемента',
      one: '$count элемент',
    );
    String _temp3 = intl.Intl.selectLogic(kind, {
      'characters': '$_temp0',
      'groups': '$_temp1',
      'items': '$_temp2',
      'other': '',
    });
    String _temp4 = intl.Intl.selectLogic(hasHidden, {
      'true': ' (из них $hidden скрыто)',
      'false': '',
      'other': '',
    });
    return 'Переместить $_temp3 в папку$_temp4';
  }

  @override
  String personaCreated(Object name) {
    return '«$name» теперь персона. Выберите его в списке персон, чтобы играть от его лица.';
  }

  @override
  String get nothingToExport => 'Нечего экспортировать';

  @override
  String get pickAtLeastOne =>
      'Выберите хотя бы одного персонажа. Группы пока нельзя экспортировать в .porch.';

  @override
  String get exportingCharacters => 'Экспорт персонажей';

  @override
  String get exportFailedWords =>
      'Экспорт не завершился. Попробуйте снова; если ошибка повторяется, экспортируйте меньше персонажей за раз.';

  @override
  String get saveCharactersDlg => 'Сохранение персонажей';

  @override
  String get importPorchDlg => 'Импорт персонажей Front Porch';

  @override
  String get importingCharacters => 'Импорт персонажей';

  @override
  String get importFailedWords =>
      'Импорт не завершился. Попробуйте снова; если ошибка повторяется, импортируйте меньше файлов за раз.';

  @override
  String get nothingNewImported => 'Ничего нового не импортировано';

  @override
  String get charactersImported => 'Персонажи импортированы';

  @override
  String get startingStatus => 'Запуск…';

  @override
  String get finishingStatus => 'Завершение…';

  @override
  String progressLine(Object done, Object name, Object total) {
    return '$name ($done из $total)';
  }

  @override
  String workStoppedTitle(Object title) {
    return 'Остановлено: $title';
  }

  @override
  String get exportCharCardDlg => 'Экспорт карточки персонажа';

  @override
  String get exportCharJsonDlg => 'Экспорт карточки персонажа (JSON)';

  @override
  String groupPartialImport(Object failed, Object name, num success) {
    String _temp0 = intl.Intl.pluralLogic(
      success,
      locale: localeName,
      other: '$success участников',
      many: '$success участников',
      few: '$success участника',
      one: '$success участник',
    );
    return 'Частичный импорт группы «$name»: $_temp0 успешно, $failed неудачно. Группа-оболочка создана только из успешных участников (их данные и приватные аватары полностью доступны; используйте «Separate to my library», чтобы извлечь любого как отдельного персонажа).';
  }

  @override
  String get exportGroupCardDlg => 'Экспорт карточки группы';

  @override
  String get suggestActionsThinking => 'Размышления…';

  @override
  String get suggestActionsLabel => 'Предлагаемые действия';

  @override
  String get suggestPillTooltip =>
      'Нажмите, чтобы добавить в поле сообщения. Удерживайте, чтобы отправить сразу.';

  @override
  String get inspectPromptTooltip => 'Осмотреть промпт';

  @override
  String get otherWordsTooltip => 'Другие слова';

  @override
  String get deletePermanently => 'Удалить навсегда';

  @override
  String get whatSwitchGreetings => 'переключить приветствия';

  @override
  String get editChangesKept => 'Ваши изменения всё ещё здесь.';

  @override
  String groupImported(num count, Object name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участниками',
      many: '$count участниками',
      few: '$count участниками',
      one: '$count участником',
    );
    return 'Импортирована группа «$name» с $_temp0!';
  }

  @override
  String statFailed(Object count) {
    return '$count не удалось';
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
      other: '$chars персонажей',
      many: '$chars персонажей',
      few: '$chars персонажа',
      one: '$chars персонаж',
    );
    String _temp1 = intl.Intl.pluralLogic(
      groups,
      locale: localeName,
      other: '$groups групп',
      many: '$groups групп',
      few: '$groups группы',
      one: '$groups группа',
    );
    String _temp2 = intl.Intl.selectLogic(hasGroups, {
      'true': ' и $_temp1',
      'false': '',
      'other': '',
    });
    String _temp3 = intl.Intl.selectLogic(hasGroups, {
      'true': '; группы сохраняются и возвращаются на верхний уровень',
      'false': '',
      'other': '',
    });
    return 'Удалить «$name»?\n\n• Только папку: $_temp0$_temp2 вернутся на верхний уровень.\n• Папку и персонажей: БЕЗВОЗВРАТНО удалит папку И всех персонажей внутри неё (включая вложенные папки)$_temp3.';
  }

  @override
  String get continueAction => 'Продолжить';

  @override
  String get save => 'Сохранить';

  @override
  String get sidebarToggleBar => 'Переключить боковую панель';

  @override
  String hostSubtitleCharacters(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count персонажей',
      many: '$count персонажей',
      few: '$count персонажа',
      one: '$count персонаж',
    );
    return '$_temp0';
  }

  @override
  String hostSubtitleWithTurn(num count, Object turnOrder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count персонажей',
      many: '$count персонажей',
      few: '$count персонажа',
      one: '$count персонаж',
    );
    return '$_temp0 • $turnOrder';
  }

  @override
  String get sidebarResetToDefault => 'Сбросить по умолчанию';

  @override
  String get sidebarResetTitleDesktop => 'Сбросить сайдбар по умолчанию?';

  @override
  String get sidebarResetBodyDesktop =>
      'Порядок сайдбара общий для всех чатов. Сброс вернёт каждый раздел и закладку аккордеона к порядку, с которым приложение пришло, а ваша раскладка будет потеряна.';

  @override
  String get sidebarResetConfirmWeb =>
      'Сбросить сайдбар к порядку по умолчанию? Ваша раскладка общая для всех чатов и будет потеряна.';

  @override
  String get sidebarKeepMine => 'Оставить мою';

  @override
  String get sidebarResetAction => 'Сбросить';

  @override
  String get sidebarLockLayout => 'Зафиксировать макет';

  @override
  String get sidebarLayoutLocked => 'Макет зафиксирован';

  @override
  String get sidebarLockTooltipLocked =>
      'Разрешить перетаскивание сайдбара снова';

  @override
  String get sidebarLockTooltipUnlocked =>
      'Остановить случайное перетаскивание сайдбара';

  @override
  String get sidebarDragToReorder => 'Перетащите, чтобы изменить порядок';

  @override
  String get sidebarMainSettings => 'Основные настройки';

  @override
  String get sidebarMenuChatSettings => 'Настройки чата';

  @override
  String get sidebarMenuModelSettings => 'Настройки модели';

  @override
  String get sidebarMenuUiSettings => 'Настройки интерфейса';

  @override
  String get sidebarMenuTtsSettings => 'Настройки TTS';

  @override
  String get sidebarMenuEditGroup => 'Изменить группу…';

  @override
  String get portraitNextLook => 'Следующий образ';

  @override
  String get portraitPrevLook => 'Предыдущий образ';

  @override
  String get castPresenceWithYou => 'С тобой';

  @override
  String get castPresenceAway => 'Отошёл';

  @override
  String get castPresenceAtWork => 'На работе';

  @override
  String get castPresenceMarkAway => 'Отметить как «Отошёл»';

  @override
  String get castSendAway => 'Отдалить';

  @override
  String get castBringBack => 'Вернуть';

  @override
  String get castQueueToSpeakNext => 'Поставить в очередь';

  @override
  String get castCancelQueuedTurn => 'Отменить очередь';

  @override
  String get castQueuedTooltip =>
      'В очереди на следующий ход — нажмите, чтобы отменить';

  @override
  String castQueueTooltip(Object name) {
    return 'Поставить $name в очередь на следующий ход';
  }

  @override
  String get castPromote => 'Повысить';

  @override
  String get castPromoteFull => 'Сделать полным участником';

  @override
  String get castStatusTooltipWeb =>
      'Только статус — ПКМ (или долгое нажатие), чтобы отдалить или вернуть';

  @override
  String get castStatusTooltipDesktop =>
      'Только статус — ПКМ по этому лицу (или удерживать), чтобы отдалить';

  @override
  String castChaosTooltip(Object name) {
    return 'У $name включён Режим хаоса';
  }

  @override
  String get castNext => 'След';

  @override
  String get castNextCaps => 'СЛЕД';

  @override
  String get castNextPillIcon => '⏭ След';

  @override
  String get castQueuedPillIcon => '✓ СЛЕД';

  @override
  String get castNewCharacterLead => 'Упомянут новый персонаж: ';

  @override
  String get castAddToScene => 'Добавить в сцену';

  @override
  String get guestBadge => 'ГОСТЬ';

  @override
  String get groupDynamicsTitle => 'Динамика группы';

  @override
  String groupDynamicsHowFeels(Object member) {
    return 'Как $member относится к остальным. Только чтение.';
  }

  @override
  String groupDynamicsBarTooltip(Object member, Object other) {
    return '$member к $other. Меняется, пока они разговаривают и действуют друг относительно друга.';
  }

  @override
  String get groupDynamicsTooSmall =>
      'Чувства между персонажами отслеживаются в группах из двух–четырёх персонажей.';

  @override
  String timeStripDateDay(Object date, Object day) {
    return '$date · День $day';
  }

  @override
  String get timeBack30 => 'Назад на 30 минут';

  @override
  String get timeForward30 => 'Вперёд на 30 минут';

  @override
  String get timeClockPaused => 'Часы истории на паузе';

  @override
  String get timeNudgeEarlier => '◀ Раньше';

  @override
  String get timeNudgeLater => 'Позже ▶';

  @override
  String get timeDawn => 'Рассвет';

  @override
  String get timeMorning => 'Утро';

  @override
  String get timeLateMorning => 'Позднее утро';

  @override
  String get timeAfternoon => 'День';

  @override
  String get timeEvening => 'Вечер';

  @override
  String get timeNight => 'Ночь';

  @override
  String get timeClearToday => 'Очистить сегодня';

  @override
  String get todayClearPlan => 'Очистить план на сегодня';

  @override
  String get todayHoldHeader => 'СЕГОДНЯ';

  @override
  String get calendarTitle => '📅 Календарь истории';

  @override
  String get calendarStoryBegins => 'Начало истории';

  @override
  String get calendarNow => 'Сейчас';

  @override
  String get calendarMemories => 'Воспоминания: ';

  @override
  String get calendarClearButton => 'Очистить';

  @override
  String calendarNoDated(Object owner) {
    return 'Пока нет датированных воспоминаний — дневник $owner отмечает календарь по мере того, как история разворачивается.';
  }

  @override
  String calendarTapDay(Object owner) {
    return 'Нажмите на отмеченный день, чтобы прочитать, что $owner помнит о нём.';
  }

  @override
  String calendarDayHeader(Object date, Object day) {
    return 'ДЕНЬ $day — $date';
  }

  @override
  String calendarFelt(Object feeling) {
    return 'ощущение: $feeling';
  }

  @override
  String calendarFeltPinned(Object feeling) {
    return 'ощущение: $feeling · закреплено';
  }

  @override
  String get pinnedSuffix => ' · закреплено';

  @override
  String dayLabel(Object day) {
    return 'День $day';
  }

  @override
  String get undatedLabel => 'Без даты';

  @override
  String get loadingEllipsis => 'Загрузка…';

  @override
  String get failedToLoad => 'Не удалось загрузить';

  @override
  String get saveFailed => 'Не удалось сохранить';

  @override
  String get authorNoteTitle => 'Примечание автора';

  @override
  String get noteSubOff => 'выкл';

  @override
  String noteSubActive(Object strength) {
    return 'активно · сила $strength';
  }

  @override
  String get noteSaveButton => 'Сохранить примечание';

  @override
  String get notePlaceholder =>
      'Управляйте повествованием (внедряется ближе к концу контекста)…';

  @override
  String get noteStrengthPrefix => 'Сила: ';

  @override
  String noteStrengthTier(Object strength, Object tier) {
    return '$strength — $tier';
  }

  @override
  String get noteTierTooltip =>
      'Управляет тем, насколько сильно применяется примечание автора.\nСлабо: мягкая подсказка, которую ИИ может учесть.\nУмеренно: стандартная вставка в контекст.\nСильно: срочная директива, которую ИИ должен применить немедленно.';

  @override
  String get noteTierSubtle => 'Слабо';

  @override
  String get noteTierModerate => 'Умеренно';

  @override
  String get noteTierStrong => 'Сильно';

  @override
  String get tierOff => 'Выкл';

  @override
  String get noteInstructionsPlaceholder =>
      'Инструкции, внедряемые в контекст...';

  @override
  String get groupLorebookUnreadable =>
      'Лорбук этой группы не удалось прочитать, поэтому его записи не используются. Откройте «Изменить группу», вкладку «Лорбук», чтобы вернуть его.';

  @override
  String get characterStateTitle => 'Состояние персонажа';

  @override
  String get realismEngineSwitchAria => 'Движок реализма';

  @override
  String get realismOffNote => 'Реализм выключен';

  @override
  String get realismOffPorchLifeNoChat =>
      'Движок реализма выключен в Porch Life, поэтому ни один чат его не запускает. Выбор этого чата сохранён.';

  @override
  String get realismOffPorchLifeKept =>
      'Движок реализма выключен в Porch Life. Выбор этого чата сохранён.';

  @override
  String get realismStartsAgain =>
      'Реализм снова включится, когда этот ответ закончится.';

  @override
  String get realismOffThisChat =>
      'Движок реализма выключен для этого чата — переведите переключатель, чтобы отслеживать связь, доверие, настроение и время сцены для этого персонажа.';

  @override
  String realismOffMember(Object name) {
    return 'Движок реализма выключен для $name в этом чате — переведите переключатель, чтобы отслеживать связь, доверие, настроение и время сцены для них.';
  }

  @override
  String get liteNpcNote =>
      'Лайт-NPC — без отслеживания реализма и потребностей для этого гостя.';

  @override
  String get thisCharacter => 'Этот персонаж';

  @override
  String get bondShortTerm => 'Краткосрочная связь';

  @override
  String get bondLongTerm => 'Долгосрочная связь';

  @override
  String get bondShortTermTooltip =>
      'Краткосрочная динамика: непосредственное «напряжение в комнате» или то, как они чувствуют вас прямо сейчас. Быстро меняется на основе недавних событий.';

  @override
  String get bondLongTermTooltip =>
      'Долгосрочные отношения: ваша глубокая, всеобъемлющая история вместе. Медленно меняется и закладывает основу ваших взаимодействий.';

  @override
  String get trustLabel => 'Доверие';

  @override
  String get trustTooltip =>
      'Доверие: паранойя против абсолютной веры. Определяет, будет ли персонаж сомневаться в ваших мотивах или легко вам верить.';

  @override
  String get afterglowLabel => 'Afterglow';

  @override
  String get afterglowSwitchAria => 'Afterglow';

  @override
  String get lustLabel => 'Вожделение';

  @override
  String get lustTooltip =>
      'Вожделение: насколько сильно они этого хотят. Это влияет на то, как они действуют, а не на то, когда заканчивают.';

  @override
  String lustBarLabel(Object tier) {
    return 'Вожделение: $tier';
  }

  @override
  String get heatLabel => 'Жар';

  @override
  String get heatTooltip =>
      'Жар: насколько они близки к разрядке. Накапливается только при интимном контакте и спадает, когда он прекращается.';

  @override
  String heatBarLabel(Object tier) {
    return 'Жар: $tier';
  }

  @override
  String get fixationLabel => 'Фиксация';

  @override
  String get needsLabel => 'Потребности';

  @override
  String get needsSwitchAria => 'Потребности';

  @override
  String get needsOffPorchLife =>
      'Выключено в Porch Life, поэтому ни один чат не запускает Потребности. Выбор этого чата сохранён.';

  @override
  String get needHunger => 'Голод';

  @override
  String get needBladder => 'Туалет';

  @override
  String get needEnergy => 'Энергия';

  @override
  String get needSocial => 'Общение';

  @override
  String get needFun => 'Развлечение';

  @override
  String get needHygiene => 'Гигиена';

  @override
  String get needComfort => 'Комфорт';

  @override
  String get pocketsWardrobeLabel => 'Карманы и гардероб';

  @override
  String get pocketsWardrobeSwitchAria => 'Карманы и гардероб';

  @override
  String pocketsGateTitleWeb(Object who) {
    return 'Выключить Карманы и гардероб для $who?';
  }

  @override
  String get pocketsGateBodyWeb =>
      'Механика догона не реализована. Если вы выключите это, их текущий инвентарь и гардероб будут сохранены, но больше не будут отслеживаться — изменения в чате не отобразятся, когда вы включите его обратно. Вы уверены, что хотите это сделать?';

  @override
  String pocketsGateBodyDesktop(Object whose) {
    return 'Механика догона не реализована. Если вы выключите это, $whose текущий инвентарь и гардероб будут сохранены, но больше не будут отслеживаться — изменения в чате не отобразятся, когда вы включите его обратно. Вы уверены, что хотите это сделать?';
  }

  @override
  String get pocketsGateNoKeep => 'Нет, оставить включённым';

  @override
  String get pocketsGateYesOff => 'Да, выключить';

  @override
  String get pocketsGateOffWeb =>
      'Выключено в Porch Life, поэтому ни один чат не отслеживает карманы. Выбор этого чата сохранён.';

  @override
  String get pocketsGateOffDesktop =>
      'Карманы и гардероб выключены в Porch Life. Этот чат хранит свой выбор на случай, когда они вернутся.';

  @override
  String pocketsRetainedNamed(Object name) {
    return 'Инвентарь $name сохранён, но не отслеживается. Включите его обратно, чтобы следовать за историей.';
  }

  @override
  String get pocketsRetainedNoName =>
      'Инвентарь сохранён, но не отслеживается. Включите его обратно, чтобы следовать за историей.';

  @override
  String get pocketsNameFallbackUpper => 'Ваш персонаж';

  @override
  String get pocketsNameFallbackLower => 'ваш персонаж';

  @override
  String get pocketsWearing => 'Надето';

  @override
  String get pocketsCarrying => 'При себе';

  @override
  String get pocketsSetAside => 'Отложено';

  @override
  String get pocketsPutClothesOn => 'Наденьте одежду';

  @override
  String get pocketsPutOn => 'Надеть';

  @override
  String get pocketsGive => 'Подарить';

  @override
  String get pocketsAdd => 'Добавить';

  @override
  String get pocketsGiveTooltip =>
      'Передать в сцене — они будут знать, что это от вас';

  @override
  String get pocketsAddTooltip =>
      'Тихо подсунуть — они удивятся, обнаружив это';

  @override
  String get pocketsPutOnTooltip =>
      'Отметить, что это надето — в следующем ответе они просто одеты';

  @override
  String get pocketsRemoveTooltip => 'Убрать из записи';

  @override
  String get pocketPlaceholderWorn => 'красное платье';

  @override
  String get pocketPlaceholderCarried => 'латунный ключ (потёртый)';

  @override
  String get boonsBogiesTitle => 'Дары и слабости';

  @override
  String get boonsBogiesSwitchAria => 'Дары и слабости';

  @override
  String get boonsHeader => 'Дары';

  @override
  String get bogiesHeader => 'Слабости';

  @override
  String get bbOffDesktop =>
      'Выключено в Porch Life — этот чат хранит свой выбор на случай, когда оно вернётся.';

  @override
  String get bbOffWeb =>
      'Выключено в Porch Life, поэтому ни один чат не запускает Дары и слабости. Выбор этого чата сохранён.';

  @override
  String get bbEmpty =>
      'Пока ни даров, ни слабостей — набор из карточек появится при открытии чата.';

  @override
  String get bbChipBoonUpper => 'ДАР';

  @override
  String get bbChipBogeyUpper => 'СЛАБОСТЬ';

  @override
  String get bbChipBoon => 'Дар';

  @override
  String get bbChipBogey => 'Слабость';

  @override
  String get bbTierNovice => 'Новичок';

  @override
  String get bbTierSkilled => 'Опытный';

  @override
  String get bbTierMaster => 'Мастер';

  @override
  String bbBogeyCap(Object cap, Object count) {
    return '$count из $cap';
  }

  @override
  String get bogeyNotLinked => 'Не связано с даром';

  @override
  String bogeyHeldBy(Object content, Object tier) {
    return 'Сдерживается: $content ($tier)';
  }

  @override
  String get bogeyLinkButton => 'Связать';

  @override
  String get bogeyChangeButton => 'Изменить';

  @override
  String get bogeyPickerTitle => 'Какой дар сдерживает это?';

  @override
  String get bogeyPickerNoBoon => 'Нет дара';

  @override
  String get momentsHeader => 'Моменты';

  @override
  String momentsUnread(Object count) {
    return '$count новых';
  }

  @override
  String get momentsAsksBadge => 'СПРАШИВАЕТ';

  @override
  String get momentsReject => 'Отклонить';

  @override
  String get momentsAccept => 'Принять';

  @override
  String get momentsReplay => 'Повторить';

  @override
  String bogeyCapFullNotice(Object owner) {
    return '$owner уже несёт три слабости — сначала преодолейте одну.';
  }

  @override
  String get ambitionsLabel => 'Амбиции';

  @override
  String ambitionStepToward(Object text) {
    return 'Шаг к цели: $text';
  }

  @override
  String get stateOn => 'вкл';

  @override
  String get wikiScopeNote =>
      'Ищет только по этой вики (MediaWiki / Fandom). Не Google.';

  @override
  String get wikiNoneOff => 'Нет (выключено для этого чата)';

  @override
  String get memoryTitle => 'Память';

  @override
  String get memoryRagTitle => 'Память (RAG)';

  @override
  String get useMemoryRag => 'Использовать память (RAG)';

  @override
  String get memoryOffEverywhere =>
      'Память выключена во всех чатах. Включите её в сайдбаре чата один на один. Выбор этой группы сохранён.';

  @override
  String get memorySetupDesktopOnly =>
      'Настройка памяти выполняется в десктопном приложении (одна локальная модель ~550 МБ).';

  @override
  String get memoryEngineReadyWeb =>
      'Движок памяти готов — приватно на этом компьютере.';

  @override
  String get memoryEngineReadyDesktop => 'Движок памяти готов';

  @override
  String get memoryRunsFully => 'Работает полностью на этом компьютере.';

  @override
  String get memorySettingUp => 'Настраиваем память…';

  @override
  String get memoryPleaseWait => 'Подождите.';

  @override
  String get memorySetupFailedTitle => 'Настройка не удалась';

  @override
  String memorySetupFailedWeb(Object error) {
    return 'Настройка не удалась: $error. Повторите загрузку в десктопном приложении.';
  }

  @override
  String get memoryModelFound => 'Модель найдена, но она не запускается';

  @override
  String get memoryEngineStarting => 'Запускаем движок памяти…';

  @override
  String get memoryLoadingLocal => 'Загружаем локальную модель.';

  @override
  String get memoryModelMissingTitle => 'Модель памяти не установлена';

  @override
  String get memoryModelMissingWeb =>
      'Модель памяти ещё не установлена. Откройте этот чат в десктопном приложении и включите Память, чтобы скачать её (~550 МБ, один раз).';

  @override
  String get memoryOneFreeDownload =>
      'Одна бесплатная загрузка (~550 МБ). После этого ничего не покидает ваш компьютер.';

  @override
  String get ragRetrySetup => 'Повторить настройку';

  @override
  String get ragDownloadModel => 'Скачать модель (~550 МБ)';

  @override
  String get receiptNothingScrolled =>
      'Прошлый ответ: ничего не ушло из поля зрения — поиск не нужен.';

  @override
  String get receiptEngineError =>
      'Прошлый ответ: попытались поискать в архиве, но движок памяти столкнулся с ошибкой — ничего не удалось вернуть.';

  @override
  String get receiptNoCues =>
      'Прошлый ответ: старые сообщения ушли из поля зрения, но не было подсказки, чтобы их найти (цитируйте строку, чтобы к ней вернуться).';

  @override
  String get receiptNotOperationalWeb =>
      'Прошлый ответ: старые сообщения ушли из поля зрения, но движок памяти не готов — установите или запустите Память на десктопном хосте, чтобы найти их.';

  @override
  String get receiptNotOperationalDesktop =>
      'Прошлый ответ: старые сообщения ушли из поля зрения, но движок памяти не готов — установите или запустите Память, чтобы найти их.';

  @override
  String get receiptSearchedNothing =>
      'Прошлый ответ: искали в архиве — ничего достаточно релевантного не удалось вернуть.';

  @override
  String receiptWovenIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'воспоминаний',
      many: 'воспоминаний',
      few: 'воспоминания',
      one: 'воспоминание',
    );
    return 'Прошлый ответ: $count $_temp0 вплетено.';
  }

  @override
  String receiptSuffixTrimmed(Object count) {
    return '$count обрезано ради места';
  }

  @override
  String receiptSuffixDeduped(Object count) {
    return '$count уже покрыто дневником';
  }

  @override
  String get receiptStampOtherChat => 'другой чат';

  @override
  String get sourcesLabel => 'Источники';

  @override
  String sourcesCount(Object count) {
    return 'Источники ($count)';
  }

  @override
  String get dataBankTitle => 'Хранилище данных';

  @override
  String bankHeader(Object owner) {
    return 'Хранилище данных — $owner';
  }

  @override
  String get bankIncludeOthers => 'Включать воспоминания других персонажей:';

  @override
  String get bankNoOthers => 'Других персонажей нет.';

  @override
  String bankIncludeFromName(Object name) {
    return 'Включать воспоминания $name';
  }

  @override
  String get bankImportFileAria => 'Импортировать файл в хранилище данных';

  @override
  String bankStats(Object embedded, Object entries) {
    return '$entries записей, $embedded с эмбеддингами';
  }

  @override
  String bankStatsUnembedded(Object count) {
    return ', $count нужно встроить';
  }

  @override
  String get bankImporting => 'Импорт…';

  @override
  String get bankDeleting => 'Удаление…';

  @override
  String get bankEmbedding => 'Создание эмбеддингов…';

  @override
  String get bankEditEntry => 'Изменить запись';

  @override
  String get bankNewEntry => 'Новая запись';

  @override
  String get bankFieldTitle => 'Заголовок';

  @override
  String get bankFieldContent => 'Содержание';

  @override
  String get bankTitlePlaceholder =>
      'например, «Предыстория», «Лор мира», «История персонажа»';

  @override
  String get bankContentPlaceholder => 'Введите текст знаний...';

  @override
  String get bankAddEntry => 'Добавить запись';

  @override
  String get bankImportFileButton => 'Импортировать файл';

  @override
  String bankEmbedButton(Object count) {
    return 'Эмбеддинг ($count)';
  }

  @override
  String get bankSupports =>
      'Поддерживаются: .txt, .md, .pdf, .json, .csv, .xml, .html, .yml';

  @override
  String get bankEmptyTitle => 'Записей пока нет';

  @override
  String get bankEmptyBody =>
      'Добавьте текст или импортируйте файлы, чтобы собрать базу знаний.';

  @override
  String get bankEmptyRag =>
      'RAG находит подходящие записи во время разговоров.';

  @override
  String get bankEmbeddedAria => 'С эмбеддингом';

  @override
  String get bankNotEmbeddedAria => 'Без эмбеддинга';

  @override
  String bankWords(Object count) {
    return '$count сл.';
  }

  @override
  String bankEditAria(Object title) {
    return 'Изменить $title';
  }

  @override
  String bankDeleteAria(Object title) {
    return 'Удалить $title';
  }

  @override
  String get ragPastMoments => 'Прошлых моментов на ответ';

  @override
  String get ragAllValue => 'Все';

  @override
  String get ragBringBackHint =>
      'Вернуть каждое сильное совпадение (может получиться длинно).';

  @override
  String get ragWeaveHintDesktop =>
      'Сколько старых моментов вплетать в каждый ответ.';

  @override
  String get ragWeaveHintWeb =>
      'Сколько старых моментов вплетать в каждый ответ (0 = все сильные совпадения).';

  @override
  String get ragMomentKeep => 'Сколько момента сохранять';

  @override
  String get ragWindowHint =>
      'Каждое сохранённое воспоминание — короткий отрезок разговора. Больше — сохраняется больше исходной сцены; меньше — воспоминание компактнее.';

  @override
  String get ragPrivateNote =>
      'Приватно на этом компьютере — используется локальная модель эмбеддингов, а не облако.';

  @override
  String messagesLabel(Object count) {
    return '$count сообщений';
  }

  @override
  String get ragMessagesPerMoment => 'Сообщений на момент';

  @override
  String get ragSceneKeepHintWeb =>
      'Сколько сохранять из каждой прошлой сцены (3–10 сообщений).';

  @override
  String get journalTitle => 'Дневник';

  @override
  String get journalAndMemory => 'Дневник и память';

  @override
  String get journalOn => 'Дневник вкл';

  @override
  String get journalOff => 'Дневник выкл';

  @override
  String get ragOn => 'RAG вкл';

  @override
  String get ragOff => 'RAG выкл';

  @override
  String get journalPlantMemory => 'Добавить воспоминание';

  @override
  String journalPlantIn(Object name) {
    return 'Добавить воспоминание в дневник $name';
  }

  @override
  String get journalEditMemory => 'Изменить воспоминание';

  @override
  String journalEmpty(Object name) {
    return 'Дневник $name пуст — добавьте воспоминание или дождитесь следующего прохода.';
  }

  @override
  String journalReviewBanner(Object count) {
    return '📖 Обновления дневника готовы — ждёт $count предложений(ов). Нажмите, чтобы просмотреть.';
  }

  @override
  String journalPendingCount(Object count) {
    return '$count предложений(ов) на обновление — нажмите, чтобы просмотреть';
  }

  @override
  String journalReadUpTo(Object count) {
    return 'Дневник прочитал до сообщения №$count';
  }

  @override
  String journalNoMemories(Object name) {
    return 'У $name пока нет воспоминаний об этом чате — записи появятся по мере разговора.';
  }

  @override
  String get journalRetireTooltip => 'Убрать это воспоминание';

  @override
  String get journalRetireConfirm =>
      'Убрать это воспоминание из дневника? Разговор не затронется.';

  @override
  String journalReceiptGo(Object count) {
    return 'Перейти к сообщению №$count';
  }

  @override
  String journalReceiptFrom(Object count) {
    return 'Из сообщения №$count';
  }

  @override
  String get journalCatAboutUser => 'о пользователе';

  @override
  String get journalCatAboutUs => 'о нас';

  @override
  String get journalCatMoment => 'момент';

  @override
  String get journalCatPromise => 'обещание';

  @override
  String get journalFeelingLabel => 'Чувство (необязательно)';

  @override
  String get journalFeelingPlaceholder => 'тёплое, задумчивое, гордое…';

  @override
  String get journalMemoryPlaceholder =>
      'Одно воспоминание их словами — «Я оставил ключи на тумбочке в прихожей.»';

  @override
  String get journalOpen => 'Открыто';

  @override
  String get recapWhereWeAre => 'Где мы сейчас';

  @override
  String get recapJournalOffWeb =>
      'Дневник выключен: долгосрочная память и эта сводка приостановлены, поэтому персонаж помнит только то, что всё ещё помещается в окно контекста.';

  @override
  String get recapJournalOffDesktop =>
      'Дневник выключен: долгосрочная память и эта сводка приостановлены, поэтому персонаж помнит только то, что всё ещё помещается в окно контекста. Включите его обратно, чтобы продолжить дневник того, что случилось и что вы чувствовали.';

  @override
  String get recapJournalOffMemoryWeb =>
      'Дневник выключен: долгосрочная память И сводка «Где мы сейчас» приостановлены — персонаж помнит только то, что всё ещё помещается в окно контекста.';

  @override
  String get recapTurningOff =>
      'Выключение Дневника также останавливает долгосрочную память И сводку «Где мы сейчас» — персонаж помнит только то, что всё ещё помещается в окно контекста.';

  @override
  String get recapDone => 'Готово';

  @override
  String get recapGenerating => 'Генерируется…';

  @override
  String get recapNoRecap =>
      'Сводки пока нет. Она появится после достаточного количества сообщений...';

  @override
  String get recapPlaceholder => 'Сводка персонажа о том, где вы сейчас…';

  @override
  String get recapDoubleClick => 'Двойной клик — чтобы изменить';

  @override
  String get recapPauseUpdates => 'Приостановить обновления дневника';

  @override
  String get recapUpdateEvery => 'Обновлять каждые';

  @override
  String get recapRegen => 'Перегенерация';

  @override
  String get recapReviewFirst => 'Сначала проверять обновления';

  @override
  String get recapReviewNote =>
      'Предложенные изменения дневника ждут ниже вашего одобрения вместо автоматического сохранения.';

  @override
  String get recapMafiaImport => 'Импортировать ночи Мафии';

  @override
  String get recapMafiaNoteWeb =>
      'Добавляйте ночи Мафии LLMerta в Дневник, когда открываете подходящий чат; персонаж упомянет ночь в следующем ответе.';

  @override
  String get recapMafiaNoteDesktop =>
      'Когда вы открываете чат, добавляйте карточки-дневник из законченных игр LLMerta (совпадающие персона пользователя + персонажа) и дайте персонажу вспомнить ночь в следующем ответе.';

  @override
  String get recapLlmNote =>
      'Использует вашу активную LLM — расходует токены на платных API.';

  @override
  String get promiseBadgeOpen => '⏳ Открыто';

  @override
  String get promiseBadgeKept => '✅ Выполнено';

  @override
  String get promiseBadgeBroken => '💔 Нарушено';

  @override
  String get promiseYourWord => 'Ваше слово';

  @override
  String promiseOwnerWord(Object owner) {
    return 'Слово: $owner';
  }

  @override
  String get promiseOwnerFallback => 'Их';

  @override
  String get promiseEmpty =>
      'Пока нет обещаний. Когда кто-то даёт слово в этом чате, оно появится здесь — и вы можете отметить его выполненным или нарушенным сами, если приложение упустило момент.';

  @override
  String get promiseMarkKept => 'Отметить выполненным';

  @override
  String get promiseMarkBroken => 'Отметить нарушенным';

  @override
  String belongingsEmpty(Object name) {
    return 'Пока нет заметок о вещах. Когда $name что-то кладёт, передаёт или меняет наряд, короткая заметка о месте появится здесь — так что «где мои ключи?» получит ответ без прокрутки всего дневника.';
  }

  @override
  String get belongingsOwnerFallback => 'они';

  @override
  String get growthSummary => 'Рост 🌱';

  @override
  String growthDotName(Object name) {
    return 'Рост · $name';
  }

  @override
  String get growthSettings => 'Настройки роста';

  @override
  String get growthCharacterGrowth => 'Рост персонажа';

  @override
  String get growthRingsNote =>
      'Персонажи обрастают маленькими, подтверждёнными «кольцами» по мере общения — исходная карточка всегда сохраняется.';

  @override
  String get growthCheckForEvery => 'Проверять рост каждые';

  @override
  String get growthCheckEveryMsgs => 'Проверять каждые (сообщения)';

  @override
  String get growthReviewFirst => 'Проверять рост перед применением';

  @override
  String get journalReviewFirst => 'Проверять дневник перед применением';

  @override
  String get growthOffDefault =>
      'Выкл (по умолчанию): персонажи растут сами. Вкл: предложенные кольца ждут вашего одобрения.';

  @override
  String get growthCheckNow => 'Проверить сейчас';

  @override
  String get checkingEllipsis => 'Проверка…';

  @override
  String get growthPlantRing => 'Добавить кольцо';

  @override
  String growthPlantRingFor(Object name) {
    return 'Добавить кольцо для $name';
  }

  @override
  String get growthSeedFromCard => 'Восстановить из карточки';

  @override
  String growthResetConfirm(Object name) {
    return 'Сбросить рост $name?';
  }

  @override
  String get growthResetBody =>
      'Все кольца в этом чате удаляются — включая прошлый рост и архив до колец. Исходная карточка персонажа не затрагивается. Это нельзя отменить.';

  @override
  String get growthLegacyNote =>
      'Рост, записанный старой системой, продолжает действовать — он превратится в кольца при следующей проверке.';

  @override
  String growthHasntGrown(Object name) {
    return '$name ещё не вырос(ла) — кольца появятся, когда сюжет их изменит.';
  }

  @override
  String growthGrownBanner(Object count, Object name) {
    return '$name вырос(ла) — ждёт $count предложений(ов). Нажмите, чтобы просмотреть.';
  }

  @override
  String growthPastToggle(Object count) {
    return 'Прошлый рост ($count)';
  }

  @override
  String get growthTierEstablished => 'Закрепившиеся';

  @override
  String get growthTierDeveloping => 'Развивающиеся';

  @override
  String get growthTierEmerging => 'Зачатки';

  @override
  String get growthCatTrait => 'черта';

  @override
  String get growthCatStance => 'позиция';

  @override
  String get growthCatHabit => 'привычка';

  @override
  String get growthCatSkill => 'навык';

  @override
  String get growthCatScar => 'шрам';

  @override
  String get growthCatBogey => 'слабость';

  @override
  String get growthPreRingsChip => 'архив до колец';

  @override
  String get growthPreRingsHeader => 'АРХИВ ДО КОЛЕЦ';

  @override
  String get growthRingActions => 'Действия с кольцом';

  @override
  String get growthEditWording => 'Изменить формулировку';

  @override
  String get growthRetireToPast => 'Убрать в прошлое';

  @override
  String get growthBringBack => 'Вернуть';

  @override
  String get growthDeleteForever => 'Удалить навсегда';

  @override
  String get growthUndo => 'Отменить';

  @override
  String get growthUndoTooltip => 'Отменить последнее изменение';

  @override
  String get growthUndoConfirmTitle => 'Отменить последнее изменение?';

  @override
  String growthUndoConfirmBody(Object content) {
    return 'Это вернёт «$content» к значению до последнего изменения роста. Повторного отката нет.';
  }

  @override
  String get growthKeepIt => 'Оставить';

  @override
  String get growthPinNeverFades => 'Закрепить (не тускнеет)';

  @override
  String get growthPinNeverFadesAlone => 'Закрепить (само не тускнеет)';

  @override
  String get growthUnpin => 'Открепить';

  @override
  String get growthPinnedTooltip => 'Закреплено — не тускнеет';

  @override
  String get growthDeleteConfirmTitle => 'Удалить это кольцо навсегда?';

  @override
  String get growthCannotUndone => 'Это нельзя отменить.';

  @override
  String growthSeenAgain(Object old) {
    return '$old — замечено снова';
  }

  @override
  String get growthMetaKit => 'набор';

  @override
  String growthMetaCooldown(Object count) {
    return 'перезарядка: $count';
  }

  @override
  String growthEditorPlaceholder(Object user) {
    return 'Одно предложение об изменении — «Начал(а) охранять сон $user.»';
  }

  @override
  String get growthEditRing => 'Изменить кольцо';

  @override
  String get growthReviewTitle => '🌱 Рост на проверку';

  @override
  String get journalReviewTitle => '📖 Дневник на проверку';

  @override
  String get reviewNothingWaiting =>
      'Ничего не ждёт — это уже решено в другом месте.';

  @override
  String get reviewUncheckHint =>
      'Снимите галочки с того, что не соответствует правде, и примените.';

  @override
  String growthOwnerLabel(Object owner) {
    return 'Рост: $owner';
  }

  @override
  String journalOwnerLabel(Object owner) {
    return 'Дневник: $owner';
  }

  @override
  String get reviewActionNewRing => 'Новое кольцо';

  @override
  String get reviewActionStronger => 'Сильнее';

  @override
  String get reviewActionReworded => 'Перефразировано';

  @override
  String get reviewActionOutgrown => 'Изжило своё';

  @override
  String get reviewActionNewMemory => 'Новое воспоминание';

  @override
  String get reviewActionRetire => 'Убрать';

  @override
  String get reviewActionPin => 'Закрепить';

  @override
  String get reviewActionRecap => 'Сводка';

  @override
  String get reviewDiscardAll => 'Отклонить всё';

  @override
  String get reviewApplying => 'Применение…';

  @override
  String get reviewApplySelected => 'Применить выбранные';

  @override
  String get reviewLoadFailed => 'Не удалось загрузить проверку';

  @override
  String get reviewApplyFailed => 'Не удалось применить';

  @override
  String get growthKitBannerTitle => 'Набор из карточек';

  @override
  String kitOfferDesktop(num count, Object who) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'записей',
      many: 'записей',
      few: 'записи',
      one: 'запись',
    );
    return 'Карточки персонажей несут набор Даров и слабостей для $who ($count $_temp0). Засеять его в этот чат?';
  }

  @override
  String kitOfferWeb(num count, Object who) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'записей',
      many: 'записей',
      few: 'записи',
      one: 'запись',
    );
    return 'карточки персонажей несут набор Даров и слабостей для $who ($count $_temp0). Засеять его в этот чат?';
  }

  @override
  String get kitNotNow => 'Не сейчас';

  @override
  String get kitSeedButton => 'Засеять набор';

  @override
  String get directorTitle => 'Режиссёр';

  @override
  String get stepOutOfChat => 'Выйти, чтобы режиссировать';

  @override
  String get directorOffTooltip =>
      'Выйти из истории, чтобы режиссировать её за сценой';

  @override
  String get directorOnTooltip =>
      'Вы режиссируете — вернитесь в сцену, чтобы общаться';

  @override
  String get directorGroupOffTooltip =>
      'Выйдите, чтобы режиссировать; сцена всё ещё принадлежит всем участникам';

  @override
  String get directorGroupOnTooltip =>
      'Вы режиссируете; вернитесь в сцену, чтобы общаться';

  @override
  String get directorGuestOff => 'Не режиссирует';

  @override
  String get directorGuestOn => 'Вы режиссируете';

  @override
  String get directorStatus =>
      'Вы режиссируете — сцена управляется за сценой. Вернитесь в сцену, когда захотите участвовать.';

  @override
  String get directorStatusGroup =>
      'Вы режиссируете — сцена управляется за сценой. Вернитесь в сцену, когда захотите участвовать. Сцена всё ещё принадлежит всем участникам; это просто место режиссёра.';

  @override
  String get directorMode => '🎭 режиссирую';

  @override
  String get directorStepBackIn => 'Вернуться в сцену';

  @override
  String get directorYouAreHere => 'Вы здесь';

  @override
  String get directorStepBackInTooltip =>
      'Вы здесь. Вернитесь в сцену, чтобы присоединиться к разговору.';

  @override
  String get directorOutSeat => 'ВНЕ — режиссирую';

  @override
  String get directorInSeat => 'В СЦЕНЕ — вы здесь';

  @override
  String get directorCast => 'Состав';

  @override
  String directorCastMember(Object name) {
    return '$name';
  }

  @override
  String directorCastMemberGroup(Object name, Object role) {
    return '$name · $role';
  }

  @override
  String get directorCastEmpty =>
      'Состава пока нет — все участники режиссируют.';

  @override
  String get directorCastEmptyGroup => 'Состава нет — все режиссируют.';

  @override
  String get directorCastAddMember => 'Добавить участника';

  @override
  String get directorCastEditMember => 'Изменить';

  @override
  String get directorCastRemoveMember => 'Удалить';

  @override
  String get directorCastNoName => 'без имени';

  @override
  String get directorCastRoleLabel => 'роль';

  @override
  String get directorCastAdd => 'Добавить';

  @override
  String get directorCastRemove => 'Удалить';

  @override
  String get directorCastEdit => 'Изменить';

  @override
  String get directorCastNoRole => '(без роли)';

  @override
  String get directorCastRoleHint =>
      'Кем является этот персонаж, например «продавец»';

  @override
  String get directorCastPlaceholder => 'например, продавец';

  @override
  String directorCastMemberAria(Object name) {
    return 'режиссирует как $name';
  }

  @override
  String get directorCastYou => 'Вы';

  @override
  String get directorCastPinned => 'закреплено';

  @override
  String get directorCastNextPillIcon => '⏭ Далее';

  @override
  String get directorCastQueuedPillIcon => '✓ ДАЛЕЕ';

  @override
  String get directorCastAddTitle => 'Добавить участника состава';

  @override
  String get directorCastEditTitle => 'Изменить участника состава';

  @override
  String get directorCastRemoveTitle => 'Удалить из состава?';

  @override
  String directorCastRemoveConfirm(Object name) {
    return 'Удалить $name из состава? Их реплики и биты останутся в истории.';
  }

  @override
  String get directorCastNextTitle => 'Далее';

  @override
  String get directorCastNext => 'Далее';

  @override
  String get directorCastNextHint => 'Что этот персонаж должен сделать дальше.';

  @override
  String directorCastBeatsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'битов',
      many: 'битов',
      few: 'бита',
      one: 'бит',
    );
    return '$_temp0';
  }

  @override
  String get directorCastQueue => 'Очередь';

  @override
  String get directorCastEditBeat => 'Изменить бит';

  @override
  String get directorCastRemoveBeat => 'Удалить бит';

  @override
  String get directorCastBeatPlaceholder => 'Бит для этого персонажа…';

  @override
  String get directorCastPinnedTooltip =>
      'Закреплено — остаётся, пока вы не открепите';

  @override
  String get directorCastPinnedAction => 'Открепить';

  @override
  String get directorCastPinnedAria => 'закреплено';

  @override
  String directorCastNextHintAria(Object beat) {
    return 'Следующий бит: $beat';
  }

  @override
  String get chaosModeLabel => 'Режим хаоса';

  @override
  String get chaosOffTooltip =>
      'Хаос выключен — этот чат остаётся предсказуемым';

  @override
  String get chaosOnTooltip =>
      'Хаос включён — реальность продолжает вас удивлять';

  @override
  String get chaosGroupOffTooltip =>
      'Хаос выключен для этого чата; группа остаётся предсказуемой';

  @override
  String get chaosGroupOnTooltip =>
      'Хаос включён для этого чата; реальность продолжает вас удивлять';

  @override
  String get chaosBadge => 'Хаос';

  @override
  String get chaosBadgeTooltip => 'Режим хаоса — реальность может удивлять';

  @override
  String get afkBadge => 'AFK';

  @override
  String get afkBadgeTooltip => 'Отошли от клавиатуры';

  @override
  String get afkOffTooltip => 'AFK выключен — они отвечают сразу';

  @override
  String get afkOnTooltip => 'AFK включён — они отвечают медленно и рассеянно';

  @override
  String get afkGroupOffTooltip =>
      'AFK выключен для этого чата; они отвечают сразу';

  @override
  String get afkGroupOnTooltip =>
      'AFK включён для этого чата; они отвечают медленно и рассеянно';

  @override
  String get afkMode => 'AFK — отошли';

  @override
  String get afkStepBackInTooltip => 'Вернуться из AFK';

  @override
  String get objectivesLabel => 'Цели';

  @override
  String get objectivesGuestOn =>
      'Вы режиссируете — квесты для вас не выполняются. Вернитесь в сцену, чтобы брать квесты.';

  @override
  String get objectivesGuestOff =>
      'Вкл. Квесты активны — вы можете завершить любой в следующем ответе.';

  @override
  String get objectivesActiveBadge => '⚔️ Квесты';

  @override
  String get objectivesOnBadgeTooltip =>
      'Квесты включены — вы можете завершить любой в следующем ответе';

  @override
  String get objectivesOffBadgeTooltip =>
      'Квесты выключены — ничего не подталкивает вас к ним';

  @override
  String get questMainBadge => '🎯 ГЛАВНЫЙ КВЕСТ';

  @override
  String get questMainTooltip =>
      'Главный квест — ваш следующий ответ может завершить его';

  @override
  String get questSubBadge => '📋 ПОБОЧНЫЕ КВЕСТЫ';

  @override
  String get questSubTooltip =>
      'Побочные квесты — ваш следующий ответ может завершить любой';

  @override
  String get questStartBadge => '🚀 СТАРТОВЫЙ КВЕСТ';

  @override
  String get questStartTooltip => 'Стартовый квест — первый вот-вот сработает';

  @override
  String get questMainLabel => 'Главный квест';

  @override
  String get questSubLabel => 'Побочные квесты';

  @override
  String get questStartLabel => 'Стартовый квест';

  @override
  String get questStatus => '📋 Квесты';

  @override
  String get questStatusTooltip => 'Квесты активны для этого чата';

  @override
  String get questsOnBadge => 'Квесты вкл';

  @override
  String get questsOffBadge => 'Квесты выкл';

  @override
  String get questsBadge => 'Квесты';

  @override
  String get questsOnTooltip =>
      'Квесты включены — вы можете завершить любой в следующем ответе';

  @override
  String get questsOffTooltip =>
      'Квесты выключены — ничего не подталкивает вас к ним';

  @override
  String get goalDescription =>
      'Опишите квест: «найдите утраченную реликвию, вернитесь в город»';

  @override
  String get setAsideBadge => 'Отложено';

  @override
  String get oneShotLabel => 'One-Shot Eval';

  @override
  String get oneShotOffTooltip =>
      'One-Shot Eval выключен — этот чат продолжает оценивать каждый ход';

  @override
  String get oneShotOnTooltip =>
      'One-Shot Eval включён — этот чат оценивает реже';

  @override
  String get oneShotGroupOffTooltip =>
      'One-Shot Eval выключен для этого чата; каждый ход оценивается';

  @override
  String get oneShotGroupOnTooltip =>
      'One-Shot Eval включён для этого чата; меньше оценок';

  @override
  String get oneShotBadge => 'One-Shot';

  @override
  String get oneShotBadgeTooltip => 'One-Shot Eval — этот чат оценивает реже';

  @override
  String get oneShotOffEverywhere =>
      'One-Shot Eval выключен во всех чатах. Включите его в сайдбаре чата один на один. Выбор этой группы сохранён.';

  @override
  String get oneShotAutoTooltip =>
      'Авто — локальные модели работают one-shot, когда ваш бэкенд это поддерживает; размещённые API остаются multi-call (одна оценка за ход).';

  @override
  String get toolPillGroupTitle => 'Инструменты';

  @override
  String get autoExpandToSteer => 'Авто-раскрытие для управления';

  @override
  String get toolPillDetails => 'Детали';

  @override
  String get toolCallingEnabledAria => 'Вызов инструментов включён';

  @override
  String get toolCallingDisabledAria => 'Вызов инструментов выключен';

  @override
  String get toolCallingOnTooltip =>
      'Инструменты включены: модель может вызывать знакомые ей инструменты.';

  @override
  String get toolCallingOffTooltip =>
      'Инструменты выключены: вызовы инструментов в этом чате выполняться не будут.';

  @override
  String get toolCallingGroupOffTooltip =>
      'Инструменты выключены для этого чата; вызовы инструментов выполняться не будут.';

  @override
  String get toolCallingGroupOnTooltip =>
      'Инструменты включены для этого чата; модель может вызывать знакомые ей инструменты.';

  @override
  String get toolCallingOffBadgeTooltip => '🛠️ Инструменты выключены';

  @override
  String get toolCallingOnBadgeTooltip => '🛠️ Инструменты включены';

  @override
  String get toolCallingBadgeAria => '🛠️ вызов инструментов';

  @override
  String get autoExpandOnTooltip =>
      '🛠️ Авто-управление включено: новые инструменты появляются автоматически.';

  @override
  String get autoExpandOffTooltip =>
      '🛠️ Авто-управление выключено: новые инструменты остаются свёрнутыми.';

  @override
  String get toolPillTesting => 'Вызов инструментов: проверка…';

  @override
  String get toolPillPaused =>
      'Вызов инструментов: приостановлен в этом запуске';

  @override
  String get toolPillSupportedJson =>
      'Вызов инструментов: поддерживается — используется JSON';

  @override
  String get toolPillSupported => 'Вызов инструментов: поддерживается';

  @override
  String get toolPillUnsupported => 'Вызов инструментов: не поддерживается';

  @override
  String get toolPillNotTested => 'Вызов инструментов: не проверен';

  @override
  String get toolPillDetailAsking => 'Запрашиваем у модели вызов инструмента';

  @override
  String get toolPillDetailEmpty =>
      'Пустые ответы в этой сессии — нажмите, чтобы повторить';

  @override
  String get toolPillDetailOff =>
      'Вы отключили нативные вызовы инструментов в настройках генерации';

  @override
  String get toolPillDetailNative =>
      'Реализм, Дневник и Рост используют нативные вызовы инструментов';

  @override
  String get toolPillDetailFallback =>
      'Используется запасной текстовый вариант — всё работает';

  @override
  String get toolPillDetailClick => 'Нажмите, чтобы проверить текущую модель';

  @override
  String get toolPillDetailSaved =>
      'Сохранено с предыдущей проверки. Нажмите, чтобы спросить снова.';

  @override
  String get toolPillTitle =>
      'Может ли текущая модель отвечать на оценки движка (Реализм, Дневник, Кольца роста) нативными вызовами инструментов. Без них используется запасной текстовый вариант — чаты продолжают работать. Нажмите для повторной проверки; повторные проверки также запускаются при смене моделей.';

  @override
  String workingNow(Object step) {
    return 'Сейчас работаем: $step';
  }

  @override
  String get ambitionsProgressNote =>
      'Прогресс продвигается, когда выполняются квесты, которые работают на неё.';

  @override
  String realismOffNoteTime(Object time) {
    return 'Реализм выключен · $time';
  }

  @override
  String get realismOffMemberFallback => 'этого персонажа';

  @override
  String get pocketsGateTitleNoName => 'Выключить Карманы и гардероб?';

  @override
  String weatherTooltipMain(
    Object chip,
    Object season,
    Object segment,
    Object today,
    Object tomorrowCondition,
    Object tomorrowEmoji,
  ) {
    return 'Сейчас ($segment): $chip\nСегодня: $today · $season\nЗавтра: $tomorrowEmoji $tomorrowCondition';
  }

  @override
  String weatherClimateLabel(Object climate) {
    return 'Климат: $climate';
  }

  @override
  String get weatherStoryNote =>
      'Сюжетная погода — детерминирована для этого чата, дня и часа.';

  @override
  String get recapPaused => 'Приостановлено';

  @override
  String get recapAuto => 'Авто';

  @override
  String get memoryRagOffNote =>
      'Извлекает релевантные прошлые сообщения, выпавшие из контекста, в том числе из переписок с другими персонажами.';

  @override
  String get growthCatArchive => 'архив';

  @override
  String receiptCountsWrap(Object parts) {
    return ' ($parts)';
  }

  @override
  String bogeyPickerOption(Object content, Object tier) {
    return '$content ($tier)';
  }

  @override
  String get oneShotAuto => 'Авто';

  @override
  String get oneShotOn => 'Вкл';

  @override
  String get oneShotOff => 'Выкл';

  @override
  String oneShotModeLabel(Object name) {
    return 'One-Shot Eval $name';
  }

  @override
  String get oneShotDescription =>
      'Объединяет оценки реализма в один вызов LLM, примерно удваивая скорость обработки. Авто использует его на удалённых ИИ-сервисах, поддерживающих вызовы инструментов, и сохраняет более безопасный путь с несколькими вызовами на локальных моделях, где небольшие модели могут хуже справляться с объединённым промптом.';

  @override
  String get toolPillEmptyRetry =>
      'Пустые ответы в этой сессии — нажмите, чтобы повторить';

  @override
  String get toolPillFallbackWorks =>
      'Эта модель использует запасной текстовый вариант — всё работает';

  @override
  String get toolPillUntestedHint =>
      'Нажмите, чтобы протестировать текущую модель';

  @override
  String get toolPillSavedHint =>
      'Сохранено с предыдущей проверки. Нажмите, чтобы спросить снова.';

  @override
  String get toolPillTooltip =>
      'Показывает, может ли текущая модель отвечать на оценки движка (Реализм, Дневник, Кольца роста) нативными вызовами инструментов. Модели без вызова инструментов автоматически используют запасной текстовый вариант — чаты продолжают работать, просто структурированные результаты чуть менее надёжны. Отключите нативные вызовы инструментов в настройках генерации, чтобы отдавать предпочтение JSON, даже когда инструменты работают. Нажмите, чтобы проверить заново; повторные проверки также запускаются автоматически при смене модели или бэкенда.';

  @override
  String get objectivesSubAutoSteer =>
      'авто · раскройте, чтобы задать направление';

  @override
  String get afkPanelTitle => 'Динамические ответы (AFK)';

  @override
  String get afkReplyEvery => 'Отвечать каждые';

  @override
  String get afkMessagesBeforeStop => 'Сообщений до остановки';

  @override
  String get afkStoryTimePerScene => 'Время сюжета на сцену';

  @override
  String get afkPaceFewHours => 'несколько часов';

  @override
  String get afkPaceHalfDay => 'половина дня';

  @override
  String get afkPaceFullDay => 'целый день';

  @override
  String get afkStepAwayDescription =>
      'Пока вы отошли, персонаж продолжает жить своей жизнью — несколько коротких уединённых сцен, чтобы мир казался живым. Напишите что угодно, чтобы остановить. Также доступно как /afk.';

  @override
  String afkSidebarSubtitle(Object interval, num maxMessages) {
    String _temp0 = intl.Intl.pluralLogic(
      maxMessages,
      locale: localeName,
      other: 'сцен',
      many: 'сцен',
      few: 'сцен',
      one: 'сцены',
    );
    return 'До $maxMessages $_temp0 · по одной каждые $interval';
  }

  @override
  String get afkUnitMinutes => 'мин';

  @override
  String get afkUnitSeconds => 'с';

  @override
  String get noteGroupTooltip =>
      'Примечание автора — внедряется для всех персонажей группы.\nДля примечаний автора по каждому персонажу откройте «Изменить группу» → «Дополнительные промпты».';

  @override
  String get noteCharacterTooltip =>
      'Примечание автора — внедряется в контекст персонажа.';

  @override
  String get noteSwitchOffTooltip =>
      'Выключите примечание, не теряя написанное.';

  @override
  String get noteSwitchOnTooltip =>
      'Примечание сохранено, но не отправляется. Включите его, чтобы отправить снова.';

  @override
  String get chaosPanelTitle => 'Режим хаоса';

  @override
  String chaosPanelTitleMember(Object name) {
    return 'Режим хаоса · $name';
  }

  @override
  String chaosPressureLabel(Object pressure) {
    return 'Давление: $pressure%';
  }

  @override
  String get chaosIncludeSpicy => 'Включить пикантные события';

  @override
  String get chaosEventPending => 'СОБЫТИЕ В ОЧЕРЕДИ';

  @override
  String get chaosSpinNow => 'КРУТИТЬ СЕЙЧАС';

  @override
  String chaosAutoTriggersHint(Object base, Object growth) {
    return 'Автотриггеры становятся всё вероятнее каждый ход.\nБаза: $base% · +$growth% за ход · потолок: 100%';
  }

  @override
  String get placesNoSettingYet => 'Пока нет сеттинга';

  @override
  String get placesPickPlaceHint =>
      'Выберите место, которое будет отвечать за погоду, сезоны и описание комнаты в этом чате.';

  @override
  String get placesRoleSetting => 'СЕТТИНГ';

  @override
  String get placesRoleLore => 'ЛОР';

  @override
  String get placesMoveToLoreTooltip => 'Перенести в лор';

  @override
  String get placesMoveToLoreConfirmTitle => 'Перенести в лор?';

  @override
  String get placesMoveToLoreConfirmBody =>
      'Перенести в лор? Погода для этого чата отключится.';

  @override
  String get placesRemoveSetting => 'Убрать сеттинг';

  @override
  String placesInsideName(Object name) {
    return 'внутри $name';
  }

  @override
  String get placesMoveSceneLabel => 'Перенести сцену';

  @override
  String placesHereSuffix(Object name) {
    return '$name (здесь)';
  }

  @override
  String get placesOldPlaceStays =>
      'Старое место останется лор-местом до конца сцены.';

  @override
  String get placesUseAsSetting => 'Использовать как сеттинг';

  @override
  String get placesReplaceSettingTitle => 'Заменить сеттинг?';

  @override
  String placesReplaceSettingBody(Object name) {
    return 'Заменить сеттинг? Погода и описание комнаты переключатся на $name.';
  }

  @override
  String get placesPanelTitle => 'Места';

  @override
  String get placesAttachPlace => 'Прикрепить место';

  @override
  String get placesOneSettingHint =>
      'Один сеттинг отвечает за погоду и комнату. Лор-места только добавляют записи.';

  @override
  String get placesSettingLabel => 'Сеттинг';

  @override
  String get placesWeatherOffUntilSetting =>
      'Погода отключена, пока вы не выберете сеттинг.';

  @override
  String get placesLoreOnlyNote => 'Этот сеттинг — только лор, без погоды.';

  @override
  String placesWeatherOffNote(Object name) {
    return 'Погода отключена для $name, поэтому у этого места её нет.';
  }

  @override
  String get placesClimateForChat => 'Климат для этого чата';

  @override
  String placesWeatherFrom(Object name) {
    return 'Погода от $name';
  }

  @override
  String placesCustomName(Object name) {
    return '$name (свой)';
  }

  @override
  String placesCustomActive(Object name) {
    return 'Свой: $name';
  }

  @override
  String placesClimateChangedSnack(Object climate, Object day) {
    return 'Климат — $climate начиная с $day дня. Предыдущие дни сюжета сохраняют старую погоду.';
  }

  @override
  String get placesLorePlacesLabel => 'Лор-места';

  @override
  String get placesExtraBooksHint =>
      'Дополнительные книги для чата. Без погоды.';

  @override
  String get placesNoPlacesYet =>
      'Мест пока нет — откройте «Миры», чтобы создать.';

  @override
  String get placesNoneYetLore =>
      'Пока нет. Нажмите +, чтобы добавить лор-место.';

  @override
  String get placesAllAttached => 'Все места уже прикреплены.';

  @override
  String get placesWillBeSetting => 'Будет использоваться как сеттинг';

  @override
  String get placesWillBeLore => 'Будет добавлен как лор';

  @override
  String placesAttachName(Object name) {
    return 'Прикрепить $name';
  }

  @override
  String get placesAttachChooseQuestion =>
      'Добавить как лор или заменить текущий сеттинг?';

  @override
  String get placesAddAsLore => 'Добавить как лор';

  @override
  String get objectivesNewPrimary => 'Новая главная цель';

  @override
  String get objectivesNewSecondary => 'Новая побочная цель';

  @override
  String get objectivesGoalHint => 'Описание цели';

  @override
  String objectivesMemberPrimary(Object name) {
    return 'Главная цель $name';
  }

  @override
  String get objectivesNoPrimary => 'Главная цель не задана.';

  @override
  String get objectivesSetButton => 'Задать';

  @override
  String get objectivesSecondariesLabel => 'Побочные цели';

  @override
  String get objectivesNoneSet => 'Ничего не задано.';

  @override
  String get objectivesStartQuestBadge => 'СТАРТОВЫЙ КВЕСТ';

  @override
  String get objectivesStartQuestHint =>
      'Дайте им что-нибудь, над чем поработать, или оставьте как есть — они предложат свои цели по ходу сюжета.';

  @override
  String get objectivesSetStartingQuestHint => 'Задайте стартовый квест...';

  @override
  String get objectivesAddGoalHint => 'Добавить новую цель...';

  @override
  String get objectivesAsPrimary => 'Как главный';

  @override
  String get objectivesAsSide => 'Как побочный';

  @override
  String get objectivesPrimaryQuestBadge => 'ГЛАВНЫЙ КВЕСТ';

  @override
  String get objectivesNsfwTasks => 'NSFW-задачи';

  @override
  String get objectivesGenerating => 'Генерация...';

  @override
  String get objectivesGenerateTasks => 'Сгенерировать задачи';

  @override
  String get objectivesAddTaskHint => 'Добавить задачу вручную...';

  @override
  String get objectivesCheckEvery => 'Проверять каждые';

  @override
  String get objectivesSideQuestsBadge => 'ПОБОЧНЫЕ КВЕСТЫ';

  @override
  String get objectivesSetAsideNowLabel => 'Отложено на время';

  @override
  String get objectivesSetAsideNowTooltip =>
      'Отложено на время: сюжет пока не может по нему работать. Квест вернётся, когда сможет.';

  @override
  String get objectivesSetAsideTag => 'отложено';

  @override
  String get chatLorebookThisChat => 'Этот чат';

  @override
  String get chatLorebookEmpty =>
      'Лор только для этого разговора — здесь пока пусто.';

  @override
  String lorePillSticky(Object count) {
    return 'закреплено: $count';
  }

  @override
  String get lorebookSectionTitle => 'Лорбук';

  @override
  String get lorebookNoEntries => 'Записей лорбука нет.';

  @override
  String get lorebookNoEnabled => 'Нет включённых записей.';

  @override
  String get lorebookAlwaysActive => 'Всегда активна';

  @override
  String get lorebookNoActiveEntries => 'Нет активных записей лорбука.';

  @override
  String loreInPrompt(Object budget, Object used) {
    return 'лора в промпте: $used / $budget токенов';
  }

  @override
  String loreInPromptOverflow(Object budget, Object dropped, Object used) {
    return 'лора в промпте: $used / $budget токенов — $dropped удалено';
  }

  @override
  String get wouldTriggerNext => 'СРАБОТАЕТ СЛЕДУЮЩИМ ХОДОМ';

  @override
  String moreCountBadge(Object count) {
    return '+$count ещё';
  }

  @override
  String get storyToolsTitle => 'Инструменты сюжета';

  @override
  String get directorActiveHint =>
      'Труппа продолжает играть без вас. Пишите заметки, чтобы направлять сцену. Связь и доверие к вам не меняются.';

  @override
  String get directorIdleHint =>
      'Отойдите, чтобы наблюдать, как труппа играет сцену, и направлять её заметками.';

  @override
  String get directorAutoChatDelay => 'Задержка авточата';

  @override
  String get directorPillDirecting => 'Вы режиссируете';

  @override
  String get directorPillInScene => 'Вы в сцене';

  @override
  String get directorCueLabel => 'Кто говорит следующим';

  @override
  String directorCueHeld(Object name) {
    return 'Кто говорит следующим — $name в очереди';
  }

  @override
  String get directorFacilitatorsNote =>
      'Сценарные ведущие ходят по очереди в режиме Player.';

  @override
  String get directorQuickBeats => 'Быстрые события';

  @override
  String get directorSceneGoal => 'Цель сцены';

  @override
  String get directorClearGoalTooltip => 'Очистить цель сцены';

  @override
  String get directorGoalHint => 'Куда направить сцену?';

  @override
  String get directorPinGoalTooltip => 'Закрепить цель сцены';

  @override
  String get directorWhispers => 'Шёпоты';

  @override
  String get directorWhisperHint =>
      '/whisper [имя] [указание] сообщает одному персонажу то, что остальные не знают.';

  @override
  String directorClearWhisperTooltip(Object name) {
    return 'Очистить шёпот для $name';
  }

  @override
  String get directorAutoChatRun => 'Запуск авточата';

  @override
  String get directorNoLimit => 'Без лимита';

  @override
  String taskRowStaleDescription(Object description) {
    return '$description  · пропущено (устарел)';
  }

  @override
  String get chipChaos => 'хаос';

  @override
  String get chipRecap => 'сводка';

  @override
  String get chipPlaces => 'места';

  @override
  String get chipLore => 'лор';

  @override
  String get promisesPanelTitle => 'Обещания';

  @override
  String get belongingsPanelTitle => 'Вещи';

  @override
  String objectivesOpenCount(Object count) {
    return '$count открыто';
  }

  @override
  String get lorebookHeader => 'Лорбук';

  @override
  String lorePromptUsage(Object budget, Object tokens) {
    return 'лор в промпте: $tokens / $budget токенов';
  }

  @override
  String loreDropped(Object count) {
    return '$count отброшено';
  }

  @override
  String get loreAlways => 'всегда';

  @override
  String loreSticky(Object count) {
    return 'липкий $count';
  }

  @override
  String get loreWouldTrigger => 'Сработает следующим';

  @override
  String loreMoreChips(Object count) {
    return '+ ещё $count';
  }

  @override
  String get loreManageChat => 'Управлять лором этого чата…';

  @override
  String get loreImportBook => 'Импортировать лорбук…';

  @override
  String get weatherTodayPrefix => 'Сегодня:';

  @override
  String get weatherTomorrowPrefix => 'Завтра:';

  @override
  String growthReceiptEarned(Object count) {
    return 'Получено на сообщении №$count';
  }

  @override
  String get growthKitOfferAria => 'Предложение набора из карт';

  @override
  String get promiseMarkedKept =>
      'Отмечено как выполненное — доверие и связь обновлены.';

  @override
  String get promiseMarkedBroken =>
      'Отмечено как нарушенное — доверие и связь обновлены.';

  @override
  String get promiseResolveBusy =>
      'Сейчас не удалось отметить — дождитесь окончания текущего ответа и попробуйте снова.';

  @override
  String get promiseUnreachable =>
      'Не удалось связаться с приложением — попробуйте снова.';

  @override
  String get placesUpdateFailed => 'Не удалось обновить места';

  @override
  String get placesClimateFailed => 'Не удалось установить климат';

  @override
  String get placesCustomThisChat => 'Свой (этот чат)';

  @override
  String get placesMoveUp => 'Переместить выше';

  @override
  String get placesMoveDown => 'Переместить ниже';

  @override
  String get placesDetach => 'Открепить';

  @override
  String get placesChoose => 'Выбрать…';

  @override
  String get placesChooseNearby => 'Выбрать место поблизости…';

  @override
  String get placesNoPlacesLibrary => 'В библиотеке пока нет мест.';

  @override
  String get placesNoneYet => 'Пока нет.';

  @override
  String placesSwitchFromDay(Object day) {
    return 'Переключение применяется начиная с $day дня; предыдущие дни сохраняют старую погоду.';
  }

  @override
  String get placesAsSetting => '(как сеттинг)';

  @override
  String get chatLorebookModalTitle => 'Лорбук этого чата';

  @override
  String get chatLorebookModalHint =>
      'Лор только для этого разговора — он не затрагивает ни персонажа, ни вашу библиотеку «Миры».';

  @override
  String get importLorebookTitle => 'Импорт лорбука';

  @override
  String get importStepPickFile => 'Выберите файл';

  @override
  String get importStepReview => 'Проверка';

  @override
  String get importStepDestination => 'Назначение';

  @override
  String get importNoEntriesFound => 'В этом файле не найдено записей.';

  @override
  String get importReadFailed =>
      'Не удалось прочитать этот файл как лорбук. Поддерживаются: SillyTavern, Chub, NovelAI, AgnAI, RisuAI, Front Porch.';

  @override
  String get importLorebookFailed => 'Не удалось импортировать';

  @override
  String importWhereWorld(Object name) {
    return 'мир «$name»';
  }

  @override
  String importWhereCharacters(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# персонажей',
      many: '# персонажей',
      few: '# персонажа',
      one: '# персонаж',
    );
    return '$_temp0';
  }

  @override
  String importWhereGroup(Object name) {
    return 'группу «$name»';
  }

  @override
  String get importWhereChat => 'этот чат';

  @override
  String importReviewSummary(num count, Object name, num tokens) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# записей',
      many: '# записей',
      few: '# записи',
      one: '# запись',
    );
    String _temp1 = intl.Intl.pluralLogic(
      tokens,
      locale: localeName,
      other: '# токенов',
      many: '# токенов',
      few: '# токена',
      one: '# токен',
    );
    return '$name · $_temp0 · ~$_temp1';
  }

  @override
  String importEntriesButton(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# записей',
      many: '# записей',
      few: '# записи',
      one: '# запись',
    );
    return 'Импортировать $_temp0';
  }

  @override
  String importImportedNote(num count, Object where) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# записей',
      many: '# записей',
      few: '# записи',
      one: '# запись',
    );
    return 'Импортировано $_temp0 в $where.';
  }

  @override
  String get importChooseFile => 'Выберите файл лорбука…';

  @override
  String get importFormatHint =>
      'JSON из SillyTavern, Chub, NovelAI, AgnAI, RisuAI или Front Porch — формат определяется автоматически.';

  @override
  String get importDestNewWorld => 'Новый мир';

  @override
  String get importDestWorldHint =>
      'Общая библиотека — прикрепите к любому персонажу, группе или чату.';

  @override
  String get importWorldName => 'Название мира';

  @override
  String get importWorldDescription => 'Описание (необязательно)';

  @override
  String get importDestCharacters => 'В карточки персонажей';

  @override
  String get importDestCharactersHint =>
      'Станет частью их карточки и будет сопровождать их.';

  @override
  String get importDestGroup => 'Эта группа';

  @override
  String get importDestGroupHint =>
      'Общий для всех участников текущего группового чата.';

  @override
  String get importDestChat => 'Только этот чат';

  @override
  String get importDestChatHint =>
      'Попробуйте лорбук в одном разговоре, не затрагивая библиотеку.';

  @override
  String get directorAutoChatDelayAria => 'Задержка авточата в секундах';

  @override
  String get directorPauseAutoChatTooltip =>
      'Пауза авточата; возобновление продолжит с оставшихся ходов';

  @override
  String get directorResumePausedTooltip =>
      'Возобновить приостановленный запуск';

  @override
  String get directorAutoChatStartTooltip => 'Труппа продолжит говорить сама';

  @override
  String get directorPauseAutoChat => 'Приостановить авточат';

  @override
  String get directorResumeAutoChat => 'Возобновить авточат';

  @override
  String directorResumeAutoChatLeft(Object turnsLeft) {
    return 'Возобновить авточат (осталось $turnsLeft)';
  }

  @override
  String get directorAutoChat => 'Авточат';

  @override
  String get directorStopAutoChatTooltip => 'Завершить этот запуск авточата';

  @override
  String get directorStopAutoChat => 'Остановить авточат';

  @override
  String get directorStepInTooltip =>
      'Вернуться в сцену; персонаж поприветствует вас';

  @override
  String get directorStepOutTooltip =>
      'Выйти из сцены, чтобы режиссировать её; труппа продолжит говорить';

  @override
  String get directorYouSteppedOut => 'Вы вышли, чтобы режиссировать';

  @override
  String directorMemberLeft(Object name) {
    return '$name покинул(а) сцену';
  }

  @override
  String get directorCueShort => 'Очередь';

  @override
  String get directorBeats => 'Биты';

  @override
  String get directorCueHeldTitle =>
      'В очереди на следующий ход — нажмите, чтобы отменить';

  @override
  String directorCueHoldTitle(Object name) {
    return 'Поставить $name в очередь на следующий ход';
  }

  @override
  String get directorGoalPlaceholder => 'Цель сцены: куда направить сцену?';

  @override
  String get directorAutoChatRunAria => 'Длина запуска авточата';

  @override
  String directorTurnsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# ходов',
      many: '# ходов',
      few: '# хода',
      one: '# ход',
    );
    return '$_temp0';
  }

  @override
  String directorTurnsLeft(Object count) {
    return 'осталось $count';
  }

  @override
  String avatarGalleryTitle(Object name) {
    return 'Галерея аватаров — $name';
  }

  @override
  String pocketsGateConfirmWithName(Object name) {
    return 'Выключить Карманы и гардероб для $name? Догоняющей механики нет. Если выключить, текущий инвентарь и гардероб сохранятся, но перестанут отслеживаться — изменения в чате не отразятся, когда вы включите его обратно. Вы уверены, что хотите это сделать?';
  }

  @override
  String get journalToggleLabel => 'Дневник (воспоминания + сводка)';

  @override
  String get journalIntervalLabel => 'Каждые (сообщения)';

  @override
  String get chaosPressureStat => 'Давление';

  @override
  String get chaosEventReadySuffix => ' · событие в очереди';

  @override
  String get chaosAllowNsfw => 'Разрешить NSFW-события';

  @override
  String chaosSettlingDown(num cooldownTurns) {
    String _temp0 = intl.Intl.pluralLogic(
      cooldownTurns,
      locale: localeName,
      other: 'сообщений',
      many: 'сообщений',
      few: 'сообщения',
      one: 'сообщение',
    );
    return 'Затишье: новые события не раньше, чем через $cooldownTurns $_temp0.';
  }

  @override
  String chaosBaseLine(Object base, Object growth) {
    return 'База: $base% · +$growth% за ход · потолок: 100%';
  }

  @override
  String get journalUpdatesReady => 'Обновления дневника готовы';

  @override
  String journalProposalsWaiting(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# предложений ждут проверки',
      many: '# предложений ждут проверки',
      few: '# предложения ждут проверки',
      one: '# предложение ждёт проверки',
    );
    return '$_temp0. Нажмите, чтобы проверить.';
  }

  @override
  String get objCheckingTag => ' · проверка…';

  @override
  String get objCheckingCompletion => 'Проверка выполнения целей и задач…';

  @override
  String get nsfwTasksLabel => 'NSFW-задачи';

  @override
  String get generateTasksButton => 'Сгенерировать задачи';

  @override
  String get taskCountAria => 'Количество задач';

  @override
  String get addTaskManualPlaceholder => 'Добавить задачу вручную…';

  @override
  String get goalPlaceholder => 'Задайте цель для этого персонажа…';

  @override
  String get objectivesClearButton => 'Очистить';

  @override
  String get objectivesAddButton => 'Добавить';

  @override
  String get objectivesTaskRemove => 'Удалить';

  @override
  String get objectivesMakePrimary => 'Сделать главной';

  @override
  String get objectivesEmptyTag => 'нет';

  @override
  String get oneShotModeAria => 'Режим One-Shot Eval';

  @override
  String get sidebarResetTooltip => 'Возвращает исходный порядок сайдбара';

  @override
  String get castFocus => 'Сфокусировать';

  @override
  String get fixationChipHeader => 'Текущая фиксация';

  @override
  String get fixationFixated => 'Зафиксировано';

  @override
  String get tierDevoted => 'Преданный';

  @override
  String get tierEnamored => 'Влюблённый';

  @override
  String get tierInseparable => 'Неразлучные';

  @override
  String get tierIntimate => 'Глубокая близость';

  @override
  String get tierClose => 'Близкий';

  @override
  String get tierAmiable => 'Приятный';

  @override
  String get tierFriendly => 'Дружелюбный';

  @override
  String get tierWarm => 'Тёплый';

  @override
  String get tierReceptive => 'Открыт к общению';

  @override
  String get tierCordial => 'Радушный';

  @override
  String get tierNeutral => 'Нейтральный';

  @override
  String get tierReserved => 'Сдержанный';

  @override
  String get tierCool => 'Прохладный';

  @override
  String get tierUnimpressed => 'Равнодушный';

  @override
  String get tierAnnoyed => 'Раздражённый';

  @override
  String get tierDisliked => 'Недружелюбный';

  @override
  String get tierHostile => 'Враждебный';

  @override
  String get tierAdversarial => 'Противостояние';

  @override
  String get tierDisdain => 'Пренебрежение';

  @override
  String get tierContempt => 'Презрение';

  @override
  String get tierVitriolic => 'Ядовитый';

  @override
  String get tierSoulmateDevoted => 'Родственная душа / Преданный';

  @override
  String get tierLifePartner => 'Партнёр по жизни';

  @override
  String get tierDeeplyAttached => 'Глубоко привязанный';

  @override
  String get tierDisappointed => 'Разочарованный';

  @override
  String get tierFractured => 'Расколотый';

  @override
  String get tierBrokenTrust => 'Разбитое доверие';

  @override
  String get tierDeepResentment => 'Глубокая обида';

  @override
  String get tierBlindTrust => 'Слепое доверие';

  @override
  String get tierImplicitTrust => 'Безусловное доверие';

  @override
  String get tierDeeplyTrusting => 'Глубокое доверие';

  @override
  String get tierConfidentTrust => 'Уверенное доверие';

  @override
  String get tierTrusting => 'Доверяет';

  @override
  String get tierLeaningPositive => 'Ближе к позитиву';

  @override
  String get tierWarming => 'Потепление';

  @override
  String get tierCautious => 'Осторожный';

  @override
  String get tierGuarded => 'Настороженный';

  @override
  String get tierSkeptical => 'Сомневающийся';

  @override
  String get tierWary => 'Подозрительный';

  @override
  String get tierSuspicious => 'Недоверчивый';

  @override
  String get tierDistrustful => 'Недоверие';

  @override
  String get tierParanoid => 'Параноидальный';

  @override
  String get tierUnknown => 'Неизвестно';

  @override
  String get heatTierCool => 'Без накала';

  @override
  String get heatTierWarming => 'Потепление';

  @override
  String get heatTierBuilding => 'Разгорается';

  @override
  String get heatTierClimbing => 'Накал растёт';

  @override
  String get heatTierClose => 'Близко к пику';

  @override
  String get heatTierOnTheEdge => 'На грани';

  @override
  String get arousalTierFeverish => 'Лихорадочное возбуждение';

  @override
  String get arousalTierEcstatic => 'Экстаз';

  @override
  String get arousalTierOverwhelming => 'Непреодолимое желание';

  @override
  String get arousalTierOvercome => 'Сильное желание';

  @override
  String get arousalTierIntense => 'Сильное возбуждение';

  @override
  String get arousalTierAroused => 'Возбуждение';

  @override
  String get arousalTierStimulated => 'Влечение';

  @override
  String get arousalTierInterested => 'Интерес';

  @override
  String get arousalTierAware => 'Лёгкий отклик';

  @override
  String get arousalTierNoticed => 'Внимание';

  @override
  String get arousalTierNeutral => 'Нейтрально';

  @override
  String get arousalTierDisinterested => 'Безразличие';

  @override
  String get arousalTierApathetic => 'Апатия';

  @override
  String get arousalTierDistant => 'Отстранённость';

  @override
  String get arousalTierCold => 'Холодность';

  @override
  String get arousalTierRejected => 'Отказ';

  @override
  String get arousalTierRepelled => 'Неприятие';

  @override
  String get arousalTierRevolted => 'Отвращение';

  @override
  String get arousalTierAbhorrent => 'Сильное отвращение';

  @override
  String get arousalTierLoathing => 'Ненависть';

  @override
  String get arousalTierDeserted => 'Полное отчуждение';

  @override
  String get arousalTierUnknown => 'Неизвестно';
}
