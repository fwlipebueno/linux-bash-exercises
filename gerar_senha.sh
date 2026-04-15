#!/bin/bash

if [ -z "$1" ]; then
  echo "Uso: ./gerar_senha.sh <quantidade>"
  exit 1
fi

if ! [[ "$1" =~ ^[0-9]+$ ]]; then
  echo "Erro: informe uma quantidade numérica."
  exit 1
fi

gerar_senha() {
  while true; do
    letra=$(tr -dc 'A-Za-z' < /dev/urandom | head -c 1)
    numero=$(tr -dc '0-9' < /dev/urandom | head -c 1)
    simbolo=$(tr -dc '=@#\$%&_+*!-' < /dev/urandom | head -c 1)
    resto=$(tr -dc 'A-Za-z0-9=@#\$%&_+*!-' < /dev/urandom | head -c 9)

    senha=$(printf "%s%s%s%s" "$letra" "$numero" "$simbolo" "$resto" | fold -w1 | shuf | tr -d '\n')

    if [ ${#senha} -eq 12 ]; then
      echo "$senha"
      return
    fi
  done
}

for (( i=1; i<=$1; i++ )); do
  echo "Senha $i: $(gerar_senha)"
done
