# AGENTS.md

## Project
scriptexec — Run complex native scripts with a single command, similar to system commands. Language: R, version: 0.3.2.

## Commands
- Build: `R CMD build .`
- Test: `R CMD check --as-cran <tarball>`
- Lint/format: `lintr via CI` (zero warnings)

## Rules
- No workarounds, fix root cause. Add regression tests.
- All CI green before merge; skipped job = not green. CI cancels only PR runs, ignores tags; publish never cancels.
- Changelog entry for every change; thanks only PR contributors, never issue authors.
- Badges: dynamic only, single line. No static badges.
- Generated files: edit template/source, not generated output.
- Dependencies: latest compatible; audit runtime and dev separately.
- Verify issue is real before fixing; comment fixed-in version and close fixed issues. Report before closing any PR.

## Release
NEWS.md changelog. Version bump and CRAN submission are manual maintainer steps, not done in PRs or automation: the maintainer bumps `Version` in DESCRIPTION, builds the tarball with `R CMD build .`, checks it with `R CMD check --as-cran <tarball>`, submits the tarball at https://cran.r-project.org/submit.html and confirms via the email link; after CRAN acceptance, tag and create the GitHub release with the NEWS bullets.

## Repo specifics
README generated from tools/README-template.md via tools/build.R — edit template. R >= 4.5.
