## Comments

The next release is planned as 0.3.2; DESCRIPTION remains at 0.3.1 until
the maintainer prepares the release. The minimum R version is 4.5.0, with
an explicit CI job to retain coverage of that minimum as oldrel advances.
README links to repository files now use absolute URLs.

## Test environments

The CI matrix is configured for R release and oldrel-1 on Linux, Windows and
macOS, plus R 4.5 on Linux. Incoming feasibility checks are disabled in CI
because the package version has not yet been bumped from the CRAN release.

Local regression testing used Ubuntu 24.04 and R 4.3.3, which is below the
new minimum and therefore does not validate the supported matrix.

## R CMD check results

The supported CI matrix and CRAN incoming checks remain to be run. A local
source-package check used a temporary copy with the R minimum lowered to
4.3 and the unavailable development-only Rd2md suggestion removed; CRAN
incoming checks were disabled because the package repositories were
unreachable. It reported 0 errors, 0 warnings and 1 note (unable to verify
the current time). This is not a release check.
The API markdown metadata was synchronized with DESCRIPTION, but the full
Rd2md documentation generation could not be run locally; verify it with
Rd2md installed before submission.

## Reverse dependencies

GitHub code search of CRAN package DESCRIPTION files found no references to
scriptexec, but the authoritative CRAN reverse-dependency database was
unreachable. Verify reverse dependencies before submission.

## Submission

The maintainer must bump the version, rerun the supported matrix and CRAN
incoming checks, investigate any notes, and verify reverse dependencies
before submitting. No release or submission has been made.
