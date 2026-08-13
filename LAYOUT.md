# Disney-like npm layout (simulated)

This is **not** Disney source. Internal tickets (CI-18670) say Disney uses npm, not Yarn, and asked for Cache Intelligence to detect `package-lock.json`. No accessible Disney repo name, lockfile tree, or `.npmrc` was found.

Simulated:
- Root `package-lock.json` + npm workspaces (`web/`, `api/`) — happy path; cache key from root lockfile; `node_modules` + `~/.npm`.
- `apps/web/package-lock.json` — two directories down; `filepath.Glob("**/package-lock.json")` does not match (known glob-depth limit). Not part of workspaces so it does not pollute the root lockfile.

Commands Disney-like teams typically use: `npm install` or `npm ci` at repo root.
