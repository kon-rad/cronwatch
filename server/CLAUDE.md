# Cronwatch server

## Production changes go through the release procedure

The API runs on the clean production host (`argo-prod`) as the sandboxed `cronwatch-api` systemd service behind nginx
(`api.cronwatch.xyz`). Editing files here changes nothing in production until a release.

Merge to `main`, then release that commit: `release.sh api` (see `docs/deployment.md`). The old `deploy.sh`, PM2 and
root rsync path is retired; do not recreate it.

Confirm: `curl -s https://api.cronwatch.xyz/health` returns `{"ok":true}`.
