// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later

import 'package:flutter_test/flutter_test.dart';
import 'dart:io';
import 'package:drift/drift.dart'
    show QueryExecutor, QueryExecutorUser, OpeningDetails;
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:front_porch_ai/services/backup/full_backup_writer.dart';
import 'package:front_porch_ai/services/backup/pending_restore.dart';
import 'package:front_porch_ai/services/backup/settings_snapshot.dart';
import 'package:front_porch_ai/services/storage/settings/language_settings.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Open implements QueryExecutorUser {
  @override
  int get schemaVersion => 1;
  @override
  Future<void> beforeOpen(
    QueryExecutor executor,
    OpeningDetails details,
  ) async {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('stable and beta language snapshots remain isolated', () async {
    SharedPreferences.setMockInitialValues({
      'interface_language': 'ru',
      'beta_interface_language': 'en',
      'beta_speech_recognition_language': 'auto',
    });
    final prefs = await SharedPreferences.getInstance();
    final stable = SettingsSnapshot.capture(
      prefs,
      isNightly: false,
      includeSecrets: false,
    );
    final beta = SettingsSnapshot.capture(
      prefs,
      isNightly: true,
      includeSecrets: false,
    );
    expect(stable.values['interface_language'], 'ru');
    expect(beta.values['interface_language'], 'en');
    expect(beta.values['speech_recognition_language'], 'auto');
    await stable.restoreInto(prefs, isNightly: false);
    expect(prefs.getString('beta_interface_language'), 'en');
    expect(prefs.getString('beta_speech_recognition_language'), 'auto');
  });

  test('full archive restores all three language choices at startup', () async {
    final temp = await Directory.systemTemp.createTemp('language_full_backup_');
    addTearDown(() => temp.delete(recursive: true));
    final root = p.join(temp.path, 'profile');
    final dbPath = p.join(root, 'KoboldManager', 'front_porch.db');
    await Directory(p.dirname(dbPath)).create(recursive: true);
    final db = NativeDatabase(File(dbPath), enableMigrations: false);
    await db.ensureOpen(_Open());
    await db.runCustom('CREATE TABLE lib (v TEXT)');
    await db.runCustom(
      'CREATE TABLE web_auth_credentials (id TEXT PRIMARY KEY, username TEXT, password_hash TEXT, totp_secret TEXT)',
    );
    await db.runCustom(
      'CREATE TABLE web_auth_sessions (id TEXT PRIMARY KEY, token_hash TEXT)',
    );
    await db.close();
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final settings = LanguageSettings()..initializeBase(prefs, () {});
    final nightly = settings.k('interface_language').startsWith('beta_');
    await settings.setInterfaceLanguage('ru');
    await settings.setGeneratedContentLanguage('en');
    await settings.setSpeechRecognitionLanguage('auto');
    final archive = File(p.join(temp.path, 'backup.zip'));
    final writer = FullBackupWriter(
      root: root,
      prefs: prefs,
      nightly: nightly,
      appVersion: '1.7.2',
      schemaVersion: 63,
      snapshotDatabase: (target) async {
        await File(dbPath).copy(target);
        return true;
      },
    );
    await writer.write(archive, includeSecrets: false);
    await settings.setInterfaceLanguage('en');
    await settings.setGeneratedContentLanguage('ru');
    await settings.setSpeechRecognitionLanguage('ru');
    await PendingRestore.stageFull(root, archive, currentSchema: 63);
    await PendingRestore.applyAtStartup(
      root: root,
      dbFile: dbPath,
      prefs: prefs,
      nightly: nightly,
      currentSchema: 63,
    );
    expect(PendingRestore.lastOutcome?.error, isNull);
    settings.load();
    expect(settings.toJson(), {
      'interfaceLanguage': 'ru',
      'generatedContentLanguage': 'en',
      'speechRecognitionLanguage': 'auto',
    });
    // The writer and settings snapshot are unchanged since v1.7.2. Recreate
    // that version's input, which did not contain language preferences.
    for (final key in [
      'interface_language',
      'generated_content_language',
      'speech_recognition_language',
    ]) {
      await prefs.remove(settings.k(key));
    }
    final oldArchive = File(p.join(temp.path, 'v1.7.2.zip'));
    await writer.write(oldArchive, includeSecrets: false);
    await settings.setInterfaceLanguage('ru');
    await settings.setGeneratedContentLanguage('ru');
    await settings.setSpeechRecognitionLanguage('auto');
    await PendingRestore.stageFull(root, oldArchive, currentSchema: 63);
    await PendingRestore.applyAtStartup(
      root: root,
      dbFile: dbPath,
      prefs: prefs,
      nightly: nightly,
      currentSchema: 63,
    );
    expect(PendingRestore.lastOutcome?.error, isNull);
    settings.load();
    expect(settings.toJson(), {
      'interfaceLanguage': 'en',
      'generatedContentLanguage': 'en',
      'speechRecognitionLanguage': 'en',
    });
    await settings.setInterfaceLanguage('ru');
    await settings.setGeneratedContentLanguage('en');
    await settings.setSpeechRecognitionLanguage('auto');
    final snapshotDb = await File(
      dbPath,
    ).copy(p.join(temp.path, 'snapshot.db'));
    final settingsFile = File(p.join(temp.path, 'settings.json'));
    await settingsFile.writeAsString(
      SettingsSnapshot.capture(
        prefs,
        isNightly: nightly,
        includeSecrets: false,
      ).encode(),
    );
    await PendingRestore.stageSnapshot(root, snapshotDb, null, DateTime.now());
    await PendingRestore.applyAtStartup(
      root: root,
      dbFile: dbPath,
      prefs: prefs,
      nightly: nightly,
      currentSchema: 63,
    );
    expect(PendingRestore.lastOutcome?.error, isNull);
    settings.load();
    expect(settings.toJson(), {
      'interfaceLanguage': 'ru',
      'generatedContentLanguage': 'en',
      'speechRecognitionLanguage': 'auto',
    });
    await settings.setInterfaceLanguage('en');
    await settings.setGeneratedContentLanguage('ru');
    await settings.setSpeechRecognitionLanguage('ru');
    await PendingRestore.stageSnapshot(
      root,
      snapshotDb,
      settingsFile,
      DateTime.now(),
    );
    await PendingRestore.applyAtStartup(
      root: root,
      dbFile: dbPath,
      prefs: prefs,
      nightly: nightly,
      currentSchema: 63,
    );
    expect(PendingRestore.lastOutcome?.error, isNull);
    settings.load();
    expect(settings.toJson(), {
      'interfaceLanguage': 'ru',
      'generatedContentLanguage': 'en',
      'speechRecognitionLanguage': 'auto',
    });
  });

  test(
    'settings snapshot restores language choices and old snapshots reset them',
    () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final settings = LanguageSettings()..initializeBase(prefs, () {});
      await settings.setInterfaceLanguage('ru');
      await settings.setGeneratedContentLanguage('en');
      await settings.setSpeechRecognitionLanguage('auto');
      final nightly = settings.k('interface_language').startsWith('beta_');
      final snapshot = SettingsSnapshot.decode(
        SettingsSnapshot.capture(
          prefs,
          isNightly: nightly,
          includeSecrets: false,
        ).encode(),
      );
      await settings.setInterfaceLanguage('en');
      await settings.setGeneratedContentLanguage('ru');
      await settings.setSpeechRecognitionLanguage('ru');
      await snapshot.restoreInto(prefs, isNightly: nightly);
      settings.load();
      expect(settings.toJson(), {
        'interfaceLanguage': 'ru',
        'generatedContentLanguage': 'en',
        'speechRecognitionLanguage': 'auto',
      });
      final old = SettingsSnapshot.decode(
        '{"format":1,"secrets":false,"values":{}}',
      );
      await old.restoreInto(prefs, isNightly: nightly);
      settings.load();
      expect(settings.toJson(), {
        'interfaceLanguage': 'en',
        'generatedContentLanguage': 'en',
        'speechRecognitionLanguage': 'en',
      });
    },
  );
}
