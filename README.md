# meshwarden-protos

Shared gRPC API definition (`meshcored.proto`) for the daemon, CLI and dashboard.
Consumers include this repo as a git submodule at `protos/`.

- Python stubs: `bash protos/gen_python.sh <out_dir>` (requires `grpcio-tools`; set `PYTHON` to override `.venv/bin/python`)
- Go stubs: see the dashboard's `scripts/gen_protos.sh`
