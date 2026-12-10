.class Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;
.super Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;
.source "ParameterisedTypeKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/key/ParameterisedTypeKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "TypeUse"
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 615
    invoke-direct {p0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method static create(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;
    .locals 2

    if-eqz p0, :cond_0

    .line 674
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->isPrimitiveComponent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 677
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    .line 678
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 679
    new-instance v0, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;-><init>(Ljava/lang/String;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static isTypeUseStop(C)Z
    .locals 1

    .line 708
    invoke-static {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->isNameStop(C)Z

    move-result v0

    if-nez v0, :cond_0

    .line 709
    invoke-static {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->isWild(C)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method static readTypeUse(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;
    .locals 6

    .line 682
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 683
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->available()I

    move-result v1

    add-int/2addr v1, v0

    const/4 v2, 0x1

    move v3, v0

    :goto_0
    if-ge v3, v1, :cond_1

    .line 687
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/smali/SmaliReader;->getASCII(I)C

    move-result v4

    const/16 v5, 0x5b

    if-ne v4, v5, :cond_0

    if-eqz v2, :cond_1

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 695
    :cond_0
    invoke-static {v4}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;->isTypeUseStop(C)Z

    move-result v2

    if-nez v2, :cond_1

    add-int/lit8 v3, v3, 0x1

    const/4 v2, 0x0

    goto :goto_0

    :cond_1
    if-ne v3, v0, :cond_2

    const/4 p0, 0x0

    return-object p0

    :cond_2
    sub-int/2addr v3, v0

    .line 704
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/smali/SmaliReader;->readString(I)Ljava/lang/String;

    move-result-object p0

    .line 705
    new-instance v0, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;-><init>(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public buildSignature(Lcom/reandroid/dex/key/DalvikSignatureBuilder;)V
    .locals 1

    .line 663
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;->isClassType()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 664
    invoke-virtual {p1}, Lcom/reandroid/dex/key/DalvikSignatureBuilder;->flush()V

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 667
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/key/DalvikSignatureBuilder;->append(Ljava/lang/String;)V

    if-eqz v0, :cond_1

    .line 669
    invoke-virtual {p1}, Lcom/reandroid/dex/key/DalvikSignatureBuilder;->markFlush()V

    :cond_1
    return-void
.end method

.method public bridge synthetic changeName(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;
    .locals 0

    .line 612
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;->changeName(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;
    .locals 0

    .line 612
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;

    move-result-object p0

    return-object p0
.end method

.method public changeName(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;
    .locals 2

    .line 620
    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p1

    .line 621
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 622
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;

    move-result-object p0

    return-object p0
.end method

.method public changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;
    .locals 1

    .line 627
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 630
    :cond_0
    new-instance p0, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;

    invoke-direct {p0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;-><init>(Ljava/lang/String;)V

    return-object p0
.end method

.method public getDeclaring()Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    .line 654
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;->isClassType()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 655
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ";"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public isClassType()Z
    .locals 5

    .line 640
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;->getName()Ljava/lang/String;

    move-result-object p0

    .line 641
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_0

    .line 643
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x5b

    if-ne v3, v4, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    add-int/lit8 v3, v2, 0x2

    if-lt v3, v0, :cond_1

    return v1

    .line 649
    :cond_1
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v0, 0x4c

    if-ne p0, v0, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    return v1
.end method

.method isTypeUse()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method
