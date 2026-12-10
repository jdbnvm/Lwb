.class Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;
.super Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;
.source "ParameterisedTypeKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/key/ParameterisedTypeKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Wild"
.end annotation


# static fields
.field static final ANY:Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;

.field static final EXTENDS:Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;

.field static final SUPER:Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;


# instance fields
.field private final comment:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 423
    new-instance v0, Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;

    const-string v1, "-"

    const-string v2, "? super "

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;->SUPER:Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;

    .line 424
    new-instance v0, Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;

    const-string v1, "+"

    const-string v2, "? extends "

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;->EXTENDS:Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;

    .line 425
    new-instance v0, Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;

    const-string v1, "*"

    const-string v2, "?;"

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;->ANY:Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 430
    invoke-direct {p0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;-><init>(Ljava/lang/String;)V

    .line 431
    iput-object p2, p0, Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;->comment:Ljava/lang/String;

    return-void
.end method

.method static getWild(C)Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;
    .locals 1

    const/16 v0, 0x2d

    if-ne p0, v0, :cond_0

    .line 469
    sget-object p0, Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;->SUPER:Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;

    return-object p0

    :cond_0
    const/16 v0, 0x2b

    if-ne p0, v0, :cond_1

    .line 472
    sget-object p0, Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;->EXTENDS:Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;

    return-object p0

    :cond_1
    const/16 v0, 0x2a

    if-ne p0, v0, :cond_2

    .line 475
    sget-object p0, Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;->ANY:Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method static readWild(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;
    .locals 2

    .line 459
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 460
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->getASCII(I)C

    move-result v1

    invoke-static {v1}, Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;->getWild(C)Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;

    move-result-object v1

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 462
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    return-object v1

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public appendString(Ljava/lang/StringBuilder;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 441
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;->getComment()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    .line 443
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public bridge synthetic changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;
    .locals 0

    .line 421
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;

    move-result-object p0

    return-object p0
.end method

.method public changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;
    .locals 2

    .line 449
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 452
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;->getWild(C)Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;

    move-result-object p1

    if-eqz p1, :cond_0

    return-object p1

    :cond_0
    return-object p0
.end method

.method public getComment()Ljava/lang/String;
    .locals 0

    .line 435
    iget-object p0, p0, Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;->comment:Ljava/lang/String;

    return-object p0
.end method
