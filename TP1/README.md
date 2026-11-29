# Lab Sheet 1: Flex

## Compile and run

Go to the exercise folder (change the number for each exercise):

    flex exercise1.l
    gcc lex.yy.c -o lexer
    ./lexer < test.txt

On Windows use `lexer.exe < test.txt`.

## Exercise 1

**1. Lexical units of the test (category, length)**

| Line | Units |
|---|---|
| 1 | bonjour (Word, 7), 123 (Integer, 3), compilation (Word, 11) |
| 2 | 45 (Integer, 2) |
| 3 | abc (Word, 3), 123 (Integer, 3) |
| 4 | 8988 (Integer, 4), ISILA (Word, 5), 2026 (Integer, 4) |
| 5 | G (Word, 1), 3 (Integer, 1), G (Word, 1), 4 (Integer, 1) |

`abc123` is split in two because no rule accepts letters and digits together.
Flex takes the longest match: `[a-zA-Z]+` matches `abc` and stops at `1`,
then `[0-9]+` matches `123`. Same idea for `8988ISILA2026`: `8988`, `ISILA`, `2026`.

**2. Counting:** done with `nb_words` and `nb_integers` (result: 6 words, 7 integers).

## Exercise 2

The rule `BADNUM` catches wrong numbers like `12.`, `.75` and `12.5.6`.
The identifier length, the `__` and the integer range are checked in C.

## Exercise 3

**1. if, ifelse, integer**

- `if` matches both the keyword rule and the identifier rule with the same length,
  so the first rule wins: it is a keyword.
- `ifelse` and `integer`: the identifier rule gives a longer match than `if` or `int`,
  so they are identifiers (longest match).

**2. == / = and a - 8 / a (-8)**

- `==` is one relational operator, `=` is the assignment operator.
- `a - 8` gives Identifier, ArithmeticOp, Integer (3 tokens).
- `a (-8)` gives Identifier, Integer (2 tokens), because `(-8)` is one constant.

Recognizing all the tokens is not enough: `a (-8)` has only valid tokens but it is
not a valid statement. This is checked by syntax analysis.

## Exercise 4

1. The empty comment, the multiline comment and the comment between two tokens
   are ignored and the other tokens are still displayed (`test.txt`).
2. `test_unclosed.txt` shows the error, `test_eof.txt` ends with a `##` comment
   without a newline and gives no error.
3. For `##...`, the comment rule matches at least 2 characters, while a rule for a
   single `#` matches only 1. Flex always takes the longest match.

## Exercise 5

Test files: `test.txt`, `test_positions.txt` (error at the beginning of a line,
at the end of a line and after a tab) and `program_correct.txt` (0 errors).
A tab counts as one column.

1. `test.txt` gives: `@` (line 1, column 16), `#` (line 3, column 12),
   `nom__prix` (line 7, column 5), `32768` (line 7, column 17).
2. The tokens after each error are still recognized.
3. `int x = 10` and `int x = 10;` are both lexically correct. The lexer only checks
   each token alone, it does not know the order of tokens. A missing `;` is a syntax error.
