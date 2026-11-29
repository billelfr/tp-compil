# Lab Sheet 2: Flex + Bison

- `exercice5.l`: the lexer of TP1, it now returns tokens instead of printing them
- `analyseur.y`: the grammar
- `programme_correct.txt`: test program of the sheet
- `tests/`: other tests

## Compile and run

    bison -d analyseur.y
    flex exercice5.l
    gcc lex.yy.c analyseur.tab.c -o analyseur.exe
    ./analyseur.exe < programme_correct.txt

On Windows: `analyseur.exe < programme_correct.txt`.

The sheet adds `-lfl -ly` to the gcc command. We don't need them because we use
`%option noyywrap` and we wrote our own `main` and `yyerror`
(on macOS `-lfl` does not even exist).

## Notes

- `*` and `/` have priority over `+` and `-`, all are left associative (`%left`).
- Comparisons are only in the `condition` rule, so there is exactly one comparison.
- There is no dangling else problem because braces are mandatory.
- The parser stops at the first syntax error. Lexical errors are all reported.
- The position of a syntax error is the token where Bison noticed it. For a missing
  `;` this is the beginning of the next line.

## Tests

| File | Expected result |
|---|---|
| empty_blocks_ok.txt | accepted |
| missing_semicolon.txt | syntax error |
| late_declaration.txt | syntax error |
| missing_braces.txt | syntax error |
| missing_return.txt | syntax error |
| return_in_block.txt | syntax error |
| two_comparisons.txt | syntax error |
| lexical_error.txt | lexical error |
| unclosed_comment.txt | lexical error |
