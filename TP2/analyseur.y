%{
#include <stdio.h>

int yylex(void);
void yyerror(const char *msg);

extern int nb_errors;      /* lexical errors (exercice5.l) */
extern int end_of_file;

int nb_syntax_errors = 0;
%}

%locations
%error-verbose

%token IF ELSE WHILE INT FLOAT RETURN
%token ID INT_CONST REAL_CONST
%token EQ NE LT GT LE GE

/* lowest priority first */
%left '+' '-'
%left '*' '/'

%%

program
    : declarations statements return_stmt
    ;

declarations
    : declaration
    | declarations declaration
    ;

declaration
    : type var_list ';'
    ;

type
    : INT
    | FLOAT
    ;

var_list
    : ID '=' expression
    | var_list ',' ID '=' expression
    ;

statements
    : statement
    | statements statement
    ;

statement
    : assignment
    | if_stmt
    | while_stmt
    ;

assignment
    : ID '=' expression ';'
    ;

if_stmt
    : IF '(' condition ')' block
    | IF '(' condition ')' block ELSE block
    ;

while_stmt
    : WHILE '(' condition ')' block
    ;

/* a block can be empty */
block
    : '{' '}'
    | '{' statements '}'
    ;

/* exactly one comparison */
condition
    : expression comparison expression
    ;

comparison
    : EQ | NE | LT | GT | LE | GE
    ;

expression
    : expression '+' expression
    | expression '-' expression
    | expression '*' expression
    | expression '/' expression
    | '(' expression ')'
    | ID
    | INT_CONST
    | REAL_CONST
    ;

return_stmt
    : RETURN expression ';'
    ;

%%

void yyerror(const char *msg)
{
    printf("Syntax error, line %d, column %d: %s\n",
           yylloc.first_line, yylloc.first_column, msg);
    nb_syntax_errors++;
}

int main(void)
{
    int result = yyparse();

    /* if the parser stopped early, read the rest of the file
       so that all the lexical errors are still reported */
    while (!end_of_file)
        yylex();

    if (result == 0 && nb_errors == 0 && nb_syntax_errors == 0) {
        printf("Analysis successful: no lexical or syntax errors.\n");
        return 0;
    }

    printf("Lexical errors: %d, syntax errors: %d\n", nb_errors, nb_syntax_errors);
    return 1;
}
