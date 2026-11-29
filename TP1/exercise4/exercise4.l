%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void error(void)
{
    printf("Lexical error: \"%s\"\n", yytext);
}

/* max 16 characters, no "__", must start with a letter */
void check_identifier(void)
{
    if (yytext[0] == '_' || yyleng > 16 || strstr(yytext, "__") != NULL)
        error();
    else
        printf("Identifier(%s)\n", yytext);
}

/* the integer must be between -32768 and 32767 */
void check_integer(void)
{
    char *p = yytext;
    long value;

    /* skip the '(' and the spaces of a signed constant */
    while (*p == '(' || *p == ' ' || *p == '\t')
        p++;

    value = strtol(p, NULL, 10);
    if (value < -32768 || value > 32767)
        error();
    else
        printf("Integer(%s)\n", yytext);
}
%}

%option noyywrap
%x COMMENT

DIGIT    [0-9]
LETTER   [a-zA-Z]
ID       ({LETTER}|_)({LETTER}|{DIGIT}|_)*
INTEGER  {DIGIT}+
REAL     {DIGIT}+"."{DIGIT}+
SINT     "("[ \t]*[+-]{INTEGER}[ \t]*")"
SREAL    "("[ \t]*[+-]{REAL}[ \t]*")"
BADNUM   ({DIGIT}|".")({LETTER}|{DIGIT}|_|".")*

%%

"##"[^\r\n]*          { /* one line comment */ }
"/:*"                 { BEGIN(COMMENT); }
<COMMENT>"*:/"        { BEGIN(INITIAL); }
<COMMENT>.|\n         { /* ignored */ }
<COMMENT><<EOF>>      { printf("Lexical error: unclosed comment\n"); BEGIN(INITIAL); yyterminate(); }

"if"|"else"|"while"|"int"|"float"|"return"   { printf("Keyword(%s)\n", yytext); }

{ID}          { check_identifier(); }
{INTEGER}     { check_integer(); }
{SINT}        { check_integer(); }
{REAL}        { printf("Real(%s)\n", yytext); }
{SREAL}       { printf("Real(%s)\n", yytext); }
{BADNUM}      { error(); }

"=="|"!="|"<="|">="|"<"|">"   { printf("RelationalOp(%s)\n", yytext); }
"="                           { printf("AssignOp(%s)\n", yytext); }
"+"|"-"|"*"|"/"               { printf("ArithmeticOp(%s)\n", yytext); }
";"|","|"("|")"|"{"|"}"       { printf("Separator(%s)\n", yytext); }

[ \t\r\n]+    { /* ignored */ }
.             { error(); }

%%

int main(void)
{
    yylex();
    return 0;
}
