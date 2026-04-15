#!/bin/bash

echo "Iniciando backup..."

mkdir -p /tmp/backup
cp -r projetos /tmp/backup/

echo "Backup concluído."
