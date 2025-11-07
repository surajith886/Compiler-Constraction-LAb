%{
#include "y.tab.h"
#include <stdio.h>
#include <stdlib.h>
%}

%%
[0-9]+(\.[0-9]+)?     { yylval.dval = atof(yytext); return NUMBER; }
[ \t]                 ;     /* Ignore whitespace */
\n                    { return '\n'; }

"+"                   { return '+'; }
"-"                   { return '-'; }
"*"                   { return '*'; }
"/"                   { return '/'; }
"^"                   { return '^'; }
"("                   { return '('; }
")"                   { return ')'; }

.                     { printf("Unknown character: %s\n", yytext); }

%%
int yywrap() { return 1; }
                            
