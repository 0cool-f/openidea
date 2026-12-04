# openidea

Keeps the AUR package [`openidea-bin`](https://aur.archlinux.org/packages/openidea-bin) current
through the shared [aur-ci](https://github.com/0cool-f/aur-ci) workflow. The package is
co-maintained and lives only on the AUR; it repackages the prebuilt
[OpenIDEA](https://github.com/l0ng-ai/openidea) release RPMs for `x86_64` and `aarch64`.

- `ci/latest.sh` prints the latest stable upstream release once both RPMs are published.
- The build runs with `strict: true`: the depends are installed, and namcap errors or missing
  libraries fail it.

The `update` workflow runs on `workflow_dispatch` from
[aur-scheduler](https://github.com/0cool-f/aur-scheduler); a push to `main` runs it as a dry run.

Released under the AGPL-3.0-or-later license.
