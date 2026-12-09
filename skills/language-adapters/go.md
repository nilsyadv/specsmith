# Adapter: Go

## Detect
`go.mod`, `*.go`.

## Tooling
| Purpose | Command |
|---|---|
| Format | `gofmt -w .` (or `goimports -w .`) |
| Lint / static analysis | `go vet ./...`, `golangci-lint run` if configured |
| Test | `go test ./...` |
| Test with race/coverage | `go test -race -cover ./...` |
| Build | `go build ./...` |
| Dependency audit | `go mod tidy`, `govulncheck ./...` |

## Style and naming
- Exported = capitalized and documented (`// Name does ...`). Short receiver names. No stutter (`user.User`).
- Packages: short, lowercase, no underscores. Avoid `util`/`common`.
- Accept interfaces, return concrete types. Define interfaces at the consumer.
- Keep `main` thin; logic in packages. Use `internal/` to hide APIs.

## Errors
- Return `error` last; check immediately. Wrap with `fmt.Errorf("load config %q: %w", path, err)`.
- Compare with `errors.Is` / `errors.As`, never by string. Sentinel errors for expected cases.
- No `panic` for expected failures; only for programmer bugs at init.
- `defer` cleanup right after acquiring (`defer f.Close()`); handle close errors on writes.

## Testing
- Table-driven tests with `t.Run(name, ...)`. Use `t.Helper()`, `t.Cleanup()`, `t.TempDir()`.
- Prefer fakes over mock libraries. `testing/fstest`, `httptest` for I/O.
- Run with `-race`. Use `t.Parallel()` only when tests are isolated.
- Inject a clock interface instead of calling `time.Now()` directly.

## Concurrency
- Pass `context.Context` as first arg; honor cancellation and deadlines. Never store ctx in structs.
- Every goroutine has an owner and an exit path; use `errgroup`/`sync.WaitGroup`.
- Share by communicating; guard shared state with `sync.Mutex`. Close channels from the sender only.
- Avoid goroutine leaks: no unbounded spawn, no blocked sends without select on `ctx.Done()`.

## Security
- `database/sql` with placeholders; `html/template` not `text/template` for HTML.
- `crypto/rand`, not `math/rand`, for secrets. Set HTTP server timeouts.
- Validate `filepath.Clean` and root-confine paths. Close response bodies.

## Common pitfalls
- Loop variable capture (pre Go 1.22). Nil map writes. Ignoring `rows.Err()`.
- Returning a typed nil as an `error` interface. Copying structs containing mutexes.
- `time.After` in loops leaking timers; `http.Client` without timeout.
