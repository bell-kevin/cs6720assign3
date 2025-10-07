# Assignment status

## What is already in the repo
- `UrlValidator.java` contains an injected defect that rejects port 65535 by using `>= MAX_UNSIGNED_16_BIT_INT`, which makes tests such as `testIsValid` and `testValidator411` fail. 【F:commons-validator/src/main/java/org/apache/commons/validator/routines/UrlValidator.java†L462-L483】【dd13c4†L40-L81】
- Running the instrumented per-test script generates spectra files under `commons-validator/target/spectra` and the Tarantula analyzer can be executed to compute suspiciousness scores. 【F:commons-validator/run_per_test.py†L1-L114】【d4a0ff†L1-L7】

## Evidence captured so far
- Latest Tarantula output (see `analysis/tarantula_results.txt`) lists the five most suspicious logging statements in `UrlValidator.java`, all corresponding to `logCoverage` instrumentation. 【F:analysis/tarantula_results.txt†L1-L7】

## Still outstanding for submission
- The assignment requires submitting proof that at least one test fails (an image was requested). Capture and save a screenshot of the failing JUnit run. 【F:README.md†L19-L25】【dd13c4†L40-L81】
- Package the Tarantula implementation source code into a ZIP file as requested. Currently only the `.java` sources are in the repository. 【F:README.md†L23-L25】【F:commons-validator/src/main/java/org/apache/commons/validator/tools/TarantulaAnalyzer.java†L1-L204】
- When reporting the top five suspicious statements, translate the logged GUID lines into the underlying code (e.g., indicate that the suspicious `logCoverage` call is in `isValidAuthority`). This makes it clear whether the actual faulty condition on line 477 is covered. 【F:analysis/tarantula_results.txt†L1-L7】【F:commons-validator/src/main/java/org/apache/commons/validator/routines/UrlValidator.java†L436-L489】
