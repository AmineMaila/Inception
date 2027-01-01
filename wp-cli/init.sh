#!/bin/sh

set -eu

if ! wp core is-installed; then
    wp core install \
        --url="$PUBLIC_URL" \
        --title="$WP_TITLE" \
        --admin_user="$WP_ADMIN_USER" \
        --admin_password="$WP_ADMIN_PASSWORD" \
        --admin_email="$WP_ADMIN_EMAIL" \
        --skip-email
fi

if ! wp user get "$WP_USER_NAME" >/dev/null 2>&1; then
    wp user create \
        "$WP_USER_NAME" \
        "$WP_USER_EMAIL" \
        --user_pass="$WP_USER_PASSWORD" \
        --role=editor
fi

echo "WordPress initialization complete."