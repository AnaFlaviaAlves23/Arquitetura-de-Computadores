#include<stdio.h>
#include<stdlib.h>

int valida_primeiro(int v[]){
    if(v[0]>10)
        return 1;
    return 0;
}

int main(){
    int numeros[4]={34,6,23,68};
    if(valida_primeiro(numeros))
        printf("O primeiro elemento e maior que 10\n");
    else
        printf("O primeiro elemento nao e maior que 10\n");
    return 0;
}