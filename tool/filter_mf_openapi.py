#!/usr/bin/env python3
"""Keeps only the /mf paths of field-api's openapi.yaml and the schemas they reach (MF tags only, CLAUDE.md §2.10).
usage: filter_mf_openapi.py contract/openapi.yaml build/mf-openapi.yaml"""
import sys, yaml

src, dst = sys.argv[1], sys.argv[2]
doc = yaml.safe_load(open(src))
paths = {p: v for p, v in doc['paths'].items() if p.startswith('/mf/')}
seen_schemas, seen_params, seen_resp = set(), set(), set()

def walk(node):
    if isinstance(node, dict):
        ref = node.get('$ref')
        if isinstance(ref, str) and ref.startswith('#/components/'):
            _, _, kind, name = ref.split('/', 3)
            bucket = {'schemas': seen_schemas, 'parameters': seen_params, 'responses': seen_resp}.get(kind)
            if bucket is not None and name not in bucket:
                bucket.add(name)
                walk(doc['components'][kind][name])
        for v in node.values():
            walk(v)
    elif isinstance(node, list):
        for v in node:
            walk(v)

walk(paths)
out = {
    'openapi': doc['openapi'],
    'info': {**doc['info'], 'title': 'Ashar Alo MF API (filtered from field-api)'},
    'servers': [{'url': '/api/v1'}],
    'tags': [t for t in doc.get('tags', []) if t['name'].startswith('mf-')],
    'paths': paths,
    'components': {
        'securitySchemes': doc['components'].get('securitySchemes', {}),
        'parameters': {k: doc['components']['parameters'][k] for k in sorted(seen_params)},
        'responses': {k: doc['components']['responses'][k] for k in sorted(seen_resp)},
        'schemas': {k: doc['components']['schemas'][k] for k in sorted(seen_schemas)},
    },
}

# openapi-generator (dart-dio 7.10) names an inline string enum inside an array property after the wrong class when
# the same property appears in several schemas (e.g. `weeklyOffDays` in MfUser / MfUserCreate / MfUserPatch), and
# json_serializable then fails. Each such inline enum is lifted into one named schema per enum value set
# (`MfEnum<Property>`) and referenced; the JSON on the wire is unchanged.
lifted = {}

def lift(node):
    if isinstance(node, dict):
        for key, prop in (node.get('properties') or {}).items():
            if not isinstance(prop, dict):
                continue
            types = prop.get('type')
            is_array = types == 'array' or (isinstance(types, list) and 'array' in types)
            items = prop.get('items')
            if is_array and isinstance(items, dict) and 'enum' in items and '$ref' not in items:
                name = 'MfEnum' + key[0].upper() + key[1:]
                if name in lifted and lifted[name]['enum'] != items['enum']:
                    raise SystemExit(f'two different inline enums for {key}; name them in field-api')
                lifted[name] = {k: v for k, v in items.items()}
                prop['items'] = {'$ref': f'#/components/schemas/{name}'}
        for v in node.values():
            lift(v)
    elif isinstance(node, list):
        for v in node:
            lift(v)

lift(out['components']['schemas'])
lift(out['paths'])
out['components']['schemas'].update(lifted)
yaml.safe_dump(out, open(dst, 'w'), sort_keys=False, allow_unicode=True, width=1000)
print(f"{len(paths)} paths, {len(seen_schemas)} schemas, {len(lifted)} lifted enums")
