.class public Lcom/reandroid/dex/smali/model/SmaliValueArray;
.super Lcom/reandroid/dex/smali/model/SmaliValue;
.source "SmaliValueArray.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/smali/model/SmaliValue;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/smali/model/SmaliValue;",
        ">;"
    }
.end annotation


# instance fields
.field private final values:Lcom/reandroid/dex/smali/model/SmaliSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/smali/model/SmaliSet<",
            "Lcom/reandroid/dex/smali/model/SmaliValue;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValue;-><init>()V

    .line 34
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliSet;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliSet;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliValueArray;->values:Lcom/reandroid/dex/smali/model/SmaliSet;

    .line 35
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliSet;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    return-void
.end method

.method private createNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliValue;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 140
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 141
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result p0

    const/16 v0, 0x7d

    if-ne p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 145
    :cond_0
    invoke-static {p1}, Lcom/reandroid/dex/smali/model/SmaliValueFactory;->create(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliValue;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public add(Lcom/reandroid/dex/smali/model/SmaliValue;)Z
    .locals 0

    .line 79
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliValueArray;->values:Lcom/reandroid/dex/smali/model/SmaliSet;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliSet;->add(Lcom/reandroid/dex/smali/model/Smali;)Z

    move-result p0

    return p0
.end method

.method public addValue(Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 74
    invoke-static {p1}, Lcom/reandroid/dex/smali/model/SmaliValueFactory;->createForValue(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/smali/model/SmaliValue;

    move-result-object v0

    .line 75
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliValueArray;->add(Lcom/reandroid/dex/smali/model/SmaliValue;)Z

    .line 76
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliValue;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x7b

    .line 101
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    .line 104
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 105
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/smali/model/SmaliValue;

    if-eqz v0, :cond_0

    const/16 v0, 0x2c

    .line 107
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    goto :goto_1

    .line 109
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentPlus()V

    .line 111
    :goto_1
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 112
    invoke-virtual {v1, p1}, Lcom/reandroid/dex/smali/model/SmaliValue;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    .line 116
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentMinus()V

    .line 117
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    :cond_2
    const/16 p0, 0x7d

    .line 119
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public clear()V
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliValueArray;->values:Lcom/reandroid/dex/smali/model/SmaliSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSet;->clear()V

    return-void
.end method

.method public contains(Lcom/reandroid/dex/smali/model/SmaliValue;)Z
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliValueArray;->values:Lcom/reandroid/dex/smali/model/SmaliSet;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliSet;->contains(Lcom/reandroid/dex/smali/model/Smali;)Z

    move-result p0

    return p0
.end method

.method public get(I)Lcom/reandroid/dex/smali/model/SmaliValue;
    .locals 0

    .line 82
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliValueArray;->values:Lcom/reandroid/dex/smali/model/SmaliSet;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliSet;->get(I)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliValue;

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 4

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueArray;->size()I

    move-result v0

    .line 41
    new-array v1, v0, [Lcom/reandroid/dex/key/Key;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 43
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/smali/model/SmaliValueArray;->get(I)Lcom/reandroid/dex/smali/model/SmaliValue;

    move-result-object v3

    invoke-virtual {v3}, Lcom/reandroid/dex/smali/model/SmaliValue;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 45
    :cond_0
    invoke-static {v1}, Lcom/reandroid/dex/key/ArrayValueKey;->of([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueArray;->getKey()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public getValueType()Lcom/reandroid/dex/value/DexValueType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/value/DexValueType<",
            "*>;"
        }
    .end annotation

    .line 97
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->ARRAY:Lcom/reandroid/dex/value/DexValueType;

    return-object p0
.end method

.method public getValues()Lcom/reandroid/dex/smali/model/SmaliSet;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/smali/model/SmaliSet<",
            "Lcom/reandroid/dex/smali/model/SmaliValue;",
            ">;"
        }
    .end annotation

    .line 57
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliValueArray;->values:Lcom/reandroid/dex/smali/model/SmaliSet;

    return-object p0
.end method

.method public isEmpty()Z
    .locals 0

    .line 88
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliValueArray;->values:Lcom/reandroid/dex/smali/model/SmaliSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSet;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/smali/model/SmaliValue;",
            ">;"
        }
    .end annotation

    .line 92
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliValueArray;->values:Lcom/reandroid/dex/smali/model/SmaliSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 124
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    const/16 v0, 0x7b

    .line 125
    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 126
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    .line 128
    :cond_0
    :goto_0
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueArray;->createNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliValue;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 129
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliValueArray;->add(Lcom/reandroid/dex/smali/model/SmaliValue;)Z

    .line 130
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliValue;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 131
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 132
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v0

    const/16 v1, 0x2c

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    .line 133
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    goto :goto_0

    .line 136
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    const/16 p0, 0x7d

    .line 137
    invoke-static {p1, p0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    return-void
.end method

.method public remove(I)Lcom/reandroid/dex/smali/model/SmaliValue;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliValueArray;->values:Lcom/reandroid/dex/smali/model/SmaliSet;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliSet;->remove(I)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliValue;

    return-object p0
.end method

.method public remove(Lcom/reandroid/dex/smali/model/SmaliValue;)Z
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliValueArray;->values:Lcom/reandroid/dex/smali/model/SmaliSet;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliSet;->remove(Lcom/reandroid/dex/smali/model/Smali;)Z

    move-result p0

    return p0
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 49
    check-cast p1, Lcom/reandroid/dex/key/ArrayValueKey;

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueArray;->clear()V

    .line 51
    invoke-virtual {p1}, Lcom/reandroid/dex/key/ArrayValueKey;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/Key;

    .line 52
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliValueArray;->addValue(Lcom/reandroid/dex/key/Key;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public size()I
    .locals 0

    .line 85
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliValueArray;->values:Lcom/reandroid/dex/smali/model/SmaliSet;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSet;->size()I

    move-result p0

    return p0
.end method
