# prefetch-source-build-test

Minimal test project for Konflux source builds with pip and Go prefetching.

## Layout

Python:
- `app.py` - main Python source
- `extra/tool.py` - second Python source module
- `requirements.txt` - first pip dependency source
- `extra/requirements.txt` - second pip dependency source

Go:
- `go.mod` / `go.sum` - Go module and dependency source
- `cmd/demo/main.go` - main Go source
- `internal/message/message.go` - second Go source package

## Konflux prefetch input

Use pip and Go prefetch entries:

```json
[
  {"type": "pip", "path": "."},
  {"type": "pip", "path": "extra"},
  {"type": "gomod", "path": "."}
]
```

For a Tekton pipeline param, set:

```yaml
- name: prefetch-input
  value: '[{"type":"pip","path":"."},{"type":"pip","path":"extra"},{"type":"gomod","path":"."}]'
```

Also enable source image build if you want to exercise the source-build task:

```yaml
- name: build-source-image
  value: "true"
```
