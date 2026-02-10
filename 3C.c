#include<stdio.h>
#include<stdlib.h>

int diferenca_pos(int a,int b){
    if(a>b)
        return a-b;
    else
        return b-a;
}

int main(){
    int a = 80;
    int b = 50;

    printf("DiferenCa positiva entre %d e %d = %d\n", a, b, diferenca_pos(a, b));

    return 0;

}
