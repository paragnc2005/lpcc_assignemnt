/* ============================================================
   Assignment 3b: Lexical Analyzer for Parts of Speech
   (Subset of English Language) — WITH Symbol Table
   Tool: LEX (flex)
   Compile: flex 3b_english_with_symtable.l && gcc lex.yy.c -lfl -o eng_sym
   Run:     ./eng_sym
   ============================================================ */

%{
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

/* ── Symbol Table ── */
#define MAX_SYMBOLS 200
#define MAX_LEN     50

typedef struct {
    char lexeme[MAX_LEN];
    char pos[20];       /* part of speech */
    int  line;
} Symbol;

Symbol symtable[MAX_SYMBOLS];
int    sym_count = 0;
int    line_no   = 1;

/* Insert a new entry (skip duplicates) */
void insert_symbol(const char *lexeme, const char *pos) {
    for (int i = 0; i < sym_count; i++)
        if (strcmp(symtable[i].lexeme, lexeme) == 0) return; /* duplicate */
    if (sym_count >= MAX_SYMBOLS) { fprintf(stderr,"Symbol table full!\n"); return; }
    strncpy(symtable[sym_count].lexeme, lexeme, MAX_LEN - 1);
    strncpy(symtable[sym_count].pos,    pos,    19);
    symtable[sym_count].line = line_no;
    sym_count++;
}

void print_symbol_table() {
    printf("\n╔══════════════════════════════════════════════════════╗\n");
    printf("║              SYMBOL TABLE                            ║\n");
    printf("╠══════╦══════════════════════╦═══════════════╦════════╣\n");
    printf("║  #   ║  Lexeme              ║  Part of Spch ║  Line  ║\n");
    printf("╠══════╬══════════════════════╬═══════════════╬════════╣\n");
    for (int i = 0; i < sym_count; i++)
        printf("║ %4d ║ %-20s ║ %-13s ║ %6d ║\n",
               i+1, symtable[i].lexeme, symtable[i].pos, symtable[i].line);
    printf("╚══════╩══════════════════════╩═══════════════╩════════╝\n");
}
%}

NOUN        car|house|man|state|ocean|country|city
PRONOUN     [Ss]he|[Hh]e|[Ww]e|[Tt]hey|[Ii]t
VERB        [Cc]ome|[Gg]o|[Ww]alk|[Dd]id|[Hh]ave|[Rr]ead|[Ww]rite
ADJECTIVE   [Pp]retty|[Oo]ld|[Bb]lue|[Ss]mart
ADVERB      abnormally|accidentally|actually|beautifully|bitterly|brightly|calmly
PREPOSITION [Bb]y|[Ww]ith|[Aa]bout|[Uu]ntil
CONJUNCTION [Aa]nd|[Bb]ut|[Oo]r|[Ww]hile|[Bb]ecause
INTERJECTION Oh"!"|Wow"!"|Oops"!"

%%

\n              { line_no++; }

{NOUN}          { printf("Token: %-20s POS: NOUN\n",         yytext);
                  insert_symbol(yytext, "NOUN"); }

{PRONOUN}       { printf("Token: %-20s POS: PRONOUN\n",      yytext);
                  insert_symbol(yytext, "PRONOUN"); }

{VERB}          { printf("Token: %-20s POS: VERB\n",         yytext);
                  insert_symbol(yytext, "VERB"); }

{ADJECTIVE}     { printf("Token: %-20s POS: ADJECTIVE\n",    yytext);
                  insert_symbol(yytext, "ADJECTIVE"); }

{ADVERB}        { printf("Token: %-20s POS: ADVERB\n",       yytext);
                  insert_symbol(yytext, "ADVERB"); }

{PREPOSITION}   { printf("Token: %-20s POS: PREPOSITION\n",  yytext);
                  insert_symbol(yytext, "PREPOSITION"); }

{CONJUNCTION}   { printf("Token: %-20s POS: CONJUNCTION\n",  yytext);
                  insert_symbol(yytext, "CONJUNCTION"); }

{INTERJECTION}  { printf("Token: %-20s POS: INTERJECTION\n", yytext);
                  insert_symbol(yytext, "INTERJECTION"); }

[ \t]+          { /* skip spaces/tabs */ }
[a-zA-Z!]+      { printf("Token: %-20s POS: UNKNOWN\n",      yytext);
                  insert_symbol(yytext, "UNKNOWN"); }

%%

int yywrap() { return 1; }

int main() {
    printf("\n=== Lexical Analyzer: Parts of Speech (WITH Symbol Table) ===\n");
    printf("Enter text (Ctrl+D / Ctrl+Z to end):\n\n");

    yylex();

    print_symbol_table();
    printf("\nTotal unique tokens in symbol table: %d\n", sym_count);
    return 0;
}
