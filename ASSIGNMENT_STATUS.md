# Assignment status

## What is already in the repo
- `UrlValidator.java` contains an injected defect that rejects port 65535 by using `>= MAX_UNSIGNED_16_BIT_INT`, which makes tests such as `testIsValid` and `testValidator411` fail. 【F:commons-validator/src/main/java/org/apache/commons/validator/routines/UrlValidator.java†L462-L483】【dd13c4†L40-L81】
- Running the instrumented per-test script generates spectra files under `commons-validator/target/spectra` and the Tarantula analyzer can be executed to compute suspiciousness scores. 【F:commons-validator/run_per_test.py†L1-L114】【d4a0ff†L1-L7】
- The repository includes `submission/package_tarantula.sh`, which rebuilds a submission-ready ZIP containing `TarantulaAnalyzer.java` from the instrumented Commons Validator project. 【F:submission/README.md†L1-L18】【F:submission/package_tarantula.sh†L1-L36】

## Evidence captured so far
- Tarantula analysis now includes a GUID-to-source translation so the five most suspicious statements are tied back to their corresponding methods (e.g., `isValidAuthority` reaching the faulty port check). 【F:analysis/tarantula_results.txt†L1-L20】【F:commons-validator/src/main/java/org/apache/commons/validator/routines/UrlValidator.java†L348-L549】
- Captured the failing Maven test run in `analysis/failing-test-output.txt`; the text log serves as the required evidence while the screenshot can be regenerated locally if needed. 【F:analysis/failing-test-output.txt†L1-L40】

## Still outstanding for submission
- None; all required artifacts are present.
