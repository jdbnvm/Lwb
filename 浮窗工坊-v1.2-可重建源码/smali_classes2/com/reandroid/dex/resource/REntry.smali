.class public Lcom/reandroid/dex/resource/REntry;
.super Ljava/lang/Object;
.source "REntry.java"

# interfaces
.implements Lcom/reandroid/arsc/item/IntegerReference;


# instance fields
.field private final dexField:Lcom/reandroid/dex/model/DexField;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/model/DexField;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/reandroid/dex/resource/REntry;->dexField:Lcom/reandroid/dex/model/DexField;

    return-void
.end method


# virtual methods
.method public appendJava(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/REntry;->getDexField()Lcom/reandroid/dex/model/DexField;

    move-result-object v0

    .line 68
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexField;->getAccessFlags()Ljava/util/Iterator;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->appendModifiers(Ljava/util/Iterator;)V

    .line 69
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexField;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/dex/key/TypeKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    .line 70
    invoke-virtual {v1}, Lcom/reandroid/dex/key/TypeKey;->getSourceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    const/16 v1, 0x20

    .line 71
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 72
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexField;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 73
    const-string v0, " = "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/REntry;->get()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendHex(I)V

    const/16 p0, 0x3b

    .line 75
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 82
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/resource/REntry;

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 85
    :cond_1
    check-cast p1, Lcom/reandroid/dex/resource/REntry;

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/REntry;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/resource/REntry;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/FieldKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public get()I
    .locals 0

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/REntry;->getDexField()Lcom/reandroid/dex/model/DexField;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getStaticIntegerValue()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 40
    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getDexField()Lcom/reandroid/dex/model/DexField;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/reandroid/dex/resource/REntry;->dexField:Lcom/reandroid/dex/model/DexField;

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/FieldKey;
    .locals 0

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/REntry;->getDexField()Lcom/reandroid/dex/model/DexField;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/REntry;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/REntry;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/FieldKey;->hashCode()I

    move-result p0

    return p0
.end method

.method public isValid()Z
    .locals 2

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/REntry;->getDexField()Lcom/reandroid/dex/model/DexField;

    move-result-object v0

    .line 62
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexField;->isPublic()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 63
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexField;->isStatic()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/REntry;->get()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->isResourceId(I)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public set(I)V
    .locals 0

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/REntry;->getDexField()Lcom/reandroid/dex/model/DexField;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getStaticIntegerValue()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 48
    invoke-interface {p0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/REntry;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/REntry;->get()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
