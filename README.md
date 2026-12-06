# joshott.dev

My personal site and blog, self-hosted on an OpenBSD server, following [Derek Sivers' Tech Independence](https://sive.rs/ti) guide.

## Layout

- `htdocs/`: the website, plain HTML and CSS
  - `blog/`: one HTML file per post, listed in `blog/index.html`
  - `template.html`: starting point for new posts (not deployed)
- `server/`: copies of the server's config files (`httpd.conf`, `acme-client.conf`, `pf.conf`, renewal cron line)
- `deploy.sh`: uploads `htdocs/` to the server with rsync

## Writing a post

1. Copy `htdocs/template.html` to `htdocs/blog/post-name.html`
2. Write it, then add a line at the top of the list in `htdocs/blog/index.html`
3. Run `./deploy.sh`
4. Commit and push

## Monitoring

- `node_exporter` runs on the VPS, listening only on `127.0.0.1:9100`
  (`rcctl set node_exporter flags --web.listen-address=127.0.0.1:9100`).
- TrueNAS reaches it over an SSH tunnel as user `metrics`, whose key is restricted to
  `restrict,port-forwarding,permitopen="127.0.0.1:9100"` (no shell, no other ports).
- Server logs are copied to `/home/logpull/logs` by `server/logpull-sync` and pulled by a
  TrueNAS Rsync Task as user `logpull` (key restricted to read-only `rrsync`).
- The homelab side (tunnel + Prometheus, Grafana) lives in the
  [selfhosted](https://github.com/Jott2424/selfhosted) repo: `prometheus/` and `grafana/`.
