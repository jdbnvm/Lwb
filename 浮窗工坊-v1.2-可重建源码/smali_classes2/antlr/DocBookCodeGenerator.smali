.class public Lantlr/DocBookCodeGenerator;
.super Lantlr/CodeGenerator;
.source "DocBookCodeGenerator.java"


# instance fields
.field protected doingLexRules:Z

.field protected firstElementInAlt:Z

.field protected prevAltElem:Lantlr/AlternativeElement;

.field protected syntacticPredLevel:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 39
    invoke-direct {p0}, Lantlr/CodeGenerator;-><init>()V

    const/4 v0, 0x0

    .line 25
    iput v0, p0, Lantlr/DocBookCodeGenerator;->syntacticPredLevel:I

    .line 28
    iput-boolean v0, p0, Lantlr/DocBookCodeGenerator;->doingLexRules:Z

    const/4 v0, 0x0

    .line 32
    iput-object v0, p0, Lantlr/DocBookCodeGenerator;->prevAltElem:Lantlr/AlternativeElement;

    .line 40
    new-instance v0, Lantlr/JavaCharFormatter;

    invoke-direct {v0}, Lantlr/JavaCharFormatter;-><init>()V

    iput-object v0, p0, Lantlr/DocBookCodeGenerator;->charFormatter:Lantlr/CharFormatter;

    return-void
.end method

