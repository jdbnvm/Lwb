.class public Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;
.super Lcom/reandroid/dex/smali/model/Smali;
.source "SmaliAnnotationElement.java"

# interfaces
.implements Lcom/reandroid/dex/key/KeyReference;


# instance fields
.field private name:Ljava/lang/String;

.field private value:Lcom/reandroid/dex/smali/model/SmaliValue;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/Smali;-><init>()V

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;->getKey()Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object p0

    if-nez p0, :cond_0

    .line 77
    const-string p0, "# error"

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void

    .line 79
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationElementKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public getKey()Lcom/reandroid/dex/key/AnnotationElementKey;
    .locals 1

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;->getValueKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->create(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;->getKey()Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getValue()Lcom/reandroid/dex/smali/model/SmaliValue;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;->value:Lcom/reandroid/dex/smali/model/SmaliValue;

    return-object p0
.end method

.method public getValueKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;->getValue()Lcom/reandroid/dex/smali/model/SmaliValue;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValue;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 85
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    .line 86
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->indexOfWhiteSpace()I

    move-result v0

    const/16 v1, 0x3d

    .line 87
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliReader;->indexOf(C)I

    move-result v2

    if-lt v0, v2, :cond_0

    move v0, v2

    .line 94
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v2

    sub-int/2addr v0, v2

    .line 95
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->readString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;->setName(Ljava/lang/String;)V

    .line 96
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    .line 97
    invoke-static {p1, v1}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 98
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    .line 99
    invoke-static {p1}, Lcom/reandroid/dex/smali/model/SmaliValueFactory;->create(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliValue;

    move-result-object v0

    .line 100
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;->setValue(Lcom/reandroid/dex/smali/model/SmaliValue;)V

    .line 101
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliValue;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 42
    check-cast p1, Lcom/reandroid/dex/key/AnnotationElementKey;

    .line 43
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationElementKey;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;->setName(Ljava/lang/String;)V

    .line 44
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationElementKey;->getValue()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;->setValue(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;->name:Ljava/lang/String;

    return-void
.end method

.method public setValue(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 64
    invoke-static {p1}, Lcom/reandroid/dex/smali/model/SmaliValueFactory;->createForValue(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/smali/model/SmaliValue;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;->setValue(Lcom/reandroid/dex/smali/model/SmaliValue;)V

    return-void
.end method

.method public setValue(Lcom/reandroid/dex/smali/model/SmaliValue;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;->value:Lcom/reandroid/dex/smali/model/SmaliValue;

    if-eqz p1, :cond_0

    .line 69
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/model/SmaliValue;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    :cond_0
    return-void
.end method
