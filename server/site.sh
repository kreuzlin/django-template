# shellcheck shell=bash disable=SC2034,SC1083
# What is different on this web server; server/setup.sh, server/access/access.sh and
# the scripts in server/app/ read it. Installed as /usr/local/lib/{{PROJECT_SLUG}}/site.sh.
# All variables: kreuzlin/playbook, templates/web-server/README.md.
name={{PROJECT_SLUG}}       # project, Compose project, folders and fixed command
service={{PROJECT_SLUG}}-run    # runs the containers; nobody can log in as it
second=""                   # no other key than linard's and claude's
logs=(web caddy db)         # containers whose log the fixed command shows
# Made-up addresses, to check the Caddyfile.
caddy_test=(SITE_ADDRESS=example.test REDIRECT_ADDRESSES=www.example.test ROBOTS_TAG=all)
# restore_skip="table ..."  # tables mere visits change: the restore test leaves them out
