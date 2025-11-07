%{
#include <stdio.h>
#include <stdlib.h>
#include <math.h>

/* Function prototypes */
void yyerror(const char *s);
int yylex(void);
%}

/* -----------------------------
   Define YYSTYPE as double
------------------------------*/
%union {
    double dval;
}

/* Tokens and types */
%token <dval> NUMBER
%type  <dval> expr

/* Operator precedence and associativity */
%left '+' '-'
%left '*' '/'
%right '^'
%left UMINUS

%%

/* Grammar rules */

input:
      /* empty */
    | input line
    ;

line:
      '\n'
    | expr '\n'      { printf("= %.8g\n", $1); }
    | error '\n'     { printf("Error in expression. Try again.\n"); yyerrok; }
    ;

expr:
      NUMBER                 { $$ = $1; }
    | expr '+' expr          { $$ = $1 + $3; }
    | expr '-' expr          { $$ = $1 - $3; }
    | expr '*' expr          { $$ = $1 * $3; }
    | expr '/' expr          {
                                if ($3 == 0)
                                    yyerror("Division by zero");
                                else
                                    $$ = $1 / $3;
                             }
    | expr '^' expr          { $$ = pow($1, $3); }
    | '(' expr ')'           { $$ = $2; }
    | '-' expr %prec UMINUS  { $$ = -$2; }
    ;

%%

/* -----------------------------
   Error handler
------------------------------*/
void yyerror(const char *s) {
    fprintf(stderr, "Error: %s\n", s);
}

/* -----------------------------
   Main function
------------------------------*/
int main() {
    printf("=====================================\n");
    printf(" Desk Calculator with Error Recovery \n");
    printf("=====================================\n");
    printf("Enter expressions (Ctrl+D to exit)\n\n");
    yyparse();
    return 0;
}

