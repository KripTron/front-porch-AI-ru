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
  String get navBackups => 'Резервные копии и восстановление';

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
}
