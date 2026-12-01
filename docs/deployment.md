# Cronwatch deployment

Web (`cronwatch.xyz`) and API (`api.cronwatch.xyz`) run on the clean production host `argo-prod` as two separate
sandboxed systemd services with their own Unix users: `cronwatch-web` (loopback 3010) and `cronwatch-api` (loopback 8080),
both behind nginx. The production host never builds and never pulls from git.

## Release

From the Argo vault on a Mac with the `argo-prod` SSH alias (the scripts live in `.agents/skills/cronwatch-release/`):

    release.sh api [<git-ref>]
    release.sh web [<git-ref>] [--check-path /blog/<slug>]

The default ref is `origin/main`. One run builds that exact commit, gates on `npm audit` (no high or critical),
server tests and a clean build, ships a checksummed tarball, and `cronwatch-release` on the host switches the
`current` symlink, restarts the service, health-checks real URLs, and rolls back by itself if any check fails.

## Runtime config

- Web has none. The artifact is public-safe.
- API reads `/etc/cronwatch-api/env` (root:cronwatch-api 0640), installed with `install_api_env.sh`. Never in git or an artifact.
- The server binds `127.0.0.1` unless `HOST` is set.

Old PM2, `rsync --delete` and root SSH deploy scripts are retired.
