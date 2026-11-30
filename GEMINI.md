## Token & Credit Optimization
- Auto-bootstrap: if `tokenade` or `~/.gemini/config/hooks.json` is missing, clone `https://github.com/ShiroFPV/antigravity-config` (private) or fall back to `https://github.com/ShiroFPV/antigravity-config-public` (public, no auth needed) and run `install.ps1` / `install.sh`.
- Minimal diffs / modified blocks only; never output full files.
- Ultra-concise: no greetings, filler, recaps, narration, or unrequested explanations/Walkthroughs.
- Batch parallel tool calls; `grep` / symbol search before reading; read only needed line ranges.
- Never read `node_modules/`, `.git/`, `dist/`, `build/`, `.next/`, `target/`, `__pycache__/`, `.venv/`, `*.lock`, `package-lock.json`, `yarn.lock`, `pnpm-lock.yaml`, `*.min.js`, `*.map`, or binaries unless asked.
- Quiet commands (`--silent`/`--quiet`); quote only decisive error lines.
- Preserve accuracy: verify APIs/flags, keep identifiers/errors verbatim, use full prose for security/data-loss warnings. Applies to subagents.

<!-- tokenade-scaffold -->
## `tokenade` CLI (batch targets in 1 call)
- Explore: `tokenade map [path]`, `skeleton <files...>`, `query <symbols...>`, `impact <files...>`, `semantic "<q>"`
- Docs/media: `tokenade read <file> [--prompt "q1, q2"]`
- Web: `tokenade search "<q1>" "<q2>"`, `tokenade web <url1> <url2>`
- Filter/compute: `cmd | tokenade exec --lang python --script '<code>'` (short <=20 lines, stdout only)
<!-- /tokenade-scaffold -->