.method static HTMLEncode(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 48
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 50
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_5

    .line 51
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x26

    if-ne v3, v4, :cond_0

    .line 53
    const-string v3, "&amp;"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    :cond_0
    const/16 v4, 0x22

    if-ne v3, v4, :cond_1

    .line 55
    const-string v3, "&quot;"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    :cond_1
    const/16 v4, 0x27

    if-ne v3, v4, :cond_2

    .line 57
    const-string v3, "&#039;"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    :cond_2
    const/16 v4, 0x3c

    if-ne v3, v4, :cond_3

    .line 59
    const-string v3, "&lt;"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    :cond_3
    const/16 v4, 0x3e

    if-ne v3, v4, :cond_4

    .line 61
    const-string v3, "&gt;"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 63
    :cond_4
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 65
    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static QuoteForId(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 73
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 75
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 76
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x5f

    if-ne v3, v4, :cond_0

    .line 78
    const-string v3, "."

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 80
    :cond_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 82
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public gen()V
    .locals 3

    .line 89
    :try_start_0
    iget-object v0, p0, Lantlr/DocBookCodeGenerator;->behavior:Lantlr/DefineGrammarSymbols;

    iget-object v0, v0, Lantlr/DefineGrammarSymbols;->grammars:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->elements()Ljava/util/Enumeration;

    move-result-object v0

    .line 90
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 91
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lantlr/Grammar;

    .line 98
    invoke-virtual {v1, p0}, Lantlr/Grammar;->setCodeGenerator(Lantlr/CodeGenerator;)V

    .line 101
    invoke-virtual {v1}, Lantlr/Grammar;->generate()V

    .line 103
    iget-object v1, p0, Lantlr/DocBookCodeGenerator;->antlrTool:Lantlr/Tool;

    invoke-virtual {v1}, Lantlr/Tool;->hasError()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 104
    iget-object v1, p0, Lantlr/DocBookCodeGenerator;->antlrTool:Lantlr/Tool;

    const-string v2, "Exiting due to errors."

    invoke-virtual {v1, v2}, Lantlr/Tool;->fatalError(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_1
    return-void

    :catch_0
    move-exception v0

    .line 111
    iget-object p0, p0, Lantlr/DocBookCodeGenerator;->antlrTool:Lantlr/Tool;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lantlr/Tool;->reportException(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

.method public gen(Lantlr/ActionElement;)V
    .locals 0

    return-void
.end method

.method public gen(Lantlr/AlternativeBlock;)V
    .locals 1

    .line 126
    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lantlr/DocBookCodeGenerator;->genGenericBlock(Lantlr/AlternativeBlock;Ljava/lang/String;)V

    return-void
.end method

.method public gen(Lantlr/BlockEndElement;)V
    .locals 0

    return-void
.end method

.method public gen(Lantlr/CharLiteralElement;)V
    .locals 1

    .line 142
    iget-boolean v0, p1, Lantlr/CharLiteralElement;->not:Z

    if-eqz v0, :cond_0

    .line 143
    const-string v0, "~"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->_print(Ljava/lang/String;)V

    .line 145
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iget-object p1, p1, Lantlr/CharLiteralElement;->atomText:Ljava/lang/String;

    invoke-static {p1}, Lantlr/DocBookCodeGenerator;->HTMLEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->_print(Ljava/lang/String;)V

    return-void
.end method

.method public gen(Lantlr/CharRangeElement;)V
    .locals 2

    .line 152
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v1, p1, Lantlr/CharRangeElement;->beginText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ".."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object p1, p1, Lantlr/CharRangeElement;->endText:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->print(Ljava/lang/String;)V

    return-void
.end method

.method public gen(Lantlr/LexerGrammar;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 157
    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->setGrammar(Lantlr/Grammar;)V

    .line 158
    iget-object p1, p0, Lantlr/DocBookCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "Generating "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v1}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ".sgml"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lantlr/Tool;->reportProgress(Ljava/lang/String;)V

    .line 159
    iget-object p1, p0, Lantlr/DocBookCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v2, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v2}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lantlr/Tool;->openOutputFile(Ljava/lang/String;)Ljava/io/PrintWriter;

    move-result-object p1

    iput-object p1, p0, Lantlr/DocBookCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    const/4 p1, 0x0

    .line 161
    iput p1, p0, Lantlr/DocBookCodeGenerator;->tabs:I

    const/4 v0, 0x1

    .line 162
    iput-boolean v0, p0, Lantlr/DocBookCodeGenerator;->doingLexRules:Z

    .line 165
    invoke-virtual {p0}, Lantlr/DocBookCodeGenerator;->genHeader()V

    .line 172
    const-string v0, ""

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 175
    iget-object v0, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v0, v0, Lantlr/Grammar;->comment:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 176
    iget-object v0, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v0, v0, Lantlr/Grammar;->comment:Ljava/lang/String;

    invoke-static {v0}, Lantlr/DocBookCodeGenerator;->HTMLEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->_println(Ljava/lang/String;)V

    .line 179
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "<para>Definition of lexer "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v1}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ", which is a subclass of "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v1, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v1}, Lantlr/Grammar;->getSuperClass()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ".</para>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 212
    invoke-virtual {p0}, Lantlr/DocBookCodeGenerator;->genNextToken()V

    .line 216
    iget-object v0, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v0, v0, Lantlr/Grammar;->rules:Lantlr/collections/impl/Vector;

    invoke-virtual {v0}, Lantlr/collections/impl/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v0

    .line 217
    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 218
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lantlr/RuleSymbol;

    .line 219
    iget-object v2, v1, Lantlr/RuleSymbol;->id:Ljava/lang/String;

    const-string v3, "mnextToken"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 220
    invoke-virtual {p0, v1}, Lantlr/DocBookCodeGenerator;->genRule(Lantlr/RuleSymbol;)V

    goto :goto_0

    .line 225
    :cond_2
    iget-object v0, p0, Lantlr/DocBookCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    invoke-virtual {v0}, Ljava/io/PrintWriter;->close()V

    const/4 v0, 0x0

    .line 226
    iput-object v0, p0, Lantlr/DocBookCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    .line 227
    iput-boolean p1, p0, Lantlr/DocBookCodeGenerator;->doingLexRules:Z

    return-void
.end method

.method public gen(Lantlr/OneOrMoreBlock;)V
    .locals 1

    .line 234
    const-string v0, "+"

    invoke-virtual {p0, p1, v0}, Lantlr/DocBookCodeGenerator;->genGenericBlock(Lantlr/AlternativeBlock;Ljava/lang/String;)V

    return-void
.end method

.method public gen(Lantlr/ParserGrammar;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 239
    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->setGrammar(Lantlr/Grammar;)V

    .line 241
    iget-object p1, p0, Lantlr/DocBookCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "Generating "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v1}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ".sgml"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lantlr/Tool;->reportProgress(Ljava/lang/String;)V

    .line 242
    iget-object p1, p0, Lantlr/DocBookCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v2, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v2}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lantlr/Tool;->openOutputFile(Ljava/lang/String;)Ljava/io/PrintWriter;

    move-result-object p1

    iput-object p1, p0, Lantlr/DocBookCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    const/4 p1, 0x0

    .line 244
    iput p1, p0, Lantlr/DocBookCodeGenerator;->tabs:I

    .line 247
    invoke-virtual {p0}, Lantlr/DocBookCodeGenerator;->genHeader()V

    .line 250
    const-string p1, ""

    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 253
    iget-object v0, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v0, v0, Lantlr/Grammar;->comment:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 254
    iget-object v0, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v0, v0, Lantlr/Grammar;->comment:Ljava/lang/String;

    invoke-static {v0}, Lantlr/DocBookCodeGenerator;->HTMLEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->_println(Ljava/lang/String;)V

    .line 257
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "<para>Definition of parser "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v1}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ", which is a subclass of "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v1, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v1}, Lantlr/Grammar;->getSuperClass()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ".</para>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 260
    iget-object v0, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v0, v0, Lantlr/Grammar;->rules:Lantlr/collections/impl/Vector;

    invoke-virtual {v0}, Lantlr/collections/impl/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v0

    .line 261
    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 262
    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 264
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lantlr/GrammarSymbol;

    .line 266
    instance-of v2, v1, Lantlr/RuleSymbol;

    if-eqz v2, :cond_1

    .line 267
    check-cast v1, Lantlr/RuleSymbol;

    invoke-virtual {p0, v1}, Lantlr/DocBookCodeGenerator;->genRule(Lantlr/RuleSymbol;)V

    goto :goto_0

    .line 270
    :cond_2
    iget v0, p0, Lantlr/DocBookCodeGenerator;->tabs:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lantlr/DocBookCodeGenerator;->tabs:I

    .line 271
    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 273
    invoke-virtual {p0}, Lantlr/DocBookCodeGenerator;->genTail()V

    .line 276
    iget-object p1, p0, Lantlr/DocBookCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    invoke-virtual {p1}, Ljava/io/PrintWriter;->close()V

    const/4 p1, 0x0

    .line 277
    iput-object p1, p0, Lantlr/DocBookCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    return-void
