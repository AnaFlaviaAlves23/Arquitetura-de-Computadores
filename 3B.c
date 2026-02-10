#include<stdio.h>
#include<stdlib.h>

int max(int a,int b) {
    if (a > b)
        return a;
return b;
}

int main(){
    int a = 35;
    int b = 20;

    printf("Maior valor entre %d e %d = %d\n",a,b,max(a,b));

    return 0;

}
