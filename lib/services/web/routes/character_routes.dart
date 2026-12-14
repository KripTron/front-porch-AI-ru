// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// This file is part of Front Porch AI.
//
// Front Porch AI is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as published by
// the Free Software Foundation, either version 3 of the License, or
// (at your option) any later version.
//
// Front Porch AI is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
// GNU Affero General Public License for more details.
//
// You should have received a copy of the GNU Affero General Public License
// along with Front Porch AI. If not, see <https://www.gnu.org/licenses/>.

import 'package:shelf/shelf.dart' as shelf;
import 'package:front_porch_ai/services/localized_message.dart';
import 'package:shelf_router/shelf_router.dart';

import 'package:front_porch_ai/services/web/facade/character_authoring_facade.dart';
import 'package:front_porch_ai/services/web/facade/character_facade.dart';
import 'package:front_porch_ai/services/web/facade/character_library_facade.dart';
import 'package:front_porch_ai/services/web/util/util.dart';

class WebCharacterRoutes {
  static shelf.Response _problem(int status, String code, String message) =>
      JsonResponse.error(status, message, localized: LocalizedMessage(code, message));
  static shelf.Response _unavailable() => _problem(503, 'library.unavailable', 'Unavailable');
  static shelf.Response _invalidJson() => _problem(400, 'request.invalid_json', 'Invalid JSON body');
  static shelf.Response _characterNotFound() => _problem(404, 'library.character_not_found', 'Character not found');
  static shelf.Response _folderNotFound() => _problem(404, 'library.folder_not_found', 'Folder not found');
  static shelf.Response _emptyUpload() => _problem(400, 'import.empty_upload', 'Empty upload');
  WebCharacterRoutes(
    this._facade,
    Router router, {
    required ThumbnailCache thumbnails,
    CharacterAuthoringFacade? authoring,
    CharacterLibraryFacade? library,
  }) : _thumbs = thumbnails,
       _authoring = authoring,
       _library = library {
    router.get('/api/characters', _list);
    router.get('/api/folders', _folders);
    router.post('/api/folders', _createFolder);
    router.post('/api/folders/<id>/rename', _renameFolder);
    router.post('/api/folders/<id>/delete', _deleteFolder);
    router.post('/api/folders/<id>/delete-deep', _deleteFolderDeep);
    router.post('/api/characters/import', _import);
    router.post('/api/characters/create', _create);
    router.post('/api/characters/opening-preview', _openingPreview);
    router.post('/api/characters/move', _bulkMove);
    router.post('/api/characters/bulk-delete', _bulkDelete);
    router.get('/api/chat/expression-avatar', _expressionAvatar);
    router.get('/api/characters/<id>/avatar', _avatar);
    router.get('/api/characters/<id>/detail', _detail);
    router.get('/api/characters/<id>/stats', _stats);
    router.get('/api/characters/<id>/export.png', _exportPng);
    router.get('/api/characters/<id>/export.json', _exportJson);
    router.get('/api/characters/<id>/avatars', _avatars);
    router.post('/api/characters/<id>/avatars', _addAvatar);
    router.post('/api/characters/<id>/looks', _addLook);
    router.post('/api/characters/<id>/favorite', _setFavorite);
    router.post('/api/characters/<id>/portrait/delete', _deletePortrait);
    router.get('/api/characters/<id>/avatars/<avatarId>/image', _avatarImage);
    router.post('/api/characters/<id>/avatars/<avatarId>/prime', _setPrime);
    router.post('/api/characters/<id>/avatars/<avatarId>/delete', _removeAvatar);
    router.post('/api/characters/<id>/duplicate', _duplicate);
    router.post('/api/characters/<id>/move', _move);
    router.post('/api/characters/<id>/delete', _delete);
    router.post('/api/characters/<id>', _update);
  }

  final CharacterFacade _facade;
  final ThumbnailCache _thumbs;
  final CharacterAuthoringFacade? _authoring;
  final CharacterLibraryFacade? _library;

  Future<shelf.Response> _openingPreview(shelf.Request request) async {
    try {
      final body = await RequestBody.readJsonMap(request);
      final text = body['text'];
      final name = body['name'];
      if (text is! String || name is! String) {
        return _problem(400, 'library.opening_fields_required', 'Opening text and name are required');
      }
      return JsonResponse.ok({'text': _facade.openingPreview(text, name)});
    } on FormatException {
      return _invalidJson();
    }
  }

