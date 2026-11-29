%{
#include <stdio.h>

int nb_words = 0;
int nb_integers = 0;
%}

%option noyywrap

%%

[a-zA-Z]+     { printf("Word(%s) length %d\n", yytext, (int)yyleng); nb_words++; }
[0-9]+        { printf("Integer(%s) length %d\n", yytext, (int)yyleng); nb_integers++; }
[ \t\r\n]+    { /* ignored */ }
.             { printf("Other character: %s\n", yytext); }

%%

int main(void)
{
    yylex();
    printf("Number of words: %d\n", nb_words);
    printf("Number of integers: %d\n", nb_integers);
    return 0;
}
