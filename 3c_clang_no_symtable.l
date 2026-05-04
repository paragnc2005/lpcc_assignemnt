/* ============================================================
   Assignment 3c: Lexical Analyzer for Subset of C Language
   WITHOUT Symbol Table
   Tool: LEX (flex)
   Compile: flex 3c_clang_no_symtable.l && gcc lex.yy.c -lfl -o c_no_sym
   Run:     ./c_no_sym < input.c
            OR  ./c_no_sym   (then type C code, Ctrl+D to end)
   ============================================================ */

%{
#include <stdio.h>

int kw_count    = 0;
int id_count    = 0;
int int_count   = 0;
int float_count = 0;
int op_count    = 0;
int punct_count = 0;
int fmt_count   = 0;
int str_count   = 0;
%}

/* ── definitions ── */
DIGIT       [0-9]
LETTER      [a-zA-Z_]
ID          {LETTER}({LETTER}|{DIGIT})*
INT_NUM     {DIGIT}+
FLOAT_NUM   {DIGIT}+"."{DIGIT}+

KEYWORD     if|else|while|for|int|float|char|void|return|printf|scanf|include|main

ARITH_OP    "+"|"-"|"*"|"/"|"%"
LOGIC_OP    "&&"|"||"
REL_OP      "<="|">="|"=="|"!="|"<"|">"
ASSIGN_OP   "="

FMT_SPEC    "%d"|"%c"|"%s"|"%f"|"%i"|"%ld"

STRING      \"[^\"]*\"

%%

{KEYWORD}   { printf("%-20s  ->  KEYWORD\n",          yytext); kw_count++;    }
{FLOAT_NUM} { printf("%-20s  ->  FLOAT NUMBER\n",     yytext); float_count++; }
{INT_NUM}   { printf("%-20s  ->  INTEGER NUMBER\n",   yytext); int_count++;   }
{FMT_SPEC}  { printf("%-20s  ->  FORMAT SPECIFIER\n", yytext); fmt_count++;   }
{ID}        { printf("%-20s  ->  IDENTIFIER\n",       yytext); id_count++;    }

{ARITH_OP}  { printf("%-20s  ->  ARITHMETIC OPERATOR\n", yytext); op_count++; }
{LOGIC_OP}  { printf("%-20s  ->  LOGICAL OPERATOR\n",    yytext); op_count++; }
{REL_OP}    { printf("%-20s  ->  RELATIONAL OPERATOR\n", yytext); op_count++; }
{ASSIGN_OP} { printf("%-20s  ->  ASSIGNMENT OPERATOR\n", yytext); op_count++; }

{STRING}    { printf("%-20s  ->  STRING LITERAL\n",   yytext); str_count++;   }

"#"         { printf("%-20s  ->  PREPROCESSOR (#)\n", yytext); punct_count++; }
"["         { printf("%-20s  ->  LEFT BRACKET\n",     yytext); punct_count++; }
"]"         { printf("%-20s  ->  RIGHT BRACKET\n",    yytext); punct_count++; }
"("         { printf("%-20s  ->  LEFT PAREN\n",       yytext); punct_count++; }
")"         { printf("%-20s  ->  RIGHT PAREN\n",      yytext); punct_count++; }
"{"         { printf("%-20s  ->  LEFT BRACE\n",       yytext); punct_count++; }
"}"         { printf("%-20s  ->  RIGHT BRACE\n",      yytext); punct_count++; }
";"         { printf("%-20s  ->  SEMICOLON\n",        yytext); punct_count++; }
","         { printf("%-20s  ->  COMMA\n",            yytext); punct_count++; }

[ \t\n]+    { /* skip whitespace */ }
.           { printf("%-20s  ->  UNKNOWN CHARACTER\n", yytext); }

%%

int yywrap() { return 1; }

int main() {
    printf("\n=== Lexical Analyzer: C Language (No Symbol Table) ===\n");
    printf("Enter/pipe C source code (Ctrl+D to end):\n\n");

    yylex();

    printf("\n============== TOKEN SUMMARY ==============\n");
    printf("  Keywords           : %d\n", kw_count);
    printf("  Identifiers        : %d\n", id_count);
    printf("  Integer Numbers    : %d\n", int_count);
    printf("  Float Numbers      : %d\n", float_count);
    printf("  Operators          : %d\n", op_count);
    printf("  Punctuation Symbols: %d\n", punct_count);
    printf("  Format Specifiers  : %d\n", fmt_count);
    printf("  String Literals    : %d\n", str_count);
    printf("===========================================\n");
    return 0;
}
