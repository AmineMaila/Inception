#!/bin/bash

set -e

mariadb -u root -p"$MARIADB_ROOT_PASSWORD" -e "
	CREATE DATABASE IF NOT EXISTS info;
	GRANT ALL PRIVILEGES ON info.* TO '$MARIADB_USER'@'%';
" 