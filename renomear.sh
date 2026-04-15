#!/bin/bash

if [ -z "$1" ]; then
  echo "Uso: ./renomear.sh <diretorio>"
  exit 1
fi

if [ ! -d "$1" ]; then
  echo "Erro: diretório não encontrado."
  exit 1
fi

shopt -s nullglob
arquivos=("$1"/*.jpg)

if [ ${#arquivos[@]} -eq 0 ]; then
  echo "Nenhum arquivo .jpg encontrado em $1"
  exit 0
fi

for arquivo in "${arquivos[@]}"; do
  novo="${arquivo%.jpg}_backup.jpg"
  echo "Renomeando $(basename "$arquivo") para $(basename "$novo")"
  mv -- "$arquivo" "$novo"
done
