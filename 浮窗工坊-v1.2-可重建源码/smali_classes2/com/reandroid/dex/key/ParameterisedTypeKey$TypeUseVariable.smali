.class Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUseVariable;
.super Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;
.source "ParameterisedTypeKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/key/ParameterisedTypeKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "TypeUseVariable"
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 716
    invoke-direct {p0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private static isTypeUseVariableStop(C)Z
    .locals 1

    .line 772
    invoke-static {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->isNameStop(C)Z

    move-result v0

    if-nez v0, :cond_0

    .line 773
    invoke-static {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->isWild(C)Z

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0x2f

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2e

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method static readTypeUseVariable(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUseVariable;
    .locals 8

    .line 743
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 744
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->available()I

    move-result v1

    add-int/2addr v1, v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    move v4, v0

    move v5, v3

    :goto_0
    const/4 v6, 0x0

    if-ge v4, v1, :cond_2

    .line 749
    invoke-virtual {p0, v4}, Lcom/reandroid/dex/smali/SmaliReader;->getASCII(I)C

    move-result v5

    const/16 v7, 0x5b

    if-ne v5, v7, :cond_0

    if-eqz v2, :cond_2

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    if-eqz v2, :cond_1

    const/16 v2, 0x54

    if-eq v5, v2, :cond_1

    return-object v6

    .line 759
    :cond_1
    invoke-static {v5}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUseVariable;->isTypeUseVariableStop(C)Z

    move-result v2

    if-nez v2, :cond_2

    add-int/lit8 v4, v4, 0x1

    move v2, v3

    goto :goto_0

    :cond_2
    if-eq v4, v0, :cond_4

    const/16 v1, 0x3b

    if-eq v5, v1, :cond_3

    const/16 v1, 0x3c

    if-ne v5, v1, :cond_4

    :cond_3
    sub-int/2addr v4, v0

    .line 768
    invoke-virtual {p0, v4}, Lcom/reandroid/dex/smali/SmaliReader;->readString(I)Ljava/lang/String;

    move-result-object p0

    .line 769
    new-instance v0, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUseVariable;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUseVariable;-><init>(Ljava/lang/String;)V

    return-object v0

    :cond_4
    return-object v6
.end method


# virtual methods
.method public appendString(Ljava/lang/StringBuilder;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 736
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUseVariable;->getVariableName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    .line 738
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUseVariable;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public getVariableName()Ljava/lang/String;
    .locals 4

    .line 720
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUseVariable;->getName()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    .line 722
    :goto_0
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x5b

    if-ne v2, v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 725
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public isClassType()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
