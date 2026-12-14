// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later

export type MessageArgs = Record<string, string | number | boolean>;
export type MessageDescriptor = { code: string; args: MessageArgs };
export type MessageMetadata = Record<string, MessageDescriptor>;

const record = (value: unknown): value is Record<string, unknown> =>
  typeof value === 'object' && value !== null && !Array.isArray(value);

/** Ignore malformed descriptors independently, retaining the original text. */
export function parseMessageMetadata(value: unknown): MessageMetadata {
  if (!record(value)) return {};
  const result: MessageMetadata = Object.create(null) as MessageMetadata;
  for (const [field, descriptor] of Object.entries(value)) {
    if (!record(descriptor) || typeof descriptor.code !== 'string' ||
        !/^[a-z][a-z0-9_]*\.[a-z][a-z0-9_]*$/.test(descriptor.code) ||
        !record(descriptor.args)) continue;
    const args: MessageArgs = Object.create(null) as MessageArgs;
    let valid = true;
    for (const [name, arg] of Object.entries(descriptor.args)) {
      if (typeof arg === 'string' || typeof arg === 'boolean' ||
          (typeof arg === 'number' && Number.isFinite(arg))) {
        args[name] = arg;
      } else {
        valid = false;
        break;
      }
    }
    if (valid && validKnownArguments(descriptor.code, args)) {
      result[field] = { code: descriptor.code, args };
    }
  }
  return result;
}

export function metadataOf(value: unknown): MessageMetadata {
  return record(value) ? parseMessageMetadata(value.i18n) : {};
}

export function normalizeMetadata<T>(value: T): T {
  if (!record(value) || !Object.prototype.hasOwnProperty.call(value, 'i18n')) return value;
  return { ...value, i18n: parseMessageMetadata(value.i18n) } as T;
}

