import 'dart:convert';
import 'dart:io';

/// The vendored TIDAL OpenAPI definition, decoded once per test run.
final Map<String, dynamic> _spec = (() {
  final file = File('test/fixtures/tidal-api-oas.json');
  return jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
})();

/// Returns the schema named [name] from `components.schemas`.
Map<String, dynamic> loadSchema(String name) {
  final schemas =
      (_spec['components'] as Map<String, dynamic>)['schemas']
          as Map<String, dynamic>;
  return schemas[name] as Map<String, dynamic>;
}

/// Parses the "Available options" of [path]'s GET `include` parameter from the
/// OpenAPI definition.
List<String> includeOptionsForPath(String path) {
  final paths = _spec['paths'] as Map<String, dynamic>;
  final get =
      (paths[path] as Map<String, dynamic>)['get'] as Map<String, dynamic>;
  final parameters = get['parameters'] as List<dynamic>;
  final include =
      parameters.firstWhere(
            (parameter) =>
                (parameter as Map<String, dynamic>)['name'] == 'include',
          )
          as Map<String, dynamic>;
  final description = include['description'] as String;
  final match = RegExp(r'Available options:\s*(.+)').firstMatch(description);
  return match!
      .group(1)!
      .split(',')
      .map((option) => option.trim())
      .where((option) => option.isNotEmpty)
      .toList();
}

String _refName(String ref) => ref.split('/').last;

/// Builds a deterministic sample value from [schema].
///
/// Resolution order: `example`, `enum` first value, `default`, then a value
/// derived from `type`/`format`. Nested `$ref`, `allOf` and `oneOf`/`anyOf`
/// branches are resolved recursively.
Object? sampleValueForSchema(
  Map<String, dynamic> schema, {
  String name = '',
  int depth = 0,
}) {
  if (depth > 8) return null;
  if (schema.containsKey(r'$ref')) {
    return sampleValueForSchema(
      loadSchema(_refName(schema[r'$ref'] as String)),
      name: name,
      depth: depth + 1,
    );
  }
  if (schema.containsKey('allOf')) {
    final merged = <String, dynamic>{};
    for (final part in schema['allOf'] as List<dynamic>) {
      final value = sampleValueForSchema(
        part as Map<String, dynamic>,
        name: name,
        depth: depth + 1,
      );
      if (value is Map<String, dynamic>) merged.addAll(value);
    }
    return merged;
  }
  if (schema.containsKey('oneOf') || schema.containsKey('anyOf')) {
    final branches = (schema['oneOf'] ?? schema['anyOf']) as List<dynamic>;
    for (final branch in branches) {
      final value = sampleValueForSchema(
        branch as Map<String, dynamic>,
        name: name,
        depth: depth + 1,
      );
      if (value != null) return value;
    }
    return null;
  }

  final example = schema['example'];
  if (example != null) return example;

  if (schema.containsKey('enum')) {
    final values = schema['enum'] as List<dynamic>;
    return values.firstWhere((value) => value != null, orElse: () => null);
  }

  final fallback = schema['default'];
  if (fallback != null) return fallback;

  switch (schema['type']) {
    case 'string':
      final format = schema['format'] as String?;
      if (format == 'date-time') return '2024-01-15T00:00:00Z';
      if (format == 'date') return '2024-01-15';
      return name.isEmpty ? 'sample' : 'sample-$name';
    case 'boolean':
      return true;
    case 'integer':
      return 1;
    case 'number':
      return 1.0;
    case 'array':
      final items = schema['items'] as Map<String, dynamic>;
      return [sampleValueForSchema(items, name: name, depth: depth + 1)];
    case 'object':
      return sampleFromSchema(schema);
  }

  if (schema.containsKey('properties')) {
    return sampleFromSchema(schema);
  }
  return null;
}

/// Builds a sample payload covering every property of [schema].
Map<String, dynamic> sampleFromSchema(Map<String, dynamic> schema) {
  final result = <String, dynamic>{};
  final properties = schema['properties'] as Map<String, dynamic>?;
  properties?.forEach((key, value) {
    result[key] = sampleValueForSchema(
      value as Map<String, dynamic>,
      name: key,
    );
  });
  return result;
}

/// Builds a complete sample payload for the schema named [name].
Map<String, dynamic> sampleFromNamedSchema(String name) {
  final schema = loadSchema(name);
  final result = sampleFromSchema(schema);
  final required = schema['required'] as List<dynamic>? ?? [];
  for (final key in required) {
    result.putIfAbsent(key as String, () => 'sample');
  }
  return result;
}