  Future<shelf.Response> _import(shelf.Request request) async {
    final filename = request.url.queryParameters['filename'] ?? 'card.png';
    final collision = request.url.queryParameters['collision'] ?? 'keepBoth';
    final replaceId = request.url.queryParameters['replaceId'];
    final persona = request.url.queryParameters['persona'];
    final List<int> bytes;
    try {
      bytes = await RequestBody.readBytes(request, maxBytes: RequestBody.uploadMaxBytes);
    } on BodyTooLarge {
      return JsonResponse.error(
        413,
        'File too large',
        localized: LocalizedMessage('library.upload_too_large', 'File too large', args: {'limitBytes': RequestBody.uploadMaxBytes}),
      );
    } catch (_) {
      return _problem(413, 'library.upload_read_failed', 'File too large');
    }
    if (bytes.isEmpty) return _emptyUpload();
    final result = await _facade.importBytes(bytes, filename, collision: collision, replaceId: replaceId, persona: persona);
    if (result == null) {
      return _problem(422, 'library.card_unreadable', 'Could not read that character card');
    }
    if (result['status'] == 'name_collision' || result['status'] == 'persona_pick') {
      return JsonResponse.error(
        409,
        '${result['status']}',
        extra: result,
        localized: LocalizedMessage('import.${result['status']}', '${result['status']}'),
      );
    }
    return JsonResponse.ok(result);
  }

  Future<shelf.Response> _create(shelf.Request request) async {
    Map<String, dynamic> body;
    try {
      body = await RequestBody.readJsonMap(request);
    } catch (_) {
      return _invalidJson();
    }
    if ((body['name']?.toString().trim() ?? '').isEmpty) {
      return _problem(400, 'library.name_required', 'name is required');
    }
    final Map<String, dynamic>? result;
    try {
      result = await _facade.create(body);
    } on FormatException catch (error) {
      return JsonResponse.error(400, error.message, localized: error is LocalizedFormatException ? error.localizedMessage : null);
    }
    if (result == null) {
      return _problem(422, 'library.character_create_failed', 'Could not create character');
    }
    return JsonResponse.ok(result);
  }

  Future<shelf.Response> _list(shelf.Request request) async {
    final q = request.url.queryParameters;
    final result = await _facade.list(
      search: q['search'],
      folder: q['folder'],
      sort: q['sort'] ?? 'name',
      scope: q['scope'] ?? 'currentFolder',
    );
    return JsonResponse.ok(result);
  }

  Future<shelf.Response> _folders(shelf.Request request) async => JsonResponse.ok({'folders': await _facade.folders()});

  Future<shelf.Response> _createFolder(shelf.Request request) async {
    final lib = _library;
    if (lib == null) return _unavailable();
    Map<String, dynamic> body;
    try {
      body = await RequestBody.readJsonMap(request);
    } catch (_) {
      return _invalidJson();
    }
    final name = body['name']?.toString().trim() ?? '';
    if (name.isEmpty) return _problem(400, 'library.name_required', 'name is required');
    final result = await lib.createFolder(name, parentId: body['parentId']?.toString());
    if (result == null) {
      return _problem(422, 'library.folder_create_failed', 'Could not create folder');
    }
    return JsonResponse.ok(result);
  }

  Future<shelf.Response> _renameFolder(shelf.Request request, String id) async {
    final lib = _library;
    if (lib == null) return _unavailable();
    Map<String, dynamic> body;
    try {
      body = await RequestBody.readJsonMap(request);
    } catch (_) {
      return _invalidJson();
    }
    final name = body['name']?.toString().trim() ?? '';
    if (name.isEmpty) return _problem(400, 'library.name_required', 'name is required');
    final ok = await lib.renameFolder(id, name);
    if (!ok) return _folderNotFound();
    return JsonResponse.ok({'status': 'ok'});
  }

  Future<shelf.Response> _deleteFolder(shelf.Request request, String id) async {
    final lib = _library;
    if (lib == null) return _unavailable();
    final ok = await lib.deleteFolder(id);
    if (!ok) return _folderNotFound();
    return JsonResponse.ok({'status': 'deleted'});
  }

  Future<shelf.Response> _deleteFolderDeep(shelf.Request request, String id) async {
    final lib = _library;
    if (lib == null) return _unavailable();
    final deleted = await lib.deleteFolderWithCharacters(id);
    if (deleted < 0) return _folderNotFound();
    return JsonResponse.ok({'status': 'deleted', 'deletedCharacters': deleted});
  }

