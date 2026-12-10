.class Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUsePrimitive;
.super Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;
.source "ParameterisedTypeKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/key/ParameterisedTypeKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "TypeUsePrimitive"
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 780
    invoke-direct {p0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method static create(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUsePrimitive;
    .locals 1

    if-eqz p0, :cond_0

    .line 811
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->isPrimitiveComponent()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 814
    new-instance v0, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUsePrimitive;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUsePrimitive;-><init>(Ljava/lang/String;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static readTypeUsePrimitive(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUsePrimitive;
    .locals 6

    .line 817
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 818
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->available()I

    move-result v1

    add-int/2addr v1, v0

    move v2, v0

    :goto_0
    const/4 v3, 0x0

    if-ge v2, v1, :cond_4

    .line 821
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/smali/SmaliReader;->getASCII(I)C

    move-result v4

    const/16 v5, 0x5b

    if-ne v4, v5, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 826
    :cond_0
    invoke-static {v4}, Lcom/reandroid/dex/key/TypeKey;->isPrimitive(C)Z

    move-result v4

    if-nez v4, :cond_1

    return-object v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    if-ge v2, v1, :cond_3

    .line 831
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/smali/SmaliReader;->getASCII(I)C

    move-result v1

    const/16 v4, 0x3b

    if-eq v1, v4, :cond_2

    const/16 v4, 0x3c

    if-ne v1, v4, :cond_3

    :cond_2
    return-object v3

    :cond_3
    sub-int/2addr v2, v0

    .line 837
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/smali/SmaliReader;->readString(I)Ljava/lang/String;

    move-result-object p0

    .line 838
    new-instance v0, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUsePrimitive;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUsePrimitive;-><init>(Ljava/lang/String;)V

    return-object v0

    :cond_4
    return-object v3
.end method


# virtual methods
.method public changeName(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;
    .locals 1

    if-eqz p1, :cond_0

    .line 801
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUsePrimitive;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/key/TypeKey;->equalsName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    return-object p0

    .line 804
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->isPrimitiveComponent()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 805
    new-instance p0, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUsePrimitive;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUsePrimitive;-><init>(Ljava/lang/String;)V

    return-object p0

    .line 807
    :cond_2
    invoke-static {p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;->create(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;

    move-result-object p0

    return-object p0
.end method

.method public changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;
    .locals 1

    .line 790
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUsePrimitive;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 793
    :cond_0
    invoke-static {p1}, Lcom/reandroid/dex/key/TypeKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUsePrimitive;->changeName(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;

    move-result-object p0

    return-object p0
.end method

.method public getDeclaring()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 785
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUsePrimitive;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method
