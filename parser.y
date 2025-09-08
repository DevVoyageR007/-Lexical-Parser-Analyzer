%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "symbol_table.h"

extern FILE *yyin;
int yylex();
void yyerror(const char *s);
%}

%union {
    int ival;
    float fval;
    char cval;
    char* str;
    VarType type;
}

%token <str> ID
%token <ival> INT_NUM
%token <fval> FLOAT_NUM
%token <cval> CHAR_LITERAL
%token INT FLOAT CHAR
%token ASSIGN SEMICOLON

%type <type> type

%%

program:
    | program stmt
    ;

stmt:
    type ID SEMICOLON {
        if (exists($2)) {
            printf("Semantic Error: Variable '%s' already declared\n", $2);
            exit(1);
        }
        insert_symbol($2, $1);
        printf("Declared %s as %s\n", $2, 
              $1 == INT_TYPE ? "int" : 
              $1 == FLOAT_TYPE ? "float" : "char");
    }
    | ID ASSIGN INT_NUM SEMICOLON {
        VarType varType = get_type($1);
        if (varType != INT_TYPE) {
            printf("Type Error: Cannot assign int to '%s' of type %s\n", 
                  $1, varType == FLOAT_TYPE ? "float" : "char");
            exit(1);
        }
        printf("Assigned int %d to %s\n", $3, $1);
    }
    | ID ASSIGN FLOAT_NUM SEMICOLON {
        VarType varType = get_type($1);
        if (varType != FLOAT_TYPE) {
            printf("Type Error: Cannot assign float to '%s' of type %s\n", 
                  $1, varType == INT_TYPE ? "int" : "char");
            exit(1);
        }
        printf("Assigned float %.2f to %s\n", $3, $1);
    }
    | ID ASSIGN CHAR_LITERAL SEMICOLON {
        VarType varType = get_type($1);
        if (varType != CHAR_TYPE) {
            printf("Type Error: Cannot assign char to '%s' of type %s\n", 
                  $1, varType == INT_TYPE ? "int" : "float");
            exit(1);
        }
        printf("Assigned char '%c' to %s\n", $3, $1);
    }
    ;

type:
    INT     { $$ = INT_TYPE; }
    | FLOAT { $$ = FLOAT_TYPE; }
    | CHAR  { $$ = CHAR_TYPE; }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Syntax Error: %s\n", s);
}

int main(int argc, char *argv[]) {
    if (argc > 1) {
        FILE *input = fopen(argv[1], "r");
        if (!input) {
            perror("Error opening file");
            return 1;
        }
        yyin = input;
    }
    
    yyparse();
    print_symbols();
    
    if (argc > 1) fclose(yyin);
    return 0;
}