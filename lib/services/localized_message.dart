// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later

/// A stable description of an application-generated message and its fallback.
class LocalizedMessage {
  LocalizedMessage(this.code, this.text, {Map<String, Object> args = const {}}) : args = Map.unmodifiable(args) {
    if (!RegExp(r'^[a-z][a-z0-9_]*\.[a-z][a-z0-9_]*$').hasMatch(code)) {
      throw ArgumentError.value(code, 'code', 'Invalid message code');
    }
    for (final value in args.values) {
      if (value is! String && value is! bool && (value is! num || !value.isFinite)) {
        throw ArgumentError.value(value, 'args', 'Invalid message argument');
      }
    }
  }

  final String code;
  final String text;
  final Map<String, Object> args;

  Map<String, Object> toJson() => {'code': code, 'args': args};
  Map<String, Object> forField(String field) => {field: toJson()};
}

/// A validation failure that retains the existing FormatException contract.
class LocalizedFormatException extends FormatException {
  const LocalizedFormatException(this.code, String message) : super(message);

  final String code;
  LocalizedMessage get localizedMessage => LocalizedMessage(code, message);
}
