#!/bin/bash

grep -oE '[[:alpha:]]+' treino.txt |
gawk '{print tolower($0)}' |
sort -u |
gawk '{
    n=length($0)
    if (n>3) {
        meio=substr($0,2,n-2)
        gsub(/[aeiouáàâãéêíóôõúü]/,"",meio)
        abr=substr($0,1,1) meio substr($0,n,1)
        if (length(abr)<n)
            print abr "\t" $0
    }
}' > abreviaturas_metodo3.txt