.end method

.method public gen(Lantlr/RuleRefElement;)V
    .locals 2

    .line 284
    iget-object v0, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v1, p1, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lantlr/Grammar;->getSymbol(Ljava/lang/String;)Lantlr/GrammarSymbol;

    move-result-object v0

    check-cast v0, Lantlr/RuleSymbol;

    .line 287
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "<link linkend=\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    invoke-static {v1}, Lantlr/DocBookCodeGenerator;->QuoteForId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, "\">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->_print(Ljava/lang/String;)V

    .line 288
    iget-object p1, p1, Lantlr/RuleRefElement;->targetRule:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->_print(Ljava/lang/String;)V

    .line 289
    const-string p1, "</link>"

    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->_print(Ljava/lang/String;)V

    .line 294
    const-string p1, " "

    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->_print(Ljava/lang/String;)V

    return-void
.end method

.method public gen(Lantlr/StringLiteralElement;)V
    .locals 1

    .line 301
    iget-boolean v0, p1, Lantlr/StringLiteralElement;->not:Z

    if-eqz v0, :cond_0

    .line 302
    const-string v0, "~"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->_print(Ljava/lang/String;)V

    .line 304
    :cond_0
    iget-object p1, p1, Lantlr/StringLiteralElement;->atomText:Ljava/lang/String;

    invoke-static {p1}, Lantlr/DocBookCodeGenerator;->HTMLEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->_print(Ljava/lang/String;)V

    .line 305
    const-string p1, " "

    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->_print(Ljava/lang/String;)V

    return-void
.end method

.method public gen(Lantlr/TokenRangeElement;)V
    .locals 2

    .line 312
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v1, p1, Lantlr/TokenRangeElement;->beginText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ".."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object p1, p1, Lantlr/TokenRangeElement;->endText:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->print(Ljava/lang/String;)V

    return-void
.end method

.method public gen(Lantlr/TokenRefElement;)V
    .locals 1

    .line 319
    iget-boolean v0, p1, Lantlr/TokenRefElement;->not:Z

    if-eqz v0, :cond_0

    .line 320
    const-string v0, "~"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->_print(Ljava/lang/String;)V

    .line 322
    :cond_0
    iget-object p1, p1, Lantlr/TokenRefElement;->atomText:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->_print(Ljava/lang/String;)V

    .line 323
    const-string p1, " "

    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->_print(Ljava/lang/String;)V

    return-void
.end method

.method public gen(Lantlr/TreeElement;)V
    .locals 1

    .line 327
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->print(Ljava/lang/String;)V

    return-void
.end method

.method public gen(Lantlr/TreeWalkerGrammar;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 332
    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->setGrammar(Lantlr/Grammar;)V

    .line 334
    iget-object p1, p0, Lantlr/DocBookCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "Generating "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v1}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ".sgml"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lantlr/Tool;->reportProgress(Ljava/lang/String;)V

    .line 335
    iget-object p1, p0, Lantlr/DocBookCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v2, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v2}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lantlr/Tool;->openOutputFile(Ljava/lang/String;)Ljava/io/PrintWriter;

    move-result-object p1

    iput-object p1, p0, Lantlr/DocBookCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    const/4 p1, 0x0

    .line 338
    iput p1, p0, Lantlr/DocBookCodeGenerator;->tabs:I

    .line 341
    invoke-virtual {p0}, Lantlr/DocBookCodeGenerator;->genHeader()V

    .line 344
    const-string p1, ""

    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 353
    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 356
    iget-object v0, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v0, v0, Lantlr/Grammar;->comment:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 357
    iget-object v0, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v0, v0, Lantlr/Grammar;->comment:Ljava/lang/String;

    invoke-static {v0}, Lantlr/DocBookCodeGenerator;->HTMLEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->_println(Ljava/lang/String;)V

    .line 360
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "<para>Definition of tree parser "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v1}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ", which is a subclass of "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget-object v1, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v1}, Lantlr/Grammar;->getSuperClass()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ".</para>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 372
    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 374
    iget v0, p0, Lantlr/DocBookCodeGenerator;->tabs:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lantlr/DocBookCodeGenerator;->tabs:I

    .line 377
    iget-object v0, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v0, v0, Lantlr/Grammar;->rules:Lantlr/collections/impl/Vector;

    invoke-virtual {v0}, Lantlr/collections/impl/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v0

    .line 378
    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 379
    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 381
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lantlr/GrammarSymbol;

    .line 383
    instance-of v2, v1, Lantlr/RuleSymbol;

    if-eqz v2, :cond_1

    .line 384
    check-cast v1, Lantlr/RuleSymbol;

    invoke-virtual {p0, v1}, Lantlr/DocBookCodeGenerator;->genRule(Lantlr/RuleSymbol;)V

    goto :goto_0

    .line 387
    :cond_2
    iget v0, p0, Lantlr/DocBookCodeGenerator;->tabs:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lantlr/DocBookCodeGenerator;->tabs:I

    .line 388
    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 395
    iget-object p1, p0, Lantlr/DocBookCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    invoke-virtual {p1}, Ljava/io/PrintWriter;->close()V

    const/4 p1, 0x0

    .line 396
    iput-object p1, p0, Lantlr/DocBookCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    return-void
