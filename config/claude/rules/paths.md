# Paths in Bash

`permissions.blockReadsOutsideWorkingDirectories` is on. A read whose path
can't be resolved before the command runs triggers a permission prompt, even
in auto mode. So:

- Don't `cd` in Bash commands. Use absolute paths instead
  (`cat /abs/path/file`, not `cd /abs/path; cat file`).
- Don't build paths at run time with variables, `$(...)`, backticks or
  `xargs`. Write the literal absolute path.
- Prefer the Read, Grep and Glob tools over `cat`/`grep`/`find` for reading
  and searching files.
- To read several files, use several Read calls, or one `cat` listing each
  absolute path.
