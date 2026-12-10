.class public Lantlr/PrintWriterWithSMAP;
.super Ljava/io/PrintWriter;
.source "PrintWriterWithSMAP.java"


# instance fields
.field private anythingWrittenSinceMapping:Z

.field private currentOutputLine:I

.field private currentSourceLine:I

.field private lastPrintCharacterWasCR:Z

.field private mapLines:Z

.field private mapSingleSourceLine:Z

.field private sourceMap:Ljava/util/Map;


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 1

    .line 28
    invoke-direct {p0, p1}, Ljava/io/PrintWriter;-><init>(Ljava/io/OutputStream;)V

    const/4 p1, 0x1

    .line 18
    iput p1, p0, Lantlr/PrintWriterWithSMAP;->currentOutputLine:I

    const/4 p1, 0x0

    .line 19
    iput p1, p0, Lantlr/PrintWriterWithSMAP;->currentSourceLine:I

    .line 20
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lantlr/PrintWriterWithSMAP;->sourceMap:Ljava/util/Map;

    .line 22
    iput-boolean p1, p0, Lantlr/PrintWriterWithSMAP;->lastPrintCharacterWasCR:Z

    .line 23
    iput-boolean p1, p0, Lantlr/PrintWriterWithSMAP;->mapLines:Z

    .line 24
    iput-boolean p1, p0, Lantlr/PrintWriterWithSMAP;->mapSingleSourceLine:Z

    .line 25
    iput-boolean p1, p0, Lantlr/PrintWriterWithSMAP;->anythingWrittenSinceMapping:Z

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;Z)V
    .locals 0

    .line 31
    invoke-direct {p0, p1, p2}, Ljava/io/PrintWriter;-><init>(Ljava/io/OutputStream;Z)V

    const/4 p1, 0x1

    .line 18
    iput p1, p0, Lantlr/PrintWriterWithSMAP;->currentOutputLine:I

    const/4 p1, 0x0

    .line 19
    iput p1, p0, Lantlr/PrintWriterWithSMAP;->currentSourceLine:I

    .line 20
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Lantlr/PrintWriterWithSMAP;->sourceMap:Ljava/util/Map;

    .line 22
    iput-boolean p1, p0, Lantlr/PrintWriterWithSMAP;->lastPrintCharacterWasCR:Z

    .line 23
    iput-boolean p1, p0, Lantlr/PrintWriterWithSMAP;->mapLines:Z

    .line 24
    iput-boolean p1, p0, Lantlr/PrintWriterWithSMAP;->mapSingleSourceLine:Z

    .line 25
    iput-boolean p1, p0, Lantlr/PrintWriterWithSMAP;->anythingWrittenSinceMapping:Z

    return-void
.end method

.method public constructor <init>(Ljava/io/Writer;)V
    .locals 1

    .line 34
    invoke-direct {p0, p1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    const/4 p1, 0x1

    .line 18
    iput p1, p0, Lantlr/PrintWriterWithSMAP;->currentOutputLine:I

    const/4 p1, 0x0

    .line 19
    iput p1, p0, Lantlr/PrintWriterWithSMAP;->currentSourceLine:I

    .line 20
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lantlr/PrintWriterWithSMAP;->sourceMap:Ljava/util/Map;

    .line 22
    iput-boolean p1, p0, Lantlr/PrintWriterWithSMAP;->lastPrintCharacterWasCR:Z

    .line 23
    iput-boolean p1, p0, Lantlr/PrintWriterWithSMAP;->mapLines:Z

    .line 24
    iput-boolean p1, p0, Lantlr/PrintWriterWithSMAP;->mapSingleSourceLine:Z

    .line 25
    iput-boolean p1, p0, Lantlr/PrintWriterWithSMAP;->anythingWrittenSinceMapping:Z

    return-void
.end method

.method public constructor <init>(Ljava/io/Writer;Z)V
    .locals 0

    .line 37
    invoke-direct {p0, p1, p2}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;Z)V

    const/4 p1, 0x1

    .line 18
    iput p1, p0, Lantlr/PrintWriterWithSMAP;->currentOutputLine:I

    const/4 p1, 0x0

    .line 19
    iput p1, p0, Lantlr/PrintWriterWithSMAP;->currentSourceLine:I

    .line 20
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Lantlr/PrintWriterWithSMAP;->sourceMap:Ljava/util/Map;

    .line 22
    iput-boolean p1, p0, Lantlr/PrintWriterWithSMAP;->lastPrintCharacterWasCR:Z

    .line 23
    iput-boolean p1, p0, Lantlr/PrintWriterWithSMAP;->mapLines:Z

    .line 24
    iput-boolean p1, p0, Lantlr/PrintWriterWithSMAP;->mapSingleSourceLine:Z

    .line 25
    iput-boolean p1, p0, Lantlr/PrintWriterWithSMAP;->anythingWrittenSinceMapping:Z

    return-void
