#!/bin/bash
# In the throwaway server: a new server as docs/deployment.md, sections 1 and 3 leave it
# before server/setup.sh. Made-up values, no mail, plain HTTP on the ports 80 and 81.
# The image must be on GHCR already (the first merge to main pushes it).
set -euo pipefail
name={{PROJECT_SLUG}}
userdel -r ubuntu 2>/dev/null || true      # only the image has it
ssh-keygen -q -t ed25519 -N "" -f /root/old
install -d -m 700 /root/.ssh
install -m 600 /root/old.pub /root/.ssh/authorized_keys     # the key given to UpCloud
install -d -m 755 "/etc/$name"
umask 027
cat > "/etc/$name/env" <<'EOF'
SECRET_KEY=rehearsal-only
DEBUG=false
ALLOWED_HOSTS=localhost,127.0.0.1
CSRF_TRUSTED_ORIGINS=
SITE_ADDRESS=:80
REDIRECT_ADDRESSES=:81
ROBOTS_TAG=noindex, nofollow
POSTGRES_DB=app
POSTGRES_USER=app
POSTGRES_PASSWORD=rehearsal
DATABASE_URL=postgres://app:rehearsal@db:5432/app
DEFAULT_FROM_EMAIL=webmaster@localhost
EOF
