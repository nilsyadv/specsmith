# Adapter: TypeScript / JavaScript

## Detect
`package.json`, `tsconfig.json`, `*.ts`, `*.tsx`, `*.js`.

## Tooling
| Purpose | Command |
|---|---|
| Format | `prettier --write .` |
| Lint / static analysis | `eslint .`, `tsc --noEmit` |
| Test | `npm test` (vitest / jest) |
| Test with coverage | `vitest run --coverage` / `jest --coverage` |
| Build | `npm run build` |
| Dependency audit | `npm audit` |

Use the lockfile's package manager (npm / pnpm / yarn); do not mix.

## Style and naming
- `camelCase` vars/functions, `PascalCase` types/classes/components, `UPPER_CASE` constants.
- `strict` mode on. No `any`; use `unknown` and narrow. Prefer `const`; no `var`.
- Prefer `type`/`interface` for shapes, discriminated unions over flags. ES modules.

## Errors
- Throw `Error` subclasses with `cause`: `new Error("load config", { cause: err })`.
- Always `await` or return promises; no floating promises. `try/catch` around `await`.
- Never `catch {}` empty. Validate external data at the boundary with a schema (zod, valibot).

## Testing
- vitest/jest with `describe`/`it`, `it.each` for tables. Fake timers for time. `msw` for network.
- Test behavior via public API; Testing Library for UI by role/text, not implementation.

## Concurrency
- `Promise.all` for independent work, `Promise.allSettled` when partial failure is OK. Use `AbortController` for cancellation and timeouts.
- Avoid unbounded parallelism; limit concurrency. Do not block the event loop.

## Security
- Escape/sanitize before `innerHTML`; avoid `dangerouslySetInnerHTML`. No `eval`.
- Parameterized queries/ORM. Validate and sanitize all `req` input. Set CORS, CSP, cookie flags (HttpOnly, Secure, SameSite).
- Watch prototype pollution; vet npm packages and install scripts.

## Common pitfalls
- `==` vs `===`. Floating promises. Mutating state or props. Stale closures in hooks.
- `Date` timezone surprises. `parseInt` without radix. Unhandled rejection crashes.
