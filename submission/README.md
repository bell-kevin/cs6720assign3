# Tarantula Analyzer Source Package

Binary artifacts are excluded from the repository, so the submission ZIP for the
Tarantula analyzer must be generated locally. A helper script,
`submission/package_tarantula.sh`, packages
`org/apache/commons/validator/tools/TarantulaAnalyzer.java` from the
instrumented Commons Validator project.

The script is written for a POSIX shell (Bash). On macOS and Linux you can run
it directly from a terminal. On Windows, use a Unix-compatible environment such
as Git Bash, Windows Subsystem for Linux (WSL), or another Bash shell; the
script will not run in the stock Command Prompt or PowerShell without such an
environment.

To build the archive for submission, run:

```sh
./submission/package_tarantula.sh
```

Pass a custom destination path if you do not want the default
`submission/tarantula-source.zip` output location:

```sh
./submission/package_tarantula.sh /tmp/tarantula-source.zip
```

If you omit the optional argument, the ZIP is created at
`submission/tarantula-source.zip` relative to the repository root. Provide an
absolute or relative path to place the archive somewhere else.
