#!/bin/bash

total=$(awk 'END {print NR}' corpos.txt)
treino=$((total * 80 / 100))

head -n "$treino" corpos.txt > treino.txt
tail -n "+$((treino + 1))" corpos.txt > teste.txt

echo "Separacao concluida"
wc -l treino.txt teste.txt
