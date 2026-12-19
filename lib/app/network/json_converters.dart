import 'package:flowbase/exports.dart';

// Laravel payloads mix types for the same field ("80.00", 15, "15", 0/1).
// These converters accept any of them so one odd value can't fail a whole
// response.

/// Blank strings read as null so screens show a placeholder instead of an
/// empty value.
class AsString implements JsonConverter<String?, Object?> {
  const AsString();

  @override
  String? fromJson(Object? json) => switch (json) {
    final String value => value.trim().isEmpty ? null : value,
    final num value => value.toString(),
    final bool value => value.toString(),
    _ => null,
  };

  @override
  Object? toJson(String? object) => object;
}

class AsInt implements JsonConverter<int?, Object?> {
  const AsInt();

  @override
  int? fromJson(Object? json) => switch (json) {
    final int value => value,
    final num value => value.toInt(),
    final String value =>
      int.tryParse(value.trim()) ?? double.tryParse(value.trim())?.toInt(),
    _ => null,
  };

  @override
  Object? toJson(int? object) => object;
}

class AsDouble implements JsonConverter<double?, Object?> {
  const AsDouble();

  @override
  double? fromJson(Object? json) => switch (json) {
    final num value => value.toDouble(),
    final String value => double.tryParse(value.trim().replaceAll(',', '')),
    _ => null,
  };

  @override
  Object? toJson(double? object) => object;
}

class AsBool implements JsonConverter<bool?, Object?> {
  const AsBool();

  @override
  bool? fromJson(Object? json) => switch (json) {
    final bool value => value,
    final num value => value != 0,
    final String value => switch (value.trim().toLowerCase()) {
      'true' || '1' || 'yes' => true,
      'false' || '0' || 'no' || '' => false,
      _ => null,
    },
    _ => null,
  };

  @override
  Object? toJson(bool? object) => object;
}

/// Reads a name from either a plain string or an object such as `{id, name}`.
String? nameFromJson(Object? json) => switch (json) {
  final String value => value,
  {'name': final String value} => value,
  _ => null,
};

/// Item count for values the API sends either as a list or as a number.
int? countFromJson(Object? json) => switch (json) {
  final List<Object?> items => items.length,
  _ => const AsInt().fromJson(json),
};

/// `can` abilities, tolerating 0/1 values.
Map<String, bool> abilitiesFromJson(Object? json) => switch (json) {
  final Map<String, Object?> map => {
    for (final MapEntry(:key, :value) in map.entries)
      key: const AsBool().fromJson(value) ?? false,
  },
  _ => const {},
};

/// Strings from a list, skipping anything that isn't a non-empty string.
List<String> stringListFromJson(Object? json) => switch (json) {
  final List<Object?> items => [
    for (final item in items)
      if (item is String && item.trim().isNotEmpty) item.trim(),
  ],
  final String value when value.trim().isNotEmpty => [value.trim()],
  _ => const [],
};

/// Like [stringListFromJson], but keeps "not sent" (null) apart from an
/// empty list.
List<String>? optionalStringListFromJson(Object? json) =>
    json == null ? null : stringListFromJson(json);

/// Laravel resources sometimes wrap a payload in `data`.
Map<String, dynamic> unwrapData(Map<String, dynamic> json) =>
    switch (json['data']) {
      final Map<String, dynamic> data => data,
      _ => json,
    };

/// For payloads whose fields may sit at the top level or inside `data`
/// (e.g. `message` outside, flags inside). Values inside `data` win.
Map<String, dynamic> mergeData(Map<String, dynamic> json) =>
    switch (json['data']) {
      final Map<String, dynamic> data => {...json, ...data},
      _ => json,
    };

/// Objects from a list, skipping anything that isn't a JSON object.
List<T> objectListFromJson<T>(
  Object? json,
  T Function(Map<String, dynamic> json) fromJson,
) => switch (json) {
  final List<Object?> items => [
    for (final item in items)
      if (item is Map<String, dynamic>) fromJson(item),
  ],
  _ => <T>[],
};