.end method

.method public gen(Lantlr/WildcardElement;)V
    .locals 0

    .line 406
    const-string p1, ". "

    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->_print(Ljava/lang/String;)V

    return-void
.end method

.method public gen(Lantlr/ZeroOrMoreBlock;)V
    .locals 1

    .line 413
    const-string v0, "*"

    invoke-virtual {p0, p1, v0}, Lantlr/DocBookCodeGenerator;->genGenericBlock(Lantlr/AlternativeBlock;Ljava/lang/String;)V

    return-void
.end method

.method protected genAlt(Lantlr/Alternative;)V
    .locals 1

    .line 417
    invoke-virtual {p1}, Lantlr/Alternative;->getTreeSpecifier()Lantlr/Token;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 418
    invoke-virtual {p1}, Lantlr/Alternative;->getTreeSpecifier()Lantlr/Token;

    move-result-object v0

    invoke-virtual {v0}, Lantlr/Token;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->_print(Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    .line 420
    iput-object v0, p0, Lantlr/DocBookCodeGenerator;->prevAltElem:Lantlr/AlternativeElement;

    .line 421
    iget-object p1, p1, Lantlr/Alternative;->head:Lantlr/AlternativeElement;

    .line 422
    :goto_0
    instance-of v0, p1, Lantlr/BlockEndElement;

    if-nez v0, :cond_1

    .line 424
    invoke-virtual {p1}, Lantlr/AlternativeElement;->generate()V

    const/4 v0, 0x0

    .line 425
    iput-boolean v0, p0, Lantlr/DocBookCodeGenerator;->firstElementInAlt:Z

    .line 426
    iput-object p1, p0, Lantlr/DocBookCodeGenerator;->prevAltElem:Lantlr/AlternativeElement;

    .line 423
    iget-object p1, p1, Lantlr/AlternativeElement;->next:Lantlr/AlternativeElement;

    goto :goto_0

    :cond_1
    return-void
.end method

.method public genCommonBlock(Lantlr/AlternativeBlock;)V
    .locals 5

    .line 447
    iget-object v0, p1, Lantlr/AlternativeBlock;->alternatives:Lantlr/collections/impl/Vector;

    invoke-virtual {v0}, Lantlr/collections/impl/Vector;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 448
    const-string v0, "<itemizedlist mark=\"none\">"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    .line 449
    :goto_0
    iget-object v2, p1, Lantlr/AlternativeBlock;->alternatives:Lantlr/collections/impl/Vector;

    invoke-virtual {v2}, Lantlr/collections/impl/Vector;->size()I

    move-result v2

    if-ge v0, v2, :cond_4

    .line 450
    invoke-virtual {p1, v0}, Lantlr/AlternativeBlock;->getAlternativeAt(I)Lantlr/Alternative;

    move-result-object v2

    .line 451
    iget-object v3, v2, Lantlr/Alternative;->head:Lantlr/AlternativeElement;

    .line 453
    iget-object v3, p1, Lantlr/AlternativeBlock;->alternatives:Lantlr/collections/impl/Vector;

    invoke-virtual {v3}, Lantlr/collections/impl/Vector;->size()I

    move-result v3

    if-le v3, v1, :cond_1

    .line 454
    const-string v3, "<listitem><para>"

    invoke-virtual {p0, v3}, Lantlr/DocBookCodeGenerator;->print(Ljava/lang/String;)V

    :cond_1
    if-lez v0, :cond_2

    .line 457
    iget-object v3, p1, Lantlr/AlternativeBlock;->alternatives:Lantlr/collections/impl/Vector;

    invoke-virtual {v3}, Lantlr/collections/impl/Vector;->size()I

    move-result v3

    if-le v3, v1, :cond_2

    .line 458
    const-string v3, "| "

    invoke-virtual {p0, v3}, Lantlr/DocBookCodeGenerator;->_print(Ljava/lang/String;)V

    .line 463
    :cond_2
    iget-boolean v3, p0, Lantlr/DocBookCodeGenerator;->firstElementInAlt:Z

    .line 464
    iput-boolean v1, p0, Lantlr/DocBookCodeGenerator;->firstElementInAlt:Z

    .line 465
    iget v4, p0, Lantlr/DocBookCodeGenerator;->tabs:I

    add-int/2addr v4, v1

    iput v4, p0, Lantlr/DocBookCodeGenerator;->tabs:I

    .line 467
    invoke-virtual {p0, v2}, Lantlr/DocBookCodeGenerator;->genAlt(Lantlr/Alternative;)V

    .line 468
    iget v2, p0, Lantlr/DocBookCodeGenerator;->tabs:I

    sub-int/2addr v2, v1

    iput v2, p0, Lantlr/DocBookCodeGenerator;->tabs:I

    .line 469
    iput-boolean v3, p0, Lantlr/DocBookCodeGenerator;->firstElementInAlt:Z

    .line 470
    iget-object v2, p1, Lantlr/AlternativeBlock;->alternatives:Lantlr/collections/impl/Vector;

    invoke-virtual {v2}, Lantlr/collections/impl/Vector;->size()I

    move-result v2

    if-le v2, v1, :cond_3

    .line 471
    const-string v2, "</para></listitem>"

    invoke-virtual {p0, v2}, Lantlr/DocBookCodeGenerator;->_println(Ljava/lang/String;)V

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 473
    :cond_4
    iget-object p1, p1, Lantlr/AlternativeBlock;->alternatives:Lantlr/collections/impl/Vector;

    invoke-virtual {p1}, Lantlr/collections/impl/Vector;->size()I

    move-result p1

    if-le p1, v1, :cond_5

    .line 474
    const-string p1, "</itemizedlist>"

    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method public genFollowSetForRuleBlock(Lantlr/RuleBlock;)V
    .locals 2

    .line 482
    iget-object v0, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v0, v0, Lantlr/Grammar;->theLLkAnalyzer:Lantlr/LLkGrammarAnalyzer;

    iget-object p1, p1, Lantlr/RuleBlock;->endNode:Lantlr/RuleEndElement;

    const/4 v1, 0x1

    invoke-interface {v0, v1, p1}, Lantlr/LLkGrammarAnalyzer;->FOLLOW(ILantlr/RuleEndElement;)Lantlr/Lookahead;

    move-result-object p1

    .line 483
    iget-object v0, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    iget v0, v0, Lantlr/Grammar;->maxk:I

    invoke-virtual {p0, v0, v1, p1}, Lantlr/DocBookCodeGenerator;->printSet(IILantlr/Lookahead;)V

    return-void
.end method

.method protected genGenericBlock(Lantlr/AlternativeBlock;Ljava/lang/String;)V
    .locals 5

    .line 487
    iget-object v0, p1, Lantlr/AlternativeBlock;->alternatives:Lantlr/collections/impl/Vector;

    invoke-virtual {v0}, Lantlr/collections/impl/Vector;->size()I

    move-result v0

    const-string v1, ""

    const/4 v2, 0x1

    if-le v0, v2, :cond_1

    .line 489
    invoke-virtual {p0, v1}, Lantlr/DocBookCodeGenerator;->_println(Ljava/lang/String;)V

    .line 490
    iget-boolean v0, p0, Lantlr/DocBookCodeGenerator;->firstElementInAlt:Z

    const-string v3, "("

    if-nez v0, :cond_0

    .line 496
    invoke-virtual {p0, v3}, Lantlr/DocBookCodeGenerator;->_println(Ljava/lang/String;)V

    goto :goto_0

    .line 506
    :cond_0
    invoke-virtual {p0, v3}, Lantlr/DocBookCodeGenerator;->_print(Ljava/lang/String;)V

    goto :goto_0

    .line 510
    :cond_1
    const-string v0, "( "

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->_print(Ljava/lang/String;)V

    .line 514
    :goto_0
    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->genCommonBlock(Lantlr/AlternativeBlock;)V

    .line 515
    iget-object v0, p1, Lantlr/AlternativeBlock;->alternatives:Lantlr/collections/impl/Vector;

    invoke-virtual {v0}, Lantlr/collections/impl/Vector;->size()I

    move-result v0

    const-string v3, " "

    const-string v4, ")"

    if-le v0, v2, :cond_3

    .line 516
    invoke-virtual {p0, v1}, Lantlr/DocBookCodeGenerator;->_println(Ljava/lang/String;)V

    .line 517
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v4}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lantlr/DocBookCodeGenerator;->print(Ljava/lang/String;)V

    .line 519
    iget-object p1, p1, Lantlr/AlternativeBlock;->next:Lantlr/AlternativeElement;

    instance-of p1, p1, Lantlr/BlockEndElement;

    if-nez p1, :cond_2

    .line 520
    invoke-virtual {p0, v1}, Lantlr/DocBookCodeGenerator;->_println(Ljava/lang/String;)V

    .line 521
    invoke-virtual {p0, v1}, Lantlr/DocBookCodeGenerator;->print(Ljava/lang/String;)V

    :cond_2
    return-void

    .line 525
    :cond_3
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1, v4}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->_print(Ljava/lang/String;)V

    return-void
