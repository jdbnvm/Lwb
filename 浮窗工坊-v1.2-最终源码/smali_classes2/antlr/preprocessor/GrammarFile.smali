.class public Lantlr/preprocessor/GrammarFile;
.super Ljava/lang/Object;
.source "GrammarFile.java"


# instance fields
.field protected expanded:Z

.field protected fileName:Ljava/lang/String;

.field protected grammars:Lantlr/collections/impl/IndexedVector;

.field protected headerAction:Ljava/lang/String;

.field protected options:Lantlr/collections/impl/IndexedVector;

.field protected tool:Lantlr/Tool;


# direct methods
.method public constructor <init>(Lantlr/Tool;Ljava/lang/String;)V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    const-string v0, ""

    iput-object v0, p0, Lantlr/preprocessor/GrammarFile;->headerAction:Ljava/lang/String;

    const/4 v0, 0x0

    .line 23
    iput-boolean v0, p0, Lantlr/preprocessor/GrammarFile;->expanded:Z

    .line 27
    iput-object p2, p0, Lantlr/preprocessor/GrammarFile;->fileName:Ljava/lang/String;

    .line 28
    new-instance p2, Lantlr/collections/impl/IndexedVector;

    invoke-direct {p2}, Lantlr/collections/impl/IndexedVector;-><init>()V

    iput-object p2, p0, Lantlr/preprocessor/GrammarFile;->grammars:Lantlr/collections/impl/IndexedVector;

    .line 29
    iput-object p1, p0, Lantlr/preprocessor/GrammarFile;->tool:Lantlr/Tool;

    return-void
.end method


# virtual methods
.method public addGrammar(Lantlr/preprocessor/Grammar;)V
    .locals 1

    .line 33
    iget-object p0, p0, Lantlr/preprocessor/GrammarFile;->grammars:Lantlr/collections/impl/IndexedVector;

    invoke-virtual {p1}, Lantlr/preprocessor/Grammar;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lantlr/collections/impl/IndexedVector;->appendElement(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public addHeaderAction(Ljava/lang/String;)V
    .locals 2

    .line 71
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v1, p0, Lantlr/preprocessor/GrammarFile;->headerAction:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, "line.separator"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lantlr/preprocessor/GrammarFile;->headerAction:Ljava/lang/String;

    return-void
.end method

.method public generateExpandedFile()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 37
    iget-boolean v0, p0, Lantlr/preprocessor/GrammarFile;->expanded:Z

    if-nez v0, :cond_0

    return-void

    .line 40
    :cond_0
    invoke-virtual {p0}, Lantlr/preprocessor/GrammarFile;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lantlr/preprocessor/GrammarFile;->nameForExpandedGrammarFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 43
    iget-object v1, p0, Lantlr/preprocessor/GrammarFile;->tool:Lantlr/Tool;

    invoke-virtual {v1, v0}, Lantlr/Tool;->openOutputFile(Ljava/lang/String;)Ljava/io/PrintWriter;

    move-result-object v0

    .line 44
    invoke-virtual {p0}, Lantlr/preprocessor/GrammarFile;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 45
    invoke-virtual {v0}, Ljava/io/PrintWriter;->close()V

    return-void
.end method

.method public getGrammars()Lantlr/collections/impl/IndexedVector;
    .locals 0

    .line 49
    iget-object p0, p0, Lantlr/preprocessor/GrammarFile;->grammars:Lantlr/collections/impl/IndexedVector;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 53
    iget-object p0, p0, Lantlr/preprocessor/GrammarFile;->fileName:Ljava/lang/String;

    return-object p0
.end method

.method public nameForExpandedGrammarFile(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 57
    iget-boolean v0, p0, Lantlr/preprocessor/GrammarFile;->expanded:Z

    if-eqz v0, :cond_0

    .line 59
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "expanded"

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lantlr/preprocessor/GrammarFile;->tool:Lantlr/Tool;

    invoke-virtual {p0, p1}, Lantlr/Tool;->fileMinusPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    return-object p1
.end method

.method public setExpanded(Z)V
    .locals 0

    .line 67
    iput-boolean p1, p0, Lantlr/preprocessor/GrammarFile;->expanded:Z

    return-void
.end method

.method public setOptions(Lantlr/collections/impl/IndexedVector;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lantlr/preprocessor/GrammarFile;->options:Lantlr/collections/impl/IndexedVector;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 79
    iget-object v0, p0, Lantlr/preprocessor/GrammarFile;->headerAction:Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_0

    move-object v0, v1

    .line 80
    :cond_0
    iget-object v2, p0, Lantlr/preprocessor/GrammarFile;->options:Lantlr/collections/impl/IndexedVector;

    if-eqz v2, :cond_1

    invoke-static {v2}, Lantlr/preprocessor/Hierarchy;->optionsToString(Lantlr/collections/impl/IndexedVector;)Ljava/lang/String;

    move-result-object v1

    .line 82
    :cond_1
    new-instance v2, Ljava/lang/StringBuffer;

    const/16 v3, 0x2710

    invoke-direct {v2, v3}, Ljava/lang/StringBuffer;-><init>(I)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 83
    iget-object p0, p0, Lantlr/preprocessor/GrammarFile;->grammars:Lantlr/collections/impl/IndexedVector;

    invoke-virtual {p0}, Lantlr/collections/impl/IndexedVector;->elements()Ljava/util/Enumeration;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 84
    invoke-interface {p0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lantlr/preprocessor/Grammar;

    .line 85
    invoke-virtual {v0}, Lantlr/preprocessor/Grammar;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 87
    :cond_2
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
