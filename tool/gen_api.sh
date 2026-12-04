#!/usr/bin/env bash
# Generates packages/mf_api_client from the pinned field-api contract, MF tags only (CLAUDE.md §2.10, ADR-MF-010).
# Never edit packages/mf_api_client by hand: change field-api's openapi.yaml, re-pin contract/openapi.yaml, run this script.
# Needs Java and openapi-generator-cli (OAG_JAR=/path/to/openapi-generator-cli-7.10.0.jar; downloaded to build/ if unset).
set -euo pipefail
cd "$(dirname "$0")/.."
OAG_JAR="${OAG_JAR:-build/openapi-generator-cli-7.10.0.jar}"
if [ ! -f "$OAG_JAR" ]; then
  mkdir -p build
  curl -fsSL -o "$OAG_JAR" https://repo1.maven.org/maven2/org/openapitools/openapi-generator-cli/7.10.0/openapi-generator-cli-7.10.0.jar
fi
mkdir -p build
python3 tool/filter_mf_openapi.py contract/openapi.yaml build/mf-openapi.yaml
VERSION="$(python3 -c "import yaml;print(yaml.safe_load(open('contract/openapi.yaml'))['info']['version'])")"
rm -rf build/mfgen
java -jar "$OAG_JAR" generate -g dart-dio -i build/mf-openapi.yaml -o build/mfgen \
  --additional-properties=pubName=mf_api_client,pubVersion="$VERSION",serializationLibrary=json_serializable,nullSafe=true \
  --reserved-words-mappings override=overrideValue >/dev/null
rm -rf packages/mf_api_client
mkdir -p packages
cp -r build/mfgen packages/mf_api_client
rm -rf packages/mf_api_client/test packages/mf_api_client/doc packages/mf_api_client/README.md packages/mf_api_client/.openapi-generator
sed -i "s/sdk: '>=2.17.0 <4.0.0'/sdk: ^3.14.0/; s/^description:.*/description: Generated MF client (field-api contract $VERSION, MF tags only). Do not edit./; /^homepage:/d" packages/mf_api_client/pubspec.yaml
(cd packages/mf_api_client && dart pub get >/dev/null && dart run build_runner build --delete-conflicting-outputs >/dev/null)
echo "mf_api_client generated from contract $VERSION"
