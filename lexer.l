%{
#include <stdio.h>
#include <stdlib.h>
#include "symbol_table.h"
#include "parser.h"
#include <string.h>

extern YYSTYPE yylval;
%}

%%

"int"       { yylval.type = INT_TYPE; return INT; }
"float"     { yylval.type = FLOAT_TYPE; return FLOAT; }
"char"      { yylval.type = CHAR_TYPE; return CHAR; }
[a-zA-Z_][a-zA-Z0-9_]* { yylval.str = strdup(yytext); return ID; }
[0-9]+      { yylval.ival = atoi(yytext); return INT_NUM; }
[0-9]+\.[0-9]+ { yylval.fval = atof(yytext); return FLOAT_NUM; }
'[a-zA-Z]'  { yylval.cval = yytext[1]; return CHAR_LITERAL; }
"="         { return ASSIGN; }
";"         { return SEMICOLON; }
[ \t\n]     { /* Ignore whitespace */ }
.           { printf("Lexical error: unrecognized character '%s'\n", yytext); }

%%

int yywrap() {
    return 1;
}