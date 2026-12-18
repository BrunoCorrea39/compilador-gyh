#include <stdio.h>
#include <stdlib.h>

int main() {
    int soma;
    int i;
    double media;
    int n;

    printf("Digite um numero:\n");
    scanf("%d", &n);
    soma = 0;
    i = 1;
    while (i<=n) {
        soma = soma+i;
        i = i+1;
    }
    media = soma/n;
    printf("Soma:\n");
    printf("%d\n", soma);
    if (soma>100) {
        printf("Resultado grande\n");
    } else {
        printf("Resultado pequeno\n");
    }

    return 0;
}

