.class abstract Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;
.super Ljava/lang/Object;
.source "ParameterisedTypeKey.java"

# interfaces
.implements Lcom/reandroid/dex/key/Key;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/key/ParameterisedTypeKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "ParameterName"
.end annotation


# instance fields
.field private final name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 345
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 346
    iput-object p1, p0, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->name:Ljava/lang/String;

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

    .line 377
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public appendString(Ljava/lang/StringBuilder;Z)V
    .locals 0

    .line 380
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public buildSignature(Lcom/reandroid/dex/key/DalvikSignatureBuilder;)V
    .locals 1

    .line 372
    invoke-virtual {p1}, Lcom/reandroid/dex/key/DalvikSignatureBuilder;->getStringBuilder()Ljava/lang/StringBuilder;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->appendString(Ljava/lang/StringBuilder;Z)V

    return-void
.end method

.method public changeName(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;
    .locals 0

    return-object p0
.end method

.method public abstract changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;
.end method

.method public compareTo(Ljava/lang/Object;)I
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-nez p1, :cond_1

    const/4 p0, -0x1

    return p0

    .line 391
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 392
    invoke-static {p0, p1}, Lcom/reandroid/utils/StringsUtil;->compareToString(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 394
    :cond_2
    check-cast p1, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;

    .line 395
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 403
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 406
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;

    .line 407
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getDeclaring()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 350
    iget-object p0, p0, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->name:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 412
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isClassType()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method isInnerName()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method isTypeUse()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 417
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
