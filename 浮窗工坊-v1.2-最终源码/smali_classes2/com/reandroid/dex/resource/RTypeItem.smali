.class public abstract Lcom/reandroid/dex/resource/RTypeItem;
.super Ljava/lang/Object;
.source "RTypeItem.java"


# instance fields
.field private final dexClass:Lcom/reandroid/dex/model/DexClass;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/model/DexClass;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/reandroid/dex/resource/RTypeItem;->dexClass:Lcom/reandroid/dex/model/DexClass;

    return-void
.end method


# virtual methods
.method public appendJava(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RTypeItem;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object v0

    .line 46
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->getAccessFlags()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendModifiers(Ljava/util/Iterator;)V

    .line 47
    const-string v0, "class "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RTypeItem;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 49
    const-string v0, " {"

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 50
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentPlus()V

    .line 51
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/resource/RTypeItem;->appendJavaEntries(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 52
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentMinus()V

    .line 53
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    const/16 p0, 0x7d

    .line 54
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public abstract appendJavaEntries(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    if-eqz p1, :cond_1

    .line 62
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-ne v0, v1, :cond_1

    .line 65
    check-cast p1, Lcom/reandroid/dex/resource/RTypeItem;

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RTypeItem;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/resource/RTypeItem;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public getDexClass()Lcom/reandroid/dex/model/DexClass;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/reandroid/dex/resource/RTypeItem;->dexClass:Lcom/reandroid/dex/model/DexClass;

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RTypeItem;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RTypeItem;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getSimpleInnerName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RTypeItem;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->hashCode()I

    move-result p0

    return p0
.end method

.method public abstract isValid()Z
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RTypeItem;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