  Future<shelf.Response> _bulkDelete(shelf.Request request) async {
    final lib = _library;
    if (lib == null) return _unavailable();
    Map<String, dynamic> body;
    try {
      body = await RequestBody.readJsonMap(request);
    } catch (_) {
      return _invalidJson();
    }
    final ids = body['ids'] is List ? (body['ids'] as List).map((e) => e.toString()).toList() : const <String>[];
    if (ids.isEmpty) return _problem(400, 'library.ids_required', 'ids is required');
    final deleted = await lib.bulkDelete(ids);
    return JsonResponse.ok({'status': 'deleted', 'deleted': deleted});
  }

  Future<shelf.Response> _duplicate(shelf.Request request, String id) async {
    final lib = _library;
    if (lib == null) return _unavailable();
    String? newName;
    try {
      final body = await RequestBody.readJsonMap(request);
      final raw = body['newName']?.toString().trim();
      if (raw != null && raw.isNotEmpty) newName = raw;
    } catch (_) {
      /* no-op */
    }
    final result = await lib.duplicate(id, newName: newName);
    if (result == null) return _characterNotFound();
    return JsonResponse.ok(result);
  }

  Future<shelf.Response> _move(shelf.Request request, String id) async {
    final lib = _library;
    if (lib == null) return _unavailable();
    Map<String, dynamic> body;
    try {
      body = await RequestBody.readJsonMap(request);
    } catch (_) {
      return _invalidJson();
    }
    final ok = await lib.moveToFolder(id, body['folderId']?.toString());
    if (!ok) return _problem(404, 'library.character_or_folder_not_found', 'Character or folder not found');
    return JsonResponse.ok({'status': 'ok'});
  }

  Future<shelf.Response> _bulkMove(shelf.Request request) async {
    final lib = _library;
    if (lib == null) return _unavailable();
    Map<String, dynamic> body;
    try {
      body = await RequestBody.readJsonMap(request);
    } catch (_) {
      return _invalidJson();
    }
    final ids = body['ids'] is List ? (body['ids'] as List).map((e) => e.toString()).toList() : const <String>[];
    if (ids.isEmpty) return _problem(400, 'library.ids_required', 'ids is required');
    final moved = await lib.bulkMove(ids, body['folderId']?.toString());
    return JsonResponse.ok({'moved': moved});
  }

  Future<shelf.Response> _exportPng(shelf.Request request, String id) async {
    final lib = _library;
    if (lib == null) return shelf.Response.notFound('Unavailable');
    final out = await lib.exportPng(id);
    if (out == null) return shelf.Response.notFound('Character not found');
    return shelf.Response.ok(
      out.bytes,
      headers: {'Content-Type': 'image/png', 'Content-Disposition': 'attachment; filename="${out.filename}"'},
    );
  }

  Future<shelf.Response> _exportJson(shelf.Request request, String id) async {
    final lib = _library;
    if (lib == null) return shelf.Response.notFound('Unavailable');
    final out = await lib.exportJson(id);
    if (out == null) return shelf.Response.notFound('Character not found');
    return shelf.Response.ok(
      out.json,
      headers: {'Content-Type': 'application/json; charset=utf-8', 'Content-Disposition': 'attachment; filename="${out.filename}"'},
    );
  }

  shelf.Response _expressionAvatar(shelf.Request request) {
    final file = _facade.activeExpressionAvatarFile(participantId: request.url.queryParameters['participant']);
    if (file == null) return shelf.Response.notFound('No expression avatar');
    return shelf.Response.ok(file.readAsBytesSync(), headers: {'Content-Type': 'image/png', 'Cache-Control': 'private, max-age=60'});
  }

  Future<shelf.Response> _avatar(shelf.Request request, String id) async => _thumbs.serve(request, await _facade.avatarFile(id));

  Future<shelf.Response> _detail(shelf.Request request, String id) async {
    final detail = await _facade.detail(id);
    if (detail == null) return _characterNotFound();
    return JsonResponse.ok(detail);
  }

  Future<shelf.Response> _stats(shelf.Request request, String id) async {
    final stats = await _facade.stats(id);
    if (stats == null) return _characterNotFound();
    return JsonResponse.ok(stats);
  }