const knownCodes = new Set([
  'audiobook.aborted', 'audiobook.complete', 'audiobook.generation_failed',
  'audiobook.no_prose', 'audiobook.preparing', 'audiobook.stitching', 'audiobook.synthesizing',
  'audiobook.tts_disabled', 'audiobook.start_refused', 'audiobook.not_ready',
  'story.ebook_unavailable', 'story.narration_tts_disabled', 'story.narration_unavailable',
  'auth.authentication_required', 'auth.invalid_credentials', 'auth.not_configured',
  'auth.rate_limited', 'auth.totp_required', 'chat.character_mismatch',
  'auth.setup_cross_origin', 'auth.already_configured', 'auth.setup_rate_limited',
  'auth.setup_token_required', 'auth.setup_token_invalid', 'auth.setup_invalid_input',
  'auth.code_invalid_or_expired', 'auth.current_password_invalid', 'auth.totp_already_enabled',
  'auth.credentials_invalid_input', 'auth.reauthentication_required', 'request.invalid_body',
  'backend.connection_failed', 'backend.connection_succeeded', 'backend.key_required',
  'backend.url_refused', 'backend.url_required',
  'backend.restart_refused', 'backend.model_load_refused',
  'backup.create_failed', 'backup.not_found', 'backup.snapshot_unreadable', 'backup.full_create_failed',
  'backup.download_expired', 'backup.restore_too_large', 'backup.restore_invalid', 'backup.restore_failed',
  'remote.tailscale_login_failed', 'remote.tailscale_https_disabled', 'remote.tailscale_start_failed',
  'remote.ngrok_start_failed',
  'chat.generation_failed', 'import.name_collision', 'import.persona_pick',
  'chat.active_character_required', 'chat.import_busy', 'chat.import_failed',
  'chat.invalid_mismatch_option', 'chat.invalid_package', 'chat.no_chat_to_export',
  'chat.package_too_large', 'chat.unpacked_package_too_large', 'import.empty_upload',
  'chat.invalid_index', 'chat.prompt_unavailable', 'chat.no_active_session', 'chat.participant_not_found',
  'chat.character_id_required', 'chat.character_not_found', 'chat.group_id_required', 'chat.group_not_found',
  'chat.character_or_group_required', 'chat.character_or_group_not_found', 'chat.text_required',
  'chat.chance_time_unavailable', 'chat.invalid_regenerate_target', 'chat.index_required', 'chat.fork_refused',
  'chat.swipe_arguments_required', 'chat.message_index_required', 'chat.variant_arguments_required',
  'chat.edit_arguments_required', 'chat.filename_required', 'chat.saved_image_not_found', 'chat.critique_required',
  'chat.reprocess_refused', 'chat.feelings_rescore_refused', 'chat.feelings_rescore_unreadable',
  'chat.nothing_to_revert', 'chat.session_or_action_required', 'chat.group_turn_unavailable',
  'chat.busy_no_chat', 'chat.busy_opening', 'chat.busy_importing', 'chat.busy_character_joining',
  'chat.busy_reading_photo', 'chat.busy_generating', 'chat.busy_narrating', 'chat.busy_skip_confirmation',
  'group.not_found', 'group.model_provider_missing', 'group.model_not_ready', 'group.two_characters_required',
  'group.draft_generation_failed', 'group.name_and_members_required', 'group.cast_change_refused',
  'group.member_not_found', 'group.library_character_not_found',
  'library.unavailable', 'library.character_not_found', 'library.folder_not_found', 'library.opening_fields_required',
  'library.upload_too_large', 'library.upload_read_failed', 'library.card_unreadable', 'library.name_required',
  'library.character_create_failed', 'library.folder_create_failed', 'library.ids_required',
  'library.character_or_folder_not_found', 'library.no_gallery_avatar', 'library.avatar_not_found',
  'civitai.key_missing', 'civitai.key_refused', 'civitai.locked', 'civitai.not_found',
  'civitai.stalled', 'civitai.short', 'civitai.size_mismatch', 'civitai.too_large',
  'civitai.disk_full', 'civitai.hash_mismatch', 'civitai.exists', 'civitai.name_taken',
  'civitai.busy', 'civitai.too_many', 'civitai.cancelled', 'civitai.redirect',
  'civitai.unsafe', 'civitai.adult_disabled', 'civitai.network', 'civitai.http',
  'civitai.adult_search_disabled', 'civitai.search_failed', 'civitai.search_key_refused',
  'civitai.search_key_required', 'civitai.search_refused', 'civitai.token_required',
  'civitai.version_required', 'civitai.remote_comfy', 'civitai.job_not_found',
  'image.loader_support_choice_required', 'image.selection_required', 'image.invalid_graph',
  'image.chat_required', 'image.instruction_too_long', 'image.subject_required',
  'image.prompt_unavailable', 'image.stale_server', 'image.picture_required', 'request.body_too_large',
  'creator.card_generation_failed', 'creator.card_save_failed', 'creator.generation_failed',
  'creator.profile_generation_failed',
  'creator.profile_ready', 'creator.generating_profile', 'creator.retrying_parse', 'creator.recovering_fields',
  'creator.running_interview', 'creator.enriching_profile', 'creator.reading_facts', 'creator.writing_example_dialogue',
  'creator.generating_world_lore', 'creator.writing_first_message', 'creator.planning_alternate_scenarios',
  'creator.writing_alternate_greeting', 'creator.seeding_wardrobe', 'creator.drafting_illustration_prompt',
  'creator.character_generated',
  'creator.interview_question', 'creator.enhance_interview', 'creator.enhance_rewriting_profile',
  'creator.enhance_example_dialogue', 'creator.enhance_lorebook', 'creator.enhance_wardrobe', 'creator.enhance_complete',
  'request.invalid_json', 'settings.invalid_language_field', 'settings.language_object_required',
  'story.distilling_chunk', 'story.stage_failed', 'stoop.library_unavailable', 'stoop.not_signed_in',
  'story.stopping', 'story.stopped', 'story.rewriting_scene', 'story.scene_rewrite_complete',
  'story.scene_rewrite_failed', 'story.written', 'story.scene_written', 'story.generation_complete',
  'story.generation_failed', 'story.generating_act_scenes', 'story.planning_scene_beats',
  'story.writing_scene', 'story.ready_for_review', 'story.act_failed', 'story.regenerating_scene', 'story.writing_beat',
  'stoop.payload_too_large', 'stoop.reason_required', 'stoop.unreachable',
  'world_wiki.rummaging', 'world_wiki.catalog_found', 'world_wiki.shelf_ready',
  'world_wiki.reading', 'world_wiki.writing',
  'world_wiki.context_or_depth_required', 'world_wiki.invalid_context_size', 'world_wiki.invalid_depth',
  'world_wiki.tools_checking', 'world_wiki.tools_not_running', 'world_wiki.tools_not_checked',
  'world_wiki.tools_failed', 'world_wiki.tools_ready', 'world_wiki.backend_not_ready',
  'world_wiki.already_writing', 'world_wiki.url_required', 'world_wiki.character_source_unavailable',
  'world_wiki.invalid_character_source', 'world_wiki.signed_cards_required', 'world_wiki.stopped',
  'world_wiki.write_failed',
  'world.no_active_chat', 'world.no_setting_weather_off', 'world.lore_only_weather_off',
  'world.unknown_climate',
  'voice.expression_model_unavailable', 'voice.photo_understanding_unavailable', 'voice.photo_busy',
  'voice.install_origin_refused', 'voice.zonos_unavailable', 'voice.zonos_pack_required',
  'voice.wav_reference_required', 'voice.import_interrupted', 'voice.wav_reference_too_large',
  'voice.invalid_voice', 'voice.text_required', 'voice.invalid_speech_text',
  'voice.unsupported_accent',
  'voice.invalid_speech_reference', 'voice.audio_unavailable', 'voice.audio_too_large',
  'voice.audio_required', 'voice.transcription_unavailable',
]);

