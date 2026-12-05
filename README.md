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
