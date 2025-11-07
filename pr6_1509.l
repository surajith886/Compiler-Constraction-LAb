%{
#include <stdio.h>
%}

%%
.*com(\n|$)	{ printf("Line end with 'com': %s\n", yytext); }
.*\n		{ /* Ignore other lines */ }
%%

int main(void) {
    yylex();
    return 0;
}

int yywrap(void) {
    return 1;
}
