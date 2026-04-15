#!/bin/bash

if [ -z "$1" ]; then
  echo "Uso: ./primo.sh <numero>"
  exit 1
fi

if ! [[ "$1" =~ ^[0-9]+$ ]]; then
  echo "Erro: informe um número inteiro positivo."
  exit 1
fi

n=$1

if [ "$n" -lt 2 ]; then
  echo "$n não é um número primo."
  exit 0
fi

for (( i=2; i*i<=n; i++ )); do
  if (( n % i == 0 )); then
    echo "$n não é um número primo."
    exit 0
  fi
done

echo "$n é um número primo."
