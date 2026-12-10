#!/bin/bash

grep -oE '[[:alpha:]]+' treino.txt |
awk '{print tolower($0)}' |
sort -u |
awk '{
    palavra=$0
    gsub(/[aeiouáàâãéêíóôõúü]/,"")
    if (length($0)>0 && $0!=palavra)
        print $0 "\t" palavra
}' > abreviaturas_contracao.txt
