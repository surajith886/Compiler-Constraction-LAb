%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int yylex();
void yyerror(const char *s);
%}

/* Define yylval as a union */
%union {
    char *str;
}

/* Tokens that carry string values */
%token <str> ID NUM
/* Tokens without values */
%token FOR LPAREN RPAREN SEMI ASSIGN LT GT PLUS MINUS

%type <str> EXPR ASSIGNMENT CONDITION INCREMENT RELOP

%%
program : FOR_LOOP
        ;

FOR_LOOP : FOR LPAREN ASSIGNMENT SEMI CONDITION SEMI INCREMENT RPAREN
          {
            printf("✅ Valid FOR loop syntax detected.\n");
          }
        ;

ASSIGNMENT : ID ASSIGN EXPR
            ;

CONDITION : EXPR RELOP EXPR
           ;

INCREMENT : ID ASSIGN ID PLUS NUM
          | ID ASSIGN ID MINUS NUM
          ;

EXPR : ID
     | NUM
     ;

RELOP : LT   { $$ = strdup("<"); }
      | GT   { $$ = strdup(">"); }
      ;
%%

void yyerror(const char *s) {
    printf("❌ Error: %s\n", s);
}

int main() {
    printf("Enter a FOR loop:\n");
    yyparse();
    return 0;
}

