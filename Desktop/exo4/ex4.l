%option noyywrap
%%
2CSSI     { yymore(); }
[LQ]      {
    if (yyleng > 1)
        fprintf(yyout, "%.*s1CS", yyleng - 6, yytext);
    else
        fprintf(yyout, "%s", yytext);
}
.|\n      {
    if (yyleng > 1) yyless(yyleng - 1);
    fprintf(yyout, "%s", yytext);
}
%%
int main() {
    yyin  = fopen("in.txt", "r");
    yyout = fopen("sortie.txt", "w");
    yylex();
    fclose(yyout);
    return 0;
}
