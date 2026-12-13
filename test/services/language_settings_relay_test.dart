// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:front_porch_ai/services/services.dart';
import 'package:front_porch_ai/services/web/host/web_host_services.dart';
import 'package:front_porch_ai/services/web/host/web_live_relays.dart';
import 'package:front_porch_ai/services/web/streaming/stream_hub.dart';

class _RecordingHub extends StreamHub {
  _RecordingHub() : super(const Stream.empty(), () => false);
  final events = <Map<String, dynamic>>[];
  @override
  void broadcast(Map<String, dynamic> event) => events.add(event);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('confirmed settings emit the complete language snapshot', () async {
    final root = await Directory.systemTemp.createTemp('language_relay_');
    final storage = StorageService.sandbox(root.path);
    final hub = _RecordingHub();
    final relay = WebLiveRelays(storage, WebHostServices())
      ..attachSettings(hub);
    addTearDown(() async {
      relay.detach();
      await hub.dispose();
      storage.dispose();
      await root.delete(recursive: true);
    });
    await storage.languageSettings.setInterfaceLanguage('ru');
    await storage.languageSettings.setSpeechRecognitionLanguage('auto');
    await Future<void>.delayed(const Duration(milliseconds: 250));
    expect(hub.events, hasLength(1));
    expect(hub.events.single['event'], 'settings_changed');
    expect(hub.events.single['languageSettings'], {
      'interfaceLanguage': 'ru',
      'generatedContentLanguage': 'en',
      'speechRecognitionLanguage': 'auto',
    });
  });
}
