#!/bin/bash

if [ -z "$1" ]; then
  echo "Uso: ./contar_linhas.sh <diretorio>"
  exit 1
fi

if [ ! -d "$1" ]; then
  echo "Erro: diretório não encontrado."
  exit 1
fi

shopt -s nullglob
arquivos=("$1"/*.txt)

if [ ${#arquivos[@]} -eq 0 ]; then
  echo "Nenhum arquivo .txt encontrado em $1"
  exit 0
fi

for arquivo in "${arquivos[@]}"; do
  linhas=$(wc -l < "$arquivo")
  echo "$(basename "$arquivo"): $linhas linhas"
done
