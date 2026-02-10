#include<stdio.h>
#include<stdlib.h>

int multiplica_ate_n(int v[],int n){
    int res = 1,i=0;
    while(i<n){
        res *=v[i];
        i++;
    }
    return res;
}

int main(){
    int numeros[5]={5,8,3,9};
    int n=4;

    int resultado = multiplica_ate_n(numeros,n);
    printf("A multiplicacao dos elementos e: %d \n",resultado);
}