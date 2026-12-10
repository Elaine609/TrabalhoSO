#!/bin/bash

grep -oE '[[:alpha:]]+' treino.txt |
gawk '{print tolower($0)}' |
sort -u |
gawk '{
    palavras[NR]=$0
    for(i=1;i<=length($0);i++)
        cont[substr($0,1,i)]++
}
END {
    for(j=1;j<=NR;j++){
        p=palavras[j]
        for(i=1;i<length(p);i++){
            a=substr(p,1,i)
            if(cont[a]==1){
                print a "\t" p
                break
            }
        }
    }
}' > abreviaturas_truncagem.txt