.end method

.method protected genHeader()V
    .locals 2

    .line 531
    const-string v0, "<?xml version=\"1.0\" standalone=\"no\"?>"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 532
    const-string v0, "<!DOCTYPE book PUBLIC \"-//OASIS//DTD DocBook V3.1//EN\">"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 533
    const-string v0, "<book lang=\"en\">"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 534
    const-string v0, "<bookinfo>"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 535
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "<title>Grammar "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v1}, Lantlr/Grammar;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, "</title>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 536
    const-string v0, "  <author>"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 537
    const-string v0, "    <firstname></firstname>"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 538
    const-string v0, "    <othername></othername>"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 539
    const-string v0, "    <surname></surname>"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 540
    const-string v0, "    <affiliation>"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 541
    const-string v0, "     <address>"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 542
    const-string v0, "     <email></email>"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 543
    const-string v0, "     </address>"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 544
    const-string v0, "    </affiliation>"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 545
    const-string v0, "  </author>"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 546
    const-string v0, "  <othercredit>"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 547
    const-string v0, "    <contrib>"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 548
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "    Generated by <ulink url=\"http://www.ANTLR.org/\">ANTLR</ulink>"

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lantlr/DocBookCodeGenerator;->antlrTool:Lantlr/Tool;

    sget-object v1, Lantlr/Tool;->version:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 549
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "    from "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lantlr/DocBookCodeGenerator;->antlrTool:Lantlr/Tool;

    iget-object v1, v1, Lantlr/Tool;->grammarFile:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 550
    const-string v0, "    </contrib>"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 551
    const-string v0, "  </othercredit>"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 552
    const-string v0, "  <pubdate></pubdate>"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 553
    const-string v0, "  <abstract>"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 554
    const-string v0, "  <para>"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 555
    const-string v0, "  </para>"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 556
    const-string v0, "  </abstract>"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 557
    const-string v0, "</bookinfo>"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 558
    const-string v0, "<chapter>"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 559
    const-string v0, "<title></title>"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    return-void
