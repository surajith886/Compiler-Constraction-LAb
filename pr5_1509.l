%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void decToHex(long num) {
    char hex[50];
    int i = 0;

    if (num == 0) {
        printf("0");
        return;
    }

    while (num > 0) {
        int remainder = num % 16;
        if (remainder < 10)
            hex[i] = remainder + '0';
        else
            hex[i] = remainder - 10 + 'A';
        i++;
        num /= 16;
    }

    for (int j = i - 1; j >= 0; j--)
        printf("%c", hex[j]);
}
%}

%%

[0-9]+ {
    long num = atol(yytext);
    printf("Decimal: %ld  =>  Hex: ", num);
    decToHex(num);
    printf("\n");
}

[ \t\n]+   ;  // Ignore whitespace
.          { printf("Invalid input: %s\n", yytext); }

%%

int main() {
    printf("Enter decimal numbers: ");
    yylex();
    return 0;
}

