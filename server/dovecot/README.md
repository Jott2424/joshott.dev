# Dovecot (IMAP)

`local.conf` is installed at `/etc/dovecot/local.conf`. Two default files were also edited on the server:

- `/etc/dovecot/conf.d/10-auth.conf`: commented out `!include auth-system.conf.ext` (logins use the passwd-file in `local.conf`, not the system password).
- `/etc/dovecot/conf.d/10-ssl.conf`: commented out the default `ssl_cert` / `ssl_key` lines (Dovecot reads them even when overridden and fails on the missing default certificate).

Not in git (secrets): `/etc/dovecot/users` (mail password, bcrypt) and `/etc/mail/credentials` (same hash, for smtpd), both created with `smtpctl encrypt`. `/etc/mail/secrets` holds the SMTP2GO login.

Mail is stored in `~/Maildir`. Ports: 993 (IMAP over TLS) and 587 (mail apps sending, login required); 143 is disabled.
