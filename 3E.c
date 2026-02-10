#include<stdio.h>
#include<stdlib.h>

int conta_pares(int v[],int n){
    int cont = 0;
    for(int i=0;i<n;i++)
        if(v[i]%2==0)
            cont++;
    return cont;
}

int main(){
    int numeros[4]={2,5,8};
    int n = 3;
    int pares = conta_pares(numeros, n);
    printf("Quantidade de numeros pares = %d\n",pares);
    return 0;
}