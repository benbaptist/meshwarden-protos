#!/usr/bin/env bash
# Generate Python gRPC stubs from meshcored.proto into <out_dir>.
# Usage: bash protos/gen_python.sh <out_dir>   (PYTHON overrides the interpreter; default .venv/bin/python)
set -euo pipefail

OUT="${1:?usage: gen_python.sh <out_dir>}"
HERE="$(cd "$(dirname "$0")" && pwd)"
PY="${PYTHON:-.venv/bin/python}"

mkdir -p "$OUT"
"$PY" -m grpc_tools.protoc \
    -I"$HERE" \
    --python_out="$OUT" \
    --grpc_python_out="$OUT" \
    --pyi_out="$OUT" \
    "$HERE/meshcored.proto"

# Make the generated import package-relative.
sed -i.bak 's/^import meshcored_pb2 as/from . import meshcored_pb2 as/' "$OUT/meshcored_pb2_grpc.py"
rm -f "$OUT/meshcored_pb2_grpc.py.bak"

touch "$OUT/__init__.py"
echo "generated stubs in $OUT"
