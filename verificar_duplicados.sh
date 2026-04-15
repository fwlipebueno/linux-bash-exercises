#!/bin/bash

if [ -z "$1" ]; then
  echo "Uso: ./verificar_duplicados.sh <diretorio>"
  exit 1
fi

if [ ! -d "$1" ]; then
  echo "Erro: diretório não encontrado."
  exit 1
fi

declare -A hashes
encontrou=0

while IFS= read -r -d '' arquivo; do
  hash=$(md5sum "$arquivo" | awk '{print $1}')

  if [[ -n "${hashes[$hash]}" ]]; then
    if [ $encontrou -eq 0 ]; then
      echo "Arquivos duplicados:"
      encontrou=1
    fi
    echo "${hashes[$hash]} e $arquivo"
  else
    hashes["$hash"]="$arquivo"
  fi
done < <(find "$1" -type f -print0)

if [ $encontrou -eq 0 ]; then
  echo "Nenhum arquivo duplicado encontrado."
fi
