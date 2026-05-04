/* ============================================================
   Assignment 3d: Lexical Analyzer for Subset of C Language
   WITH Symbol Table
   Tool: LEX (flex)
   Compile: flex 3d_clang_with_symtable.l && gcc lex.yy.c -lfl -o c_sym
   Run:     ./c_sym < input.c
            OR  ./c_sym   (then type C code, Ctrl+D to end)
   ============================================================ */

%{
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

/* ─────────────────────────────────────────
   Symbol Table Implementation
   ───────────────────────────────────────── */
#define MAX_SYM  300
#define MAX_LEX   64
#define MAX_TYPE  30

typedef struct {
    char lexeme[MAX_LEX];
    char token_type[MAX_TYPE];
    int  line_no;
} SymbolEntry;

SymbolEntry sym_table[MAX_SYM];
int sym_count = 0;
int line_no   = 1;

/* Lookup: returns index if found, -1 otherwise */
int lookup(const char *lex) {
    for (int i = 0; i < sym_count; i++)
        if (strcmp(sym_table[i].lexeme, lex) == 0)
            return i;
    return -1;
}

/* Insert (skip duplicates) */
void insert(const char *lex, const char *type) {
    if (lookup(lex) != -1) return;          /* already present */
    if (sym_count >= MAX_SYM) {
        fprintf(stderr, "ERROR: Symbol table overflow!\n");
        return;
    }
    strncpy(sym_table[sym_count].lexeme,     lex,  MAX_LEX  - 1);
    strncpy(sym_table[sym_count].token_type, type, MAX_TYPE - 1);
    sym_table[sym_count].line_no = line_no;
    sym_count++;
}

void print_symbol_table() {
    printf("\n╔══════════════════════════════════════════════════════════════╗\n");
    printf("║                  SYMBOL TABLE (C Language)                   ║\n");
    printf("╠══════╦═══════════════════════╦══════════════════════╦════════╣\n");
    printf("║  #   ║  Lexeme               ║  Token Type          ║  Line  ║\n");
    printf("╠══════╬═══════════════════════╬══════════════════════╬════════╣\n");
    for (int i = 0; i < sym_count; i++)
        printf("║ %4d ║ %-21s ║ %-20s ║ %6d ║\n",
               i+1, sym_table[i].lexeme,
                    sym_table[i].token_type,
                    sym_table[i].line_no);
    printf("╚══════╩═══════════════════════╩══════════════════════╩════════╝\n");
    printf("  Total entries: %d\n", sym_count);
}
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

\n              { line_no++; }

{KEYWORD}   {
    printf("Token: %-20s  Type: KEYWORD\n", yytext);
    insert(yytext, "KEYWORD");
}

{FLOAT_NUM} {
    printf("Token: %-20s  Type: FLOAT\n", yytext);
    insert(yytext, "FLOAT NUMBER");
}

{INT_NUM}   {
    printf("Token: %-20s  Type: INTEGER\n", yytext);
    insert(yytext, "INTEGER NUMBER");
}

{FMT_SPEC}  {
    printf("Token: %-20s  Type: FORMAT SPECIFIER\n", yytext);
    insert(yytext, "FORMAT SPECIFIER");
}

{ID}        {
    printf("Token: %-20s  Type: IDENTIFIER\n", yytext);
    insert(yytext, "IDENTIFIER");
}

{ARITH_OP}  {
    printf("Token: %-20s  Type: ARITHMETIC OP\n", yytext);
    insert(yytext, "ARITHMETIC OP");
}

{LOGIC_OP}  {
    printf("Token: %-20s  Type: LOGICAL OP\n", yytext);
    insert(yytext, "LOGICAL OP");
}

{REL_OP}    {
    printf("Token: %-20s  Type: RELATIONAL OP\n", yytext);
    insert(yytext, "RELATIONAL OP");
}

{ASSIGN_OP} {
    printf("Token: %-20s  Type: ASSIGNMENT OP\n", yytext);
    insert(yytext, "ASSIGNMENT OP");
}

{STRING}    {
    printf("Token: %-20s  Type: STRING LITERAL\n", yytext);
    insert(yytext, "STRING LITERAL");
}

"#"  { printf("Token: #                     Type: PREPROCESSOR\n");   insert("#",  "PREPROCESSOR");    }
"["  { printf("Token: [                     Type: LEFT BRACKET\n");   insert("[",  "LEFT BRACKET");    }
"]"  { printf("Token: ]                     Type: RIGHT BRACKET\n");  insert("]",  "RIGHT BRACKET");   }
"("  { printf("Token: (                     Type: LEFT PAREN\n");     insert("(",  "LEFT PAREN");      }
")"  { printf("Token: )                     Type: RIGHT PAREN\n");    insert(")",  "RIGHT PAREN");     }
"{"  { printf("Token: {                     Type: LEFT BRACE\n");     insert("{",  "LEFT BRACE");      }
"}"  { printf("Token: }                     Type: RIGHT BRACE\n");    insert("}",  "RIGHT BRACE");     }
";"  { printf("Token: ;                     Type: SEMICOLON\n");      insert(";",  "SEMICOLON");       }
","  { printf("Token: ,                     Type: COMMA\n");          insert(",",  "COMMA");           }

[ \t]+  { /* skip spaces/tabs */ }
.       { printf("Token: %-20s  Type: UNKNOWN\n", yytext); }

%%

int yywrap() { return 1; }

int main() {
    printf("\n=== Lexical Analyzer: C Language (WITH Symbol Table) ===\n");
    printf("Enter/pipe C source code (Ctrl+D to end):\n\n");

    yylex();

    print_symbol_table();
    return 0;
}
