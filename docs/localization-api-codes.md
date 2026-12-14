# API and WebSocket message codes

Each descriptor is attached to the named field under `i18n`, with `args`
always present. Text remains available in the original field. Codes describe
application-generated messages, not model output or provider responses.

| Code | Field | Arguments | Source |
| --- | --- | --- | --- |
| `audiobook.aborted` | status, error | none | Audiobook generation |
| `audiobook.complete` | status | none | Audiobook generation |
| `audiobook.generation_failed` | status, error | none | Audiobook generation |
| `audiobook.no_prose` | status, error | none | Audiobook generation |
| `audiobook.preparing` | status | none | Audiobook generation |
| `audiobook.stitching` | status | `segments`: number | Audiobook generation |
| `audiobook.synthesizing` | status | `block`, `totalBlocks`: numbers; `remainingMilliseconds`: optional number | Audiobook generation |
| `audiobook.tts_disabled` | error | none | Audiobook start |
| `audiobook.start_refused` | error | none | Audiobook start |
| `audiobook.not_ready` | error | none | Audiobook download |
| `story.ebook_unavailable` | error | none | Ebook download |
| `story.narration_tts_disabled` | error | none | Story narration |
| `story.narration_unavailable` | error | none | Story narration |
| `auth.authentication_required` | error | none | Authentication middleware |
| `auth.invalid_credentials` | error | none | Login |
| `auth.not_configured` | error | none | Login |
| `auth.rate_limited` | error | `retryAfterSeconds`: number, when known | Login |
| `auth.totp_required` | error | none | Login |
| `auth.setup_cross_origin` | error | none | Account setup |
| `auth.already_configured` | error | none | Account setup |
| `auth.setup_rate_limited` | error | none | Account setup |
| `auth.setup_token_required` | error | none | Account setup |
| `auth.setup_token_invalid` | error | none | Account setup |
| `auth.setup_invalid_input` | error | none | Account setup |
| `auth.code_invalid_or_expired` | error | none | Two-factor enrollment |
| `auth.current_password_invalid` | error | none | Credential change and step-up |
| `auth.totp_already_enabled` | error | none | Credential change |
| `auth.credentials_invalid_input` | error | none | Credential change |
| `auth.reauthentication_required` | error | none | Step-up |
| `request.invalid_body` | error | none | Account requests |
| `backend.connection_failed` | message | none | Provider connection check |
| `backend.connection_succeeded` | message | none | Provider connection check |
| `backend.key_required` | message | none | Provider connection check |
| `backend.url_refused` | message | none | Provider connection check |
| `backend.url_required` | message | none | Provider connection check |
| `backend.restart_refused` | refused | none | Backend restart |
| `backend.model_load_refused` | refused | none | Backend model switch |
| `backup.create_failed` | error | none | Snapshot creation |
| `backup.not_found` | error | none | Snapshot deletion or restore |
| `backup.snapshot_unreadable` | error | none | Snapshot restore |
| `backup.full_create_failed` | error | none | Full backup creation |
| `backup.download_expired` | error | none | Full backup download |
| `backup.restore_too_large` | error | `limitBytes`: number | Full backup restore |
| `backup.restore_invalid` | error | none | Full backup restore |
| `backup.restore_failed` | error | none | Full backup restore |
| `remote.tailscale_login_failed` | error | none | Remote access |
| `remote.tailscale_https_disabled` | error | none | Remote access |
| `remote.tailscale_start_failed` | error | none | Remote access |
| `remote.ngrok_start_failed` | error | none | Remote access |
| `chat.character_mismatch` | error | none | Chat package import |
| `chat.generation_failed` | error | none | Chat token stream |
| `chat.active_character_required` | error | none | Chat package import |
| `chat.import_busy` | error | none | Chat package import |
| `chat.import_failed` | error | none | Chat package import |
| `chat.invalid_mismatch_option` | error | none | Chat package import |
| `chat.invalid_package` | error | none | Chat package import |
| `chat.no_chat_to_export` | error | none | Chat package export |
| `chat.package_too_large` | error | `limitBytes`: number | Chat package import |
| `chat.unpacked_package_too_large` | error | none | Chat package import |
| `chat.invalid_index` | error | none | Chat context budget |
| `chat.prompt_unavailable` | error | none | Chat context budget |
| `chat.no_active_session` | error | none | Chat session |
| `chat.participant_not_found` | error | none | Chat participant |
| `chat.character_id_required` | error | none | Chat selection |
| `chat.character_not_found` | error | none | Chat selection |
| `chat.group_id_required` | error | none | Chat selection |
| `chat.group_not_found` | error | none | Chat selection |
| `chat.character_or_group_required` | error | none | New chat |
| `chat.character_or_group_not_found` | error | none | New chat |
| `chat.text_required` | error | none | Chat send |
| `chat.chance_time_unavailable` | error | none | Chance Time |
| `chat.invalid_regenerate_target` | error | none | Chat regeneration |
| `chat.index_required` | error | none | Chat message action |
| `chat.fork_refused` | error | none | Chat fork |
| `chat.swipe_arguments_required` | error | none | Chat swipe |
| `chat.message_index_required` | error | none | Chat variants |
| `chat.variant_arguments_required` | error | none | Chat variants |
| `chat.edit_arguments_required` | error | none | Chat edit |
| `chat.filename_required` | error | none | Chat image |
| `chat.saved_image_not_found` | error | none | Chat image |
| `chat.critique_required` | error | none | Needs reprocessing |
| `chat.reprocess_refused` | error | none | Needs reprocessing |
| `chat.feelings_rescore_refused` | error | none | Feelings rescore |
| `chat.feelings_rescore_unreadable` | error | none | Feelings rescore |
| `chat.nothing_to_revert` | error | none | Needs reprocessing |
| `chat.session_or_action_required` | error | none | Chat session |
| `chat.group_turn_unavailable` | error | none | Group turn |
| `chat.busy_no_chat` | error | none | Chat send gate |
| `chat.busy_opening` | error | none | Chat send gate |
| `chat.busy_importing` | error | none | Chat send gate |
| `chat.busy_character_joining` | error | none | Chat send gate |
| `chat.busy_reading_photo` | error | none | Chat send gate |
| `chat.busy_generating` | error | none | Chat send gate |
| `chat.busy_narrating` | error | none | Chat send gate |
| `chat.busy_skip_confirmation` | error | none | Chat send gate |
| `group.not_found` | error | none | Group management |
| `group.model_provider_missing` | error | none | Group draft |
| `group.model_not_ready` | error | none | Group draft |
| `group.two_characters_required` | error | none | Group draft |
| `group.draft_generation_failed` | error | none | Group draft |
| `group.name_and_members_required` | error | none | Group creation |
| `group.cast_change_refused` | error | none | Group cast |
| `group.member_not_found` | error | none | Group member |
| `group.library_character_not_found` | error | none | Group member |
| `library.unavailable` | error | none | Character library |
| `library.character_not_found` | error | none | Character library |
| `library.folder_not_found` | error | none | Character folders |
| `library.opening_fields_required` | error | none | Character opening preview |
| `library.upload_too_large` | error | `limitBytes`: number | Character upload |
| `library.upload_read_failed` | error | none | Character upload |
| `library.card_unreadable` | error | none | Character import |
| `library.name_required` | error | none | Character or folder creation |
| `library.character_create_failed` | error | none | Character creation |
| `library.folder_create_failed` | error | none | Folder creation |
| `library.ids_required` | error | none | Bulk library operation |
| `library.character_or_folder_not_found` | error | none | Character move |
| `library.no_gallery_avatar` | error | none | Character portrait |
| `library.avatar_not_found` | error | none | Character portrait |
| `civitai.key_missing` | error | none | CivitAI refusal and download job |
| `civitai.key_refused` | error | none | CivitAI refusal and download job |
| `civitai.locked` | error | none | CivitAI refusal and download job |
| `civitai.not_found` | error | none | CivitAI refusal and download job |
| `civitai.stalled` | error | none | CivitAI refusal and download job |
| `civitai.short` | error | none | CivitAI refusal and download job |
| `civitai.size_mismatch` | error | none | CivitAI refusal and download job |
| `civitai.too_large` | error | none | CivitAI refusal and download job |
| `civitai.disk_full` | error | none | CivitAI refusal and download job |
| `civitai.hash_mismatch` | error | none | CivitAI refusal and download job |
| `civitai.exists` | error | none | CivitAI refusal and download job |
| `civitai.name_taken` | error | none | CivitAI refusal and download job |
| `civitai.busy` | error | none | CivitAI refusal and download job |
| `civitai.too_many` | error | none | CivitAI refusal and download job |
| `civitai.cancelled` | error | none | CivitAI refusal and download job |
| `civitai.redirect` | error | none | CivitAI refusal and download job |
| `civitai.unsafe` | error | none | CivitAI refusal and download job |
| `civitai.adult_disabled` | error | none | CivitAI refusal and download job |
| `civitai.network` | error | none | CivitAI refusal and download job |
| `civitai.http` | error | none | CivitAI refusal and download job |
| `civitai.adult_search_disabled` | error | none | CivitAI search |
| `civitai.search_failed` | error | none | CivitAI search |
| `civitai.search_key_refused` | error | none | CivitAI search |
| `civitai.search_key_required` | error | none | CivitAI search |
| `civitai.search_refused` | error | none | CivitAI search |
| `civitai.token_required` | error | none | CivitAI credentials |
| `civitai.version_required` | error | none | CivitAI download |
| `civitai.remote_comfy` | error | none | CivitAI download |
| `civitai.job_not_found` | error | none | CivitAI download job |
| `creator.card_generation_failed` | error, message | none | AI Creator generation |
| `creator.card_save_failed` | error, message | none | AI Creator generation |
| `creator.generation_failed` | error, message | none | AI Creator generation |
| `creator.profile_generation_failed` | error, message | none | AI Creator profile generation |
| `creator.profile_ready` | data | none | AI Creator progress |
| `creator.generating_profile` | data | none | AI Creator progress |
| `creator.retrying_parse` | data | none | AI Creator progress |
| `creator.recovering_fields` | data | none | AI Creator progress |
| `creator.running_interview` | data | none | AI Creator progress |
| `creator.enriching_profile` | data | none | AI Creator progress |
| `creator.reading_facts` | data | none | AI Creator progress |
| `creator.writing_example_dialogue` | data | none | AI Creator progress |
| `creator.generating_world_lore` | data | none | AI Creator progress |
| `creator.writing_first_message` | data | none | AI Creator progress |
| `creator.planning_alternate_scenarios` | data | none | AI Creator progress |
| `creator.writing_alternate_greeting` | data | `greeting`, `totalGreetings`: numbers | AI Creator progress |
| `creator.seeding_wardrobe` | data | none | AI Creator progress |
| `creator.drafting_illustration_prompt` | data | none | AI Creator progress |
| `creator.character_generated` | data | none | AI Creator progress |
| `creator.interview_question` | data | `question`, `totalQuestions`: numbers | AI Creator interview |
| `creator.enhance_interview` | data | `name`: string | Character enhancement |
| `creator.enhance_rewriting_profile` | data | none | Character enhancement |
| `creator.enhance_example_dialogue` | data | none | Character enhancement |
| `creator.enhance_lorebook` | data | none | Character enhancement |
| `creator.enhance_wardrobe` | data | none | Character enhancement |
| `creator.enhance_complete` | data | none | Character enhancement |
| `import.name_collision` | status, error | none | Character import |
| `import.empty_upload` | error | none | Chat package import |
| `import.persona_pick` | status, error | none | Character import |
| `image.loader_support_choice_required` | error | none | Image Studio loader choice |
| `image.selection_required` | error | none | Image Studio selection |
| `image.invalid_graph` | error | none | Image Studio graph upload |
| `image.chat_required` | error | none | Image Studio prompt |
| `image.instruction_too_long` | error | none | Image Studio prompt |
| `image.subject_required` | error | none | Image Studio prompt |
| `image.prompt_unavailable` | error | none | Image Studio prompt |
| `image.stale_server` | error | none | Image Studio loader choice |
| `image.picture_required` | error | none | Image Studio edit |
| `request.body_too_large` | error | none | Image Studio requests |
| `request.invalid_json` | error | none | Settings update |
| `settings.invalid_language_field` | error | none | Language settings validation |
| `settings.language_object_required` | error | none | Language settings validation |
| `story.distilling_chunk` | status | `chunk`, `totalChunks`, `totalMessages`: numbers | Story status snapshot and WS event |
| `story.stage_failed` | error | none | Story stage execution |
| `story.stopping` | status | none | Story pipeline |
| `story.stopped` | status | none | Story pipeline |
| `story.rewriting_scene` | status | `scene`: number | Story pipeline |
| `story.scene_rewrite_complete` | status | none | Story pipeline |
| `story.scene_rewrite_failed` | status | none | Story pipeline |
| `story.written` | status | none | Story pipeline |
| `story.scene_written` | status | `title`: string | Story pipeline |
| `story.generation_complete` | status | none | Story pipeline |
| `story.generation_failed` | status | none | Story pipeline |
| `story.generating_act_scenes` | status | `title`: string | Story pipeline |
| `story.planning_scene_beats` | status | `scene`, `totalScenes`: numbers | Story pipeline |
| `story.writing_scene` | status | `scene`, `totalScenes`: numbers | Story pipeline |
| `story.ready_for_review` | status | none | Story pipeline |
| `story.act_failed` | status | `act`: number | Story pipeline |
| `story.regenerating_scene` | status | `scene`: number | Story pipeline |
| `story.writing_beat` | status | `scene`, `beat`, `totalBeats`: numbers; `type`: string | Story pipeline |
| `stoop.library_unavailable` | error | none | Local Stoop relay |
| `stoop.not_signed_in` | error | none | Local Stoop relay |
| `stoop.payload_too_large` | error | none | Local Stoop relay |
| `stoop.reason_required` | error | none | Local Stoop relay |
| `stoop.unreachable` | error | none | Local Stoop relay |
| `world_wiki.rummaging` | data | none | World from Wiki progress |
| `world_wiki.catalog_found` | data | `pages`: number, `ranked`: boolean | World from Wiki progress |
| `world_wiki.shelf_ready` | data | `cards`, `places`: numbers | World from Wiki progress |
| `world_wiki.reading` | data | `cards`: number | World from Wiki progress |
| `world_wiki.writing` | data | `firstCard`, `lastCard`, `totalCards`: numbers | World from Wiki progress |
| `world_wiki.context_or_depth_required` | error | none | World from Wiki settings |
| `world_wiki.invalid_context_size` | error | `minimumTokens`: number | World from Wiki settings |
| `world_wiki.invalid_depth` | error | none | World from Wiki settings |
| `world_wiki.tools_checking` | error | none | World from Wiki tool check |
| `world_wiki.tools_not_running` | error | none | World from Wiki tool check |
| `world_wiki.tools_not_checked` | error | none | World from Wiki tool check |
| `world_wiki.tools_failed` | error | none | World from Wiki tool check |
| `world_wiki.tools_ready` | error | none | World from Wiki tool check |
| `world_wiki.backend_not_ready` | error | none | World from Wiki |
| `world_wiki.already_writing` | error | none | World from Wiki |
| `world_wiki.url_required` | error | none | World from Wiki |
| `world_wiki.character_source_unavailable` | error | none | World from Wiki |
| `world_wiki.invalid_character_source` | error | none | World from Wiki |
| `world_wiki.signed_cards_required` | error | none | World from Wiki |
| `world_wiki.stopped` | data | none | World from Wiki |
| `world_wiki.write_failed` | error | none | World from Wiki |
| `world.no_active_chat` | error | none | Chat places and climate |
| `world.no_setting_weather_off` | error | none | Chat climate |
| `world.lore_only_weather_off` | error | none | Chat climate |
| `world.unknown_climate` | error | none | Chat climate |
| `voice.expression_model_unavailable` | error | none | Expression model download |
| `voice.photo_understanding_unavailable` | error | none | Photo model |
| `voice.photo_busy` | error | none | Photo model removal |
| `voice.install_origin_refused` | error | none | ZONOS installation |
| `voice.zonos_unavailable` | error | none | ZONOS installation |
| `voice.zonos_pack_required` | error | none | ZONOS audio |
| `voice.wav_reference_required` | error | none | ZONOS voice import |
| `voice.import_interrupted` | error | none | ZONOS voice import |
| `voice.wav_reference_too_large` | error | `limitBytes`: number | ZONOS voice import |
| `voice.invalid_voice` | error | none | ZONOS preview |
| `voice.unsupported_accent` | error | none | Character, group and ZONOS preview validation |
| `voice.text_required` | error | none | Speech synthesis |
| `voice.invalid_speech_text` | error | `limitBytes`: number | Speech synthesis |
| `voice.invalid_speech_reference` | error | none | Speech synthesis |
| `voice.audio_unavailable` | error | none | Speech synthesis |
| `voice.audio_too_large` | error | `limitBytes`: number | Transcription |
| `voice.audio_required` | error | none | Transcription |
| `voice.transcription_unavailable` | error | none | Transcription |
