# Tarantula Analyzer Source Package

Binary artifacts are excluded from the repository, so the submission ZIP for the
Tarantula analyzer must be generated locally. A helper script,
`submission/package_tarantula.sh`, packages
`org/apache/commons/validator/tools/TarantulaAnalyzer.java` from the
instrumented Commons Validator project.

To build the archive for submission, run:

```sh
./submission/package_tarantula.sh
```

Pass a custom destination path if you do not want the default
`submission/tarantula-source.zip` output location:

```sh
./submission/package_tarantula.sh /tmp/tarantula-source.zip
```