function validKnownArguments(code: string, args: MessageArgs): boolean {
  if (!knownCodes.has(code)) return true;
  const required: Record<string, string[]> = {
    'story.distilling_chunk': ['chunk', 'totalChunks', 'totalMessages'],
    'audiobook.stitching': ['segments'],
    'audiobook.synthesizing': ['block', 'totalBlocks'],
    'chat.package_too_large': ['limitBytes'],
    'world_wiki.catalog_found': ['pages', 'ranked'],
    'world_wiki.shelf_ready': ['cards', 'places'],
    'world_wiki.reading': ['cards'],
    'world_wiki.writing': ['firstCard', 'lastCard', 'totalCards'],
    'world_wiki.invalid_context_size': ['minimumTokens'],
    'voice.wav_reference_too_large': ['limitBytes'],
    'voice.invalid_speech_text': ['limitBytes'],
    'voice.audio_too_large': ['limitBytes'],
    'backup.restore_too_large': ['limitBytes'],
    'library.upload_too_large': ['limitBytes'],
    'creator.writing_alternate_greeting': ['greeting', 'totalGreetings'],
    'creator.interview_question': ['question', 'totalQuestions'],
    'creator.enhance_interview': ['name'],
    'story.rewriting_scene': ['scene'],
    'story.scene_written': ['title'],
    'story.generating_act_scenes': ['title'],
    'story.planning_scene_beats': ['scene', 'totalScenes'],
    'story.writing_scene': ['scene', 'totalScenes'],
    'story.act_failed': ['act'],
    'story.regenerating_scene': ['scene'],
    'story.writing_beat': ['scene', 'beat', 'totalBeats', 'type'],
  };
  const optional: Record<string, string[]> = {
    'auth.rate_limited': ['retryAfterSeconds'],
    'audiobook.synthesizing': ['remainingMilliseconds'],
  };
  const needed = required[code] ?? [];
  const allowed = [...needed, ...(optional[code] ?? [])];
  const expectedType = (name: string) => code === 'world_wiki.catalog_found' && name === 'ranked'
    ? 'boolean' : (code === 'creator.enhance_interview' && name === 'name') ||
      (code === 'story.scene_written' && name === 'title') ||
      (code === 'story.generating_act_scenes' && name === 'title') ||
      (code === 'story.writing_beat' && name === 'type') ? 'string' : 'number';
  return needed.every((name) => typeof args[name] === expectedType(name)) &&
    Object.entries(args).every(([name, value]) => allowed.includes(name) && typeof value === expectedType(name));
}

/** Prefer a valid code; the old discriminator is only for older hosts. */
export function matchesMessageCode(metadata: MessageMetadata, field: string,
  code: string, legacyMatch: boolean): boolean {
  const descriptor = metadata[field];
  return descriptor && knownCodes.has(descriptor.code)
    ? descriptor.code === code : legacyMatch;
}
