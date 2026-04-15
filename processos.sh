#!/bin/bash

echo "Listando processos em execução..."
ps aux

echo
echo "O comando top será aberto agora neste terminal."
echo "Em outro terminal, pegue o PID com:"
echo "ps aux | grep '[t]op'"
echo
echo "Depois finalize com:"
echo "kill <PID>"
echo

top

echo
echo "Processo top finalizado."
