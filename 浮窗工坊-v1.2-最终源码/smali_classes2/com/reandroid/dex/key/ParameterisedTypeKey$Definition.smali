.class Lcom/reandroid/dex/key/ParameterisedTypeKey$Definition;
.super Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;
.source "ParameterisedTypeKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/key/ParameterisedTypeKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Definition"
.end annotation


# instance fields
.field private final colons:I


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 486
    invoke-direct {p0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;-><init>(Ljava/lang/String;)V

    .line 487
    iput p2, p0, Lcom/reandroid/dex/key/ParameterisedTypeKey$Definition;->colons:I

    return-void
.end method

.method static isDefinitionStop(C)Z
    .locals 1

    .line 544
    invoke-static {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->isNameStop(C)Z

    move-result v0

    if-nez v0, :cond_0

    .line 545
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

.method static readDefinition(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ParameterisedTypeKey$Definition;
    .locals 6

    .line 523
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 524
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->available()I

    move-result v1

    add-int/2addr v1, v0

    const/4 v2, 0x0

    move v3, v0

    :goto_0
    if-ge v3, v1, :cond_1

    .line 527
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/smali/SmaliReader;->getASCII(I)C

    move-result v4

    const/16 v5, 0x3a

    if-ne v4, v5, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    if-nez v2, :cond_1

    .line 530
    invoke-static {v4}, Lcom/reandroid/dex/key/ParameterisedTypeKey$Definition;->isDefinitionStop(C)Z

    move-result v4

    if-nez v4, :cond_1

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    if-nez v2, :cond_2

    const/4 p0, 0x0

    return-object p0

    :cond_2
    sub-int/2addr v3, v0

    sub-int/2addr v3, v2

    .line 539
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/smali/SmaliReader;->readString(I)Ljava/lang/String;

    move-result-object v0

    .line 540
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v1

    add-int/2addr v1, v2

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    .line 541
    new-instance p0, Lcom/reandroid/dex/key/ParameterisedTypeKey$Definition;

    invoke-direct {p0, v0, v2}, Lcom/reandroid/dex/key/ParameterisedTypeKey$Definition;-><init>(Ljava/lang/String;I)V

    return-object p0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 508
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$Definition;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 509
    iget p0, p0, Lcom/reandroid/dex/key/ParameterisedTypeKey$Definition;->colons:I

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p0, :cond_0

    const/16 v1, 0x3a

    .line 511
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public appendString(Ljava/lang/StringBuilder;Z)V
    .locals 1

    .line 500
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$Definition;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 501
    iget p0, p0, Lcom/reandroid/dex/key/ParameterisedTypeKey$Definition;->colons:I

    const/4 p2, 0x0

    :goto_0
    if-ge p2, p0, :cond_0

    const/16 v0, 0x3a

    .line 503
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/ParameterisedTypeKey$Definition;
    .locals 1

    .line 492
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$Definition;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 495
    :cond_0
    new-instance v0, Lcom/reandroid/dex/key/ParameterisedTypeKey$Definition;

    iget p0, p0, Lcom/reandroid/dex/key/ParameterisedTypeKey$Definition;->colons:I

    invoke-direct {v0, p1, p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$Definition;-><init>(Ljava/lang/String;I)V

    return-object v0
.end method

.method public bridge synthetic changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;
    .locals 0

    .line 481
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey$Definition;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/ParameterisedTypeKey$Definition;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 516
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 517
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/key/ParameterisedTypeKey$Definition;->appendString(Ljava/lang/StringBuilder;Z)V

    .line 518
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
