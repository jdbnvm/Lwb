.class Lcom/reandroid/dex/key/ParameterisedTypeKey$InnerClassName;
.super Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;
.source "ParameterisedTypeKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/key/ParameterisedTypeKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "InnerClassName"
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 554
    invoke-direct {p0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method static readInnerClassName(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ParameterisedTypeKey$InnerClassName;
    .locals 7

    .line 583
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 584
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->available()I

    move-result v1

    add-int/2addr v1, v0

    const/4 v2, 0x1

    move v3, v0

    :goto_0
    const/4 v4, 0x0

    if-ge v3, v1, :cond_2

    .line 588
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/smali/SmaliReader;->getASCII(I)C

    move-result v5

    const/16 v6, 0x5b

    if-ne v5, v6, :cond_0

    if-eqz v2, :cond_2

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    if-eqz v2, :cond_1

    const/16 v2, 0x2e

    if-eq v5, v2, :cond_1

    return-object v4

    .line 599
    :cond_1
    invoke-static {v5}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->isNameStop(C)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-static {v5}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->isWild(C)Z

    move-result v2

    if-nez v2, :cond_2

    add-int/lit8 v3, v3, 0x1

    const/4 v2, 0x0

    goto :goto_0

    :cond_2
    if-ne v3, v0, :cond_3

    return-object v4

    .line 608
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    sub-int/2addr v3, v0

    invoke-virtual {p0, v3}, Lcom/reandroid/dex/smali/SmaliReader;->readString(I)Ljava/lang/String;

    move-result-object p0

    .line 609
    new-instance v0, Lcom/reandroid/dex/key/ParameterisedTypeKey$InnerClassName;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$InnerClassName;-><init>(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public appendString(Ljava/lang/StringBuilder;Z)V
    .locals 1

    .line 564
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$InnerClassName;->getName()Ljava/lang/String;

    move-result-object p0

    if-eqz p2, :cond_0

    const/16 p2, 0x2e

    const/16 v0, 0x24

    .line 566
    invoke-virtual {p0, p2, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 568
    :cond_0
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/ParameterisedTypeKey$InnerClassName;
    .locals 2

    .line 573
    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x2e

    if-eq v0, v1, :cond_0

    .line 574
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 576
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$InnerClassName;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p0

    .line 579
    :cond_1
    new-instance p0, Lcom/reandroid/dex/key/ParameterisedTypeKey$InnerClassName;

    invoke-direct {p0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey$InnerClassName;-><init>(Ljava/lang/String;)V

    return-object p0
.end method

.method public bridge synthetic changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;
    .locals 0

    .line 551
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey$InnerClassName;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/ParameterisedTypeKey$InnerClassName;

    move-result-object p0

    return-object p0
.end method

.method isInnerName()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method
