#!/bin/sh
mkdir -p /var/volatile/log
mkdir -p /var/volatile/log/supervisor

touch /var/log/lastlog

#touch /var/log/supervisord.log
#touch /var/log/supervisor/sshd.log

exec /usr/bin/supervisord -n -c /etc/supervisor/supervisord.conf
