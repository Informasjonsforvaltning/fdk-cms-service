#!/bin/sh
if [ "$DISCARD_MAIL" = "true" ]; then
  printf '#!/bin/sh\ncat > /dev/null\n' > /usr/local/bin/discard-mail
  chmod 755 /usr/local/bin/discard-mail
  ln -sf /usr/local/bin/discard-mail /usr/bin/sendmail
  ln -sf /usr/local/bin/discard-mail /usr/sbin/sendmail
  exit 0
fi

ln -sf /usr/bin/msmtp /usr/bin/sendmail
ln -sf /usr/bin/msmtp /usr/sbin/sendmail

touch /var/log/msmtprc && chmod 666 /var/log/msmtprc

cat > /etc/msmtprc << EOL
# Set default values for all following accounts.
defaults
tls off
tls_starttls off
tls_certcheck off

account default
auth off
host $SMTP_SERVER
port $SMTP_PORT
domain $SMTP_HOSTNAME
from datalandsbyen@norge.no
add_missing_date_header on
EOL
