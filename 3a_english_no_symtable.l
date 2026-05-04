/* ============================================================
   Assignment 3a: Lexical Analyzer for Parts of Speech
   (Subset of English Language) — WITHOUT Symbol Table
   Tool: LEX (flex)
   Compile: flex 3a_english_no_symtable.l && gcc lex.yy.c -lfl -o eng_no_sym
   Run:     ./eng_no_sym
   ============================================================ */

%{
#include <stdio.h>
#include <string.h>

int noun_count = 0, pronoun_count = 0, verb_count = 0;
int adj_count  = 0, adv_count   = 0, prep_count = 0;
int conj_count = 0, interj_count = 0, unknown_count = 0;
%}

/* ── token definitions ── */
NOUN        car|house|man|state|ocean|country|city
PRONOUN     [Ss]he|[Hh]e|[Ww]e|[Tt]hey|[Ii]t
VERB        [Cc]ome|[Gg]o|[Ww]alk|[Dd]id|[Hh]ave|[Rr]ead|[Ww]rite
ADJECTIVE   [Pp]retty|[Oo]ld|[Bb]lue|[Ss]mart
ADVERB      abnormally|accidentally|actually|beautifully|bitterly|brightly|calmly
PREPOSITION [Bb]y|[Ww]ith|[Aa]bout|[Uu]ntil
CONJUNCTION [Aa]nd|[Bb]ut|[Oo]r|[Ww]hile|[Bb]ecause
INTERJECTION Oh"!"|Wow"!"|Oops"!"

%%

{NOUN}          { printf("%-20s  ->  NOUN\n",        yytext); noun_count++;   }
{PRONOUN}       { printf("%-20s  ->  PRONOUN\n",     yytext); pronoun_count++; }
{VERB}          { printf("%-20s  ->  VERB\n",        yytext); verb_count++;   }
{ADJECTIVE}     { printf("%-20s  ->  ADJECTIVE\n",   yytext); adj_count++;    }
{ADVERB}        { printf("%-20s  ->  ADVERB\n",      yytext); adv_count++;    }
{PREPOSITION}   { printf("%-20s  ->  PREPOSITION\n", yytext); prep_count++;   }
{CONJUNCTION}   { printf("%-20s  ->  CONJUNCTION\n", yytext); conj_count++;   }
{INTERJECTION}  { printf("%-20s  ->  INTERJECTION\n",yytext); interj_count++; }

[ \t\n]+        { /* skip whitespace */ }
[a-zA-Z!]+      { printf("%-20s  ->  UNKNOWN\n",     yytext); unknown_count++; }

%%

int yywrap() { return 1; }

int main() {
    printf("\n=== Lexical Analyzer: Parts of Speech (No Symbol Table) ===\n");
    printf("Enter text (Ctrl+D / Ctrl+Z to end):\n\n");

    yylex();

    printf("\n============== SUMMARY ==============\n");
    printf("  Nouns        : %d\n", noun_count);
    printf("  Pronouns     : %d\n", pronoun_count);
    printf("  Verbs        : %d\n", verb_count);
    printf("  Adjectives   : %d\n", adj_count);
    printf("  Adverbs      : %d\n", adv_count);
    printf("  Prepositions : %d\n", prep_count);
    printf("  Conjunctions : %d\n", conj_count);
    printf("  Interjections: %d\n", interj_count);
    printf("  Unknown      : %d\n", unknown_count);
    printf("=====================================\n");
    return 0;
}