  Future<shelf.Response> _update(shelf.Request request, String id) async {
    Map<String, dynamic> body;
    try {
      body = await RequestBody.readJsonMap(request);
    } catch (_) {
      return _invalidJson();
    }
    final bool ok;
    try {
      ok = await _facade.update(id, body);
    } on FormatException catch (error) {
      return JsonResponse.error(400, error.message, localized: error is LocalizedFormatException ? error.localizedMessage : null);
    }
    if (!ok) return _characterNotFound();
    return JsonResponse.ok(await _facade.detail(id) ?? {'status': 'ok'});
  }

  Future<shelf.Response> _delete(shelf.Request request, String id) async {
    final auth = _authoring;
    if (auth == null) return _unavailable();
    final ok = await auth.delete(id);
    if (!ok) return _characterNotFound();
    return JsonResponse.ok({'status': 'deleted'});
  }

  Future<shelf.Response> _avatars(shelf.Request request, String id) async {
    final auth = _authoring;
    if (auth == null) return _unavailable();
    return JsonResponse.ok({'avatars': await auth.avatars(id)});
  }

  Future<shelf.Response> _deletePortrait(shelf.Request request, String id) async {
    final auth = _authoring;
    if (auth == null) return _unavailable();
    final ok = await auth.deletePortrait(id);
    if (!ok) {
      return _problem(409, 'library.no_gallery_avatar', 'No gallery avatar to promote');
    }
    return JsonResponse.ok({'avatars': await auth.avatars(id)});
  }

  Future<shelf.Response> _addAvatar(shelf.Request request, String id) async {
    final auth = _authoring;
    if (auth == null) return _unavailable();
    final List<int> bytes;
    try {
      bytes = await RequestBody.readBytes(request, maxBytes: RequestBody.uploadMaxBytes);
    } on BodyTooLarge {
      return JsonResponse.error(
        413,
        'File too large',
        localized: LocalizedMessage('library.upload_too_large', 'File too large', args: {'limitBytes': RequestBody.uploadMaxBytes}),
      );
    } catch (_) {
      return _problem(413, 'library.upload_read_failed', 'File too large');
    }
    if (bytes.isEmpty) return _emptyUpload();
    final ok = await auth.addAvatar(id, bytes, request.url.queryParameters['label']);
    if (!ok) return _characterNotFound();
    return JsonResponse.ok({'avatars': await auth.avatars(id)});
  }

  Future<shelf.Response> _addLook(shelf.Request request, String id) async {
    final auth = _authoring;
    if (auth == null) return _unavailable();
    final List<int> bytes;
    try {
      bytes = await RequestBody.readBytes(request, maxBytes: RequestBody.uploadMaxBytes);
    } on BodyTooLarge {
      return JsonResponse.error(
        413,
        'File too large',
        localized: LocalizedMessage('library.upload_too_large', 'File too large', args: {'limitBytes': RequestBody.uploadMaxBytes}),
      );
    } catch (_) {
      return _problem(413, 'library.upload_read_failed', 'File too large');
    }
    if (bytes.isEmpty) return _emptyUpload();
    final ok = await auth.addLook(id, bytes);
    if (!ok) return _characterNotFound();
    return JsonResponse.ok({'avatars': await auth.avatars(id)});
  }

  Future<shelf.Response> _setFavorite(shelf.Request request, String id) async {
    final auth = _authoring;
    if (auth == null) return _unavailable();
    final ok = await auth.setFavorite(id, request.url.queryParameters['avatarId']);
    if (!ok) return _characterNotFound();
    return JsonResponse.ok({'avatars': await auth.avatars(id)});
  }

  Future<shelf.Response> _avatarImage(shelf.Request request, String id, String avatarId) async {
    final auth = _authoring;
    if (auth == null) return shelf.Response.notFound('Unavailable');
    return _thumbs.serve(request, await auth.avatarFile(id, avatarId));
  }

  Future<shelf.Response> _setPrime(shelf.Request request, String id, String avatarId) async {
    final auth = _authoring;
    if (auth == null) return _unavailable();
    final ok = await auth.setPrime(id, avatarId);
    if (!ok) return _problem(404, 'library.avatar_not_found', 'Avatar not found');
    return JsonResponse.ok({'avatars': await auth.avatars(id)});
  }

  Future<shelf.Response> _removeAvatar(shelf.Request request, String id, String avatarId) async {
    final auth = _authoring;
    if (auth == null) return _unavailable();
    final ok = await auth.removeAvatar(id, avatarId);
    if (!ok) return _characterNotFound();
    return JsonResponse.ok({'avatars': await auth.avatars(id)});
  }
}
