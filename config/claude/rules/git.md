# Git in the sandbox

Git commands only escape the sandbox when the whole Bash command matches an
`excludedCommands` pattern in settings.json. A chained or wrapped command stays
sandboxed, where git can't see `.git` from a subfolder. So:

- Run each git command as its own Bash call. No `&&`, `;`, `|`, `cd ... &&`,
  or `git -C`.
- Commit with plain `-m "..."` flags (repeat `-m` for body paragraphs, including
  the Co-Authored-By trailer). Never use `$(cat <<'EOF' ... EOF)` or other
  command substitution.
- Don't run `git push`; tell me to run `! git push` myself.
