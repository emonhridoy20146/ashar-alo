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
yaml.safe_dump(out, open(dst, 'w'), sort_keys=False, allow_unicode=True, width=1000)
print(f"{len(paths)} paths, {len(seen_schemas)} schemas")