.end method

.method protected genLookaheadSetForAlt(Lantlr/Alternative;)V
    .locals 3

    .line 564
    iget-boolean v0, p0, Lantlr/DocBookCodeGenerator;->doingLexRules:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p1, Lantlr/Alternative;->cache:[Lantlr/Lookahead;

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lantlr/Lookahead;->containsEpsilon()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 565
    const-string p1, "MATCHES ALL"

    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    return-void

    .line 568
    :cond_0
    iget v0, p1, Lantlr/Alternative;->lookaheadDepth:I

    const v2, 0x7fffffff

    if-ne v0, v2, :cond_1

    .line 572
    iget-object v0, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    iget v0, v0, Lantlr/Grammar;->maxk:I

    :cond_1
    :goto_0
    if-gt v1, v0, :cond_2

    .line 575
    iget-object v2, p1, Lantlr/Alternative;->cache:[Lantlr/Lookahead;

    aget-object v2, v2, v1

    .line 576
    invoke-virtual {p0, v0, v1, v2}, Lantlr/DocBookCodeGenerator;->printSet(IILantlr/Lookahead;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public genLookaheadSetForBlock(Lantlr/AlternativeBlock;)V
    .locals 5

    const/4 v0, 0x0

    move v1, v0

    .line 587
    :goto_0
    iget-object v2, p1, Lantlr/AlternativeBlock;->alternatives:Lantlr/collections/impl/Vector;

    invoke-virtual {v2}, Lantlr/collections/impl/Vector;->size()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 588
    invoke-virtual {p1, v0}, Lantlr/AlternativeBlock;->getAlternativeAt(I)Lantlr/Alternative;

    move-result-object v2

    .line 589
    iget v3, v2, Lantlr/Alternative;->lookaheadDepth:I

    const v4, 0x7fffffff

    if-ne v3, v4, :cond_0

    .line 590
    iget-object v0, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    iget v1, v0, Lantlr/Grammar;->maxk:I

    goto :goto_1

    .line 593
    :cond_0
    iget v3, v2, Lantlr/Alternative;->lookaheadDepth:I

    if-ge v1, v3, :cond_1

    .line 594
    iget v1, v2, Lantlr/Alternative;->lookaheadDepth:I

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    const/4 v0, 0x1

    :goto_2
    if-gt v0, v1, :cond_3

    .line 599
    iget-object v2, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v2, v2, Lantlr/Grammar;->theLLkAnalyzer:Lantlr/LLkGrammarAnalyzer;

    invoke-interface {v2, v0, p1}, Lantlr/LLkGrammarAnalyzer;->look(ILantlr/AlternativeBlock;)Lantlr/Lookahead;

    move-result-object v2

    .line 600
    invoke-virtual {p0, v1, v0, v2}, Lantlr/DocBookCodeGenerator;->printSet(IILantlr/Lookahead;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_3
    return-void
.end method

.method public genNextToken()V
    .locals 3

    .line 609
    const-string v0, ""

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 610
    const-string v0, "/** Lexer nextToken rule:"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 611
    const-string v0, " *  The lexer nextToken rule is synthesized from all of the user-defined"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 612
    const-string v0, " *  lexer rules.  It logically consists of one big alternative block with"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 613
    const-string v0, " *  each user-defined rule being an alternative."

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 614
    const-string v0, " */"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 618
    iget-object v0, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v1, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v1, v1, Lantlr/Grammar;->rules:Lantlr/collections/impl/Vector;

    const-string v2, "nextToken"

    invoke-static {v0, v1, v2}, Lantlr/MakeGrammar;->createNextTokenRule(Lantlr/Grammar;Lantlr/collections/impl/Vector;Ljava/lang/String;)Lantlr/RuleBlock;

    move-result-object v0

    .line 621
    new-instance v1, Lantlr/RuleSymbol;

    const-string v2, "mnextToken"

    invoke-direct {v1, v2}, Lantlr/RuleSymbol;-><init>(Ljava/lang/String;)V

    .line 622
    invoke-virtual {v1}, Lantlr/RuleSymbol;->setDefined()V

    .line 623
    invoke-virtual {v1, v0}, Lantlr/RuleSymbol;->setBlock(Lantlr/RuleBlock;)V

    .line 624
    const-string v2, "private"

    iput-object v2, v1, Lantlr/RuleSymbol;->access:Ljava/lang/String;

    .line 625
    iget-object v2, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    invoke-virtual {v2, v1}, Lantlr/Grammar;->define(Lantlr/RuleSymbol;)V

    .line 638
    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->genCommonBlock(Lantlr/AlternativeBlock;)V

    return-void
.end method

.method public genRule(Lantlr/RuleSymbol;)V
    .locals 5

    if-eqz p1, :cond_2

    .line 645
    invoke-virtual {p1}, Lantlr/RuleSymbol;->isDefined()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 646
    const-string v0, ""

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 648
    iget-object v1, p1, Lantlr/RuleSymbol;->access:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const-string v2, "<para>"

    if-eqz v1, :cond_0

    .line 649
    iget-object v1, p1, Lantlr/RuleSymbol;->access:Ljava/lang/String;

    const-string v3, "public"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 650
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v3, p1, Lantlr/RuleSymbol;->access:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v3, " </para>"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lantlr/DocBookCodeGenerator;->_print(Ljava/lang/String;)V

    .line 654
    :cond_0
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v3, "<section id=\""

    invoke-direct {v1, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lantlr/DocBookCodeGenerator;->QuoteForId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v3, "\">"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 655
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v3, "<title>"

    invoke-direct {v1, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v3, "</title>"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 656
    iget-object v1, p1, Lantlr/RuleSymbol;->comment:Ljava/lang/String;

    const-string v3, "</para>"

    if-eqz v1, :cond_1

    .line 657
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v4, p1, Lantlr/RuleSymbol;->comment:Ljava/lang/String;

    invoke-static {v4}, Lantlr/DocBookCodeGenerator;->HTMLEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lantlr/DocBookCodeGenerator;->_println(Ljava/lang/String;)V

    .line 659
    :cond_1
    invoke-virtual {p0, v2}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 662
    invoke-virtual {p1}, Lantlr/RuleSymbol;->getBlock()Lantlr/RuleBlock;

    move-result-object v1

    .line 674
    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->_println(Ljava/lang/String;)V

    .line 675
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v4, ":\t"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lantlr/DocBookCodeGenerator;->print(Ljava/lang/String;)V

    .line 676
    iget v2, p0, Lantlr/DocBookCodeGenerator;->tabs:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lantlr/DocBookCodeGenerator;->tabs:I

    .line 682
    invoke-virtual {p0, v1}, Lantlr/DocBookCodeGenerator;->genCommonBlock(Lantlr/AlternativeBlock;)V

    .line 684
    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->_println(Ljava/lang/String;)V

    .line 686
    iget v0, p0, Lantlr/DocBookCodeGenerator;->tabs:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lantlr/DocBookCodeGenerator;->tabs:I

    .line 687
    invoke-virtual {p0, v3}, Lantlr/DocBookCodeGenerator;->_println(Ljava/lang/String;)V

    .line 688
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "</section><!-- section \""

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lantlr/RuleSymbol;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, "\" -->"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->_println(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method protected genSynPred(Lantlr/SynPredBlock;)V
    .locals 0

    return-void
.end method

.method public genTail()V
    .locals 1

    .line 700
    const-string v0, "</chapter>"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 701
    const-string v0, "</book>"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    return-void
.end method

.method protected genTokenTypes(Lantlr/TokenManager;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 707
    iget-object v0, p0, Lantlr/DocBookCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "Generating "

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lantlr/TokenManager;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    sget-object v2, Lantlr/DocBookCodeGenerator;->TokenTypesFileSuffix:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    sget-object v2, Lantlr/DocBookCodeGenerator;->TokenTypesFileExt:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lantlr/Tool;->reportProgress(Ljava/lang/String;)V

    .line 708
    iget-object v0, p0, Lantlr/DocBookCodeGenerator;->antlrTool:Lantlr/Tool;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-interface {p1}, Lantlr/TokenManager;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    sget-object v2, Lantlr/DocBookCodeGenerator;->TokenTypesFileSuffix:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    sget-object v2, Lantlr/DocBookCodeGenerator;->TokenTypesFileExt:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lantlr/Tool;->openOutputFile(Ljava/lang/String;)Ljava/io/PrintWriter;

    move-result-object v0

    iput-object v0, p0, Lantlr/DocBookCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    const/4 v0, 0x0

    .line 710
    iput v0, p0, Lantlr/DocBookCodeGenerator;->tabs:I

    .line 713
    invoke-virtual {p0}, Lantlr/DocBookCodeGenerator;->genHeader()V

    .line 717
    const-string v0, ""

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 718
    const-string v0, "*** Tokens used by the parser"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 719
    const-string v0, "This is a list of the token numeric values and the corresponding"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 720
    const-string v0, "token identifiers.  Some tokens are literals, and because of that"

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 721
    const-string v0, "they have no identifiers.  Literals are double-quoted."

    invoke-virtual {p0, v0}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 722
    iget v0, p0, Lantlr/DocBookCodeGenerator;->tabs:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lantlr/DocBookCodeGenerator;->tabs:I

    .line 725
    invoke-interface {p1}, Lantlr/TokenManager;->getVocabulary()Lantlr/collections/impl/Vector;

    move-result-object p1

    const/4 v0, 0x4

    .line 726
    :goto_0
    invoke-virtual {p1}, Lantlr/collections/impl/Vector;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 727
    invoke-virtual {p1, v0}, Lantlr/collections/impl/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 729
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, " = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 734
    :cond_1
    iget p1, p0, Lantlr/DocBookCodeGenerator;->tabs:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lantlr/DocBookCodeGenerator;->tabs:I

    .line 735
    const-string p1, "*** End of tokens used by the parser"

    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->println(Ljava/lang/String;)V

    .line 738
    iget-object p1, p0, Lantlr/DocBookCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    invoke-virtual {p1}, Ljava/io/PrintWriter;->close()V

    const/4 p1, 0x0

    .line 739
    iput-object p1, p0, Lantlr/DocBookCodeGenerator;->currentOutput:Ljava/io/PrintWriter;

    return-void
.end method

.method public getASTCreateString(Lantlr/GrammarAtom;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getASTCreateString(Lantlr/collections/impl/Vector;)Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public mapTreeId(Ljava/lang/String;Lantlr/ActionTransInfo;)Ljava/lang/String;
    .locals 0

    return-object p1
.end method

.method public printSet(IILantlr/Lookahead;)V
    .locals 6

    .line 782
    iget-object p3, p3, Lantlr/Lookahead;->fset:Lantlr/collections/impl/BitSet;

    invoke-virtual {p3}, Lantlr/collections/impl/BitSet;->toArray()[I

    move-result-object p3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    .line 785
    new-instance p1, Ljava/lang/StringBuffer;

    const-string v1, "k=="

    invoke-direct {p1, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string p2, ": {"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->print(Ljava/lang/String;)V

    goto :goto_0

    .line 788
    :cond_0
    const-string p1, "{ "

    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->print(Ljava/lang/String;)V

    .line 790
    :goto_0
    array-length p1, p3

    const-string p2, ""

    const/4 v1, 0x5

    if-le p1, v1, :cond_1

    .line 791
    invoke-virtual {p0, p2}, Lantlr/DocBookCodeGenerator;->_println(Ljava/lang/String;)V

    .line 792
    iget p1, p0, Lantlr/DocBookCodeGenerator;->tabs:I

    add-int/2addr p1, v0

    iput p1, p0, Lantlr/DocBookCodeGenerator;->tabs:I

    .line 793
    invoke-virtual {p0, p2}, Lantlr/DocBookCodeGenerator;->print(Ljava/lang/String;)V

    :cond_1
    const/4 p1, 0x0

    move v2, p1

    move v3, v2

    .line 797
    :goto_1
    array-length v4, p3

    if-ge v2, v4, :cond_5

    add-int/2addr v3, v0

    if-le v3, v1, :cond_2

    .line 800
    invoke-virtual {p0, p2}, Lantlr/DocBookCodeGenerator;->_println(Ljava/lang/String;)V

    .line 801
    invoke-virtual {p0, p2}, Lantlr/DocBookCodeGenerator;->print(Ljava/lang/String;)V

    move v3, p1

    .line 804
    :cond_2
    iget-boolean v4, p0, Lantlr/DocBookCodeGenerator;->doingLexRules:Z

    if-eqz v4, :cond_3

    .line 805
    iget-object v4, p0, Lantlr/DocBookCodeGenerator;->charFormatter:Lantlr/CharFormatter;

    aget v5, p3, v2

    invoke-interface {v4, v5}, Lantlr/CharFormatter;->literalChar(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lantlr/DocBookCodeGenerator;->_print(Ljava/lang/String;)V

    goto :goto_2

    .line 808
    :cond_3
    iget-object v4, p0, Lantlr/DocBookCodeGenerator;->grammar:Lantlr/Grammar;

    iget-object v4, v4, Lantlr/Grammar;->tokenManager:Lantlr/TokenManager;

    invoke-interface {v4}, Lantlr/TokenManager;->getVocabulary()Lantlr/collections/impl/Vector;

    move-result-object v4

    aget v5, p3, v2

    invoke-virtual {v4, v5}, Lantlr/collections/impl/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {p0, v4}, Lantlr/DocBookCodeGenerator;->_print(Ljava/lang/String;)V

    .line 810
    :goto_2
    array-length v4, p3

    sub-int/2addr v4, v0

    if-eq v2, v4, :cond_4

    .line 811
    const-string v4, ", "

    invoke-virtual {p0, v4}, Lantlr/DocBookCodeGenerator;->_print(Ljava/lang/String;)V

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 815
    :cond_5
    array-length p1, p3

    if-le p1, v1, :cond_6

    .line 816
    invoke-virtual {p0, p2}, Lantlr/DocBookCodeGenerator;->_println(Ljava/lang/String;)V

    .line 817
    iget p1, p0, Lantlr/DocBookCodeGenerator;->tabs:I

    sub-int/2addr p1, v0

    iput p1, p0, Lantlr/DocBookCodeGenerator;->tabs:I

    .line 818
    invoke-virtual {p0, p2}, Lantlr/DocBookCodeGenerator;->print(Ljava/lang/String;)V

    .line 820
    :cond_6
    const-string p1, " }"

    invoke-virtual {p0, p1}, Lantlr/DocBookCodeGenerator;->_println(Ljava/lang/String;)V

    return-void
.end method

.method protected processActionForSpecialSymbols(Ljava/lang/String;ILantlr/RuleBlock;Lantlr/ActionTransInfo;)Ljava/lang/String;
    .locals 0

    return-object p1
.end method
