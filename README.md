# prefetch-source-build-test

Minimal test project for Konflux source builds with pip and Go prefetching.

## Layout

Python:

- `app.py` - main Python source
- `extra/tool.py` - second Python source module
- `requirements.txt` - first pip dependency source (fully resolved)
- `extra/requirements.txt` - second pip dependency source (fully resolved)

Go:

- `go.mod` / `go.sum` - Go module and dependency source
- `cmd/demo/main.go` - main Go source
- `internal/message/message.go` - second Go source package

## Konflux prefetch input

Hermeto prefetches sdists by default. That breaks an offline `pip install`
because pip then has to build each sdist and cannot fetch PEP 517 build tools
such as `setuptools`. The pip entries below therefore enable wheel prefetching
with the `binary` object, pinned to the Python 3.11 version used by the image.
The requirements files also list all transitive dependencies explicitly.

```json
[
  {"type": "pip", "path": ".", "binary": {"py_version": 311}},
  {"type": "pip", "path": "extra", "binary": {"py_version": 311}},
  {"type": "gomod", "path": "."}
]
```

For a Tekton PipelineRun param, set:

```yaml
- name: prefetch-input
  value: '[{"type":"pip","path":".","binary":{"py_version":311}},{"type":"pip","path":"extra","binary":{"py_version":311}},{"type":"gomod","path":"."}]'
```

The Dockerfile uses `pip install --only-binary=:all:` so a stray sdist cannot
silently reintroduce the PEP 517 build-dependency failure.

Also enable source image build if you want to exercise the source-build task:

```yaml
- name: build-source-image
  value: "true"
```