.end method


# virtual methods
.method public checkChar(I)V
    .locals 3

    .line 111
    iget-boolean v0, p0, Lantlr/PrintWriterWithSMAP;->lastPrintCharacterWasCR:Z

    const/16 v1, 0xa

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    if-eq p1, v1, :cond_0

    .line 112
    invoke-virtual {p0, v2}, Lantlr/PrintWriterWithSMAP;->mapLine(Z)V

    goto :goto_0

    :cond_0
    if-ne p1, v1, :cond_1

    .line 115
    invoke-virtual {p0, v2}, Lantlr/PrintWriterWithSMAP;->mapLine(Z)V

    goto :goto_0

    :cond_1
    int-to-char v0, p1

    .line 117
    invoke-static {v0}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v0

    if-nez v0, :cond_2

    .line 118
    iput-boolean v2, p0, Lantlr/PrintWriterWithSMAP;->anythingWrittenSinceMapping:Z

    :cond_2
    :goto_0
    const/16 v0, 0xd

    if-eq p1, v0, :cond_3

    const/4 v2, 0x0

    .line 120
    :cond_3
    iput-boolean v2, p0, Lantlr/PrintWriterWithSMAP;->lastPrintCharacterWasCR:Z

    return-void
.end method

.method public dump(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 79
    const-string v0, "SMAP"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 80
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    const-string v0, ".java"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 81
    const-string p2, "G"

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 82
    const-string p2, "*S G"

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 83
    const-string p2, "*F"

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 84
    new-instance p2, Ljava/lang/StringBuffer;

    const-string v0, "+ 0 "

    invoke-direct {p2, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 85
    invoke-virtual {p1, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 86
    const-string p2, "*L"

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 87
    new-instance p2, Ljava/util/ArrayList;

    iget-object p3, p0, Lantlr/PrintWriterWithSMAP;->sourceMap:Ljava/util/Map;

    invoke-interface {p3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p3

    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 88
    invoke-static {p2}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 89
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_1

    .line 90
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    .line 91
    iget-object v0, p0, Lantlr/PrintWriterWithSMAP;->sourceMap:Ljava/util/Map;

    invoke-interface {v0, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 92
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 93
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 94
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 97
    :cond_1
    const-string p0, "*E"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 98
    invoke-virtual {p1}, Ljava/io/PrintWriter;->close()V

    return-void
.end method

.method public endMapping()V
    .locals 1

    const/4 v0, 0x0

    .line 54
    invoke-virtual {p0, v0}, Lantlr/PrintWriterWithSMAP;->mapLine(Z)V

    .line 55
    iput-boolean v0, p0, Lantlr/PrintWriterWithSMAP;->mapLines:Z

    .line 56
    iput-boolean v0, p0, Lantlr/PrintWriterWithSMAP;->mapSingleSourceLine:Z

    return-void
.end method

.method public getCurrentOutputLine()I
    .locals 0

    .line 150
    iget p0, p0, Lantlr/PrintWriterWithSMAP;->currentOutputLine:I

    return p0
.end method

.method public getSourceMap()Ljava/util/Map;
    .locals 0

    .line 146
    iget-object p0, p0, Lantlr/PrintWriterWithSMAP;->sourceMap:Ljava/util/Map;

    return-object p0
.end method

.method protected mapLine(Z)V
    .locals 4

    .line 60
    iget-boolean v0, p0, Lantlr/PrintWriterWithSMAP;->mapLines:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lantlr/PrintWriterWithSMAP;->anythingWrittenSinceMapping:Z

    if-eqz v0, :cond_1

    .line 61
    new-instance v0, Ljava/lang/Integer;

    iget v1, p0, Lantlr/PrintWriterWithSMAP;->currentSourceLine:I

    invoke-direct {v0, v1}, Ljava/lang/Integer;-><init>(I)V

    .line 62
    new-instance v1, Ljava/lang/Integer;

    iget v2, p0, Lantlr/PrintWriterWithSMAP;->currentOutputLine:I

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    .line 63
    iget-object v2, p0, Lantlr/PrintWriterWithSMAP;->sourceMap:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-nez v2, :cond_0

    .line 65
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 66
    iget-object v3, p0, Lantlr/PrintWriterWithSMAP;->sourceMap:Ljava/util/Map;

    invoke-interface {v3, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    :cond_0
    invoke-interface {v2, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 69
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    if-eqz p1, :cond_2

    .line 72
    iget p1, p0, Lantlr/PrintWriterWithSMAP;->currentOutputLine:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lantlr/PrintWriterWithSMAP;->currentOutputLine:I

    .line 73
    :cond_2
    iget-boolean p1, p0, Lantlr/PrintWriterWithSMAP;->mapSingleSourceLine:Z

    if-nez p1, :cond_3

    .line 74
    iget p1, p0, Lantlr/PrintWriterWithSMAP;->currentSourceLine:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lantlr/PrintWriterWithSMAP;->currentSourceLine:I

    :cond_3
    const/4 p1, 0x0

    .line 75
    iput-boolean p1, p0, Lantlr/PrintWriterWithSMAP;->anythingWrittenSinceMapping:Z

    return-void
.end method

.method public println()V
    .locals 1

    const/4 v0, 0x1

    .line 141
    invoke-virtual {p0, v0}, Lantlr/PrintWriterWithSMAP;->mapLine(Z)V

    .line 142
    invoke-super {p0}, Ljava/io/PrintWriter;->println()V

    const/4 v0, 0x0

    .line 143
    iput-boolean v0, p0, Lantlr/PrintWriterWithSMAP;->lastPrintCharacterWasCR:Z

    return-void
.end method

.method public startMapping(I)V
    .locals 1

    const/4 v0, 0x1

    .line 41
    iput-boolean v0, p0, Lantlr/PrintWriterWithSMAP;->mapLines:Z

    const/16 v0, -0x378

    if-eq p1, v0, :cond_0

    .line 43
    iput p1, p0, Lantlr/PrintWriterWithSMAP;->currentSourceLine:I

    :cond_0
    return-void
.end method

.method public startSingleSourceLineMapping(I)V
    .locals 1

    const/4 v0, 0x1

    .line 47
    iput-boolean v0, p0, Lantlr/PrintWriterWithSMAP;->mapSingleSourceLine:Z

    .line 48
    iput-boolean v0, p0, Lantlr/PrintWriterWithSMAP;->mapLines:Z

    const/16 v0, -0x378

    if-eq p1, v0, :cond_0

    .line 50
    iput p1, p0, Lantlr/PrintWriterWithSMAP;->currentSourceLine:I

    :cond_0
    return-void
.end method

.method public write(I)V
    .locals 0

    .line 123
    invoke-virtual {p0, p1}, Lantlr/PrintWriterWithSMAP;->checkChar(I)V

    .line 124
    invoke-super {p0, p1}, Ljava/io/PrintWriter;->write(I)V

    return-void
.end method

.method public write(Ljava/lang/String;II)V
    .locals 3

    add-int v0, p2, p3

    move v1, p2

    :goto_0
    if-ge v1, v0, :cond_0

    .line 129
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {p0, v2}, Lantlr/PrintWriterWithSMAP;->checkChar(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 131
    :cond_0
    invoke-super {p0, p1, p2, p3}, Ljava/io/PrintWriter;->write(Ljava/lang/String;II)V

    return-void
.end method

.method public write([CII)V
    .locals 3

    add-int v0, p2, p3

    move v1, p2

    :goto_0
    if-ge v1, v0, :cond_0

    .line 104
    aget-char v2, p1, v1

    invoke-virtual {p0, v2}, Lantlr/PrintWriterWithSMAP;->checkChar(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 106
    :cond_0
    invoke-super {p0, p1, p2, p3}, Ljava/io/PrintWriter;->write([CII)V

    return-void
.end method
