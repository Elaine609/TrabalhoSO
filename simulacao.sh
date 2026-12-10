#!/bin/bash

for metodo in contracao truncagem metodo3
do
    echo "Metodo: $metodo"
    gawk '
NR==FNR {
    abrev[$2]=$1
    next
}
{
    original+=length($0)
    texto=$0
    while(match(texto,/[[:alpha:]]+/)) {
        palavra=tolower(substr(texto,RSTART,RLENGTH))
if(palavra in abrev) {
            poupados+=length(palavra)-length(abrev[palavra])
            substituidas++
        }
        texto=substr(texto,RSTART+RLENGTH)
    }
}
END {
    print "Caracteres originais:", original
    print "Caracteres finais:", original-poupados
    print "Caracteres poupados:", poupados
    print "Palavras substituidas:", substituidas
    print "Reducao (%):", poupados*100/original
}
' abreviaturas_$metodo.txt teste.txt
done
