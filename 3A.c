#include<stdio.h>
#include<stdlib.h>

int absoluto(int x) {
    if (x < 0)
        return -x;
return x;
}


int main(){
    int a = -50;
    int b = 10;

    printf("Valor absoluto de = %d e %d\n",a,absoluto(a));
    printf("Valor absoluto de = %d e %d\n",b,absoluto(b));

    return 0;
    
}