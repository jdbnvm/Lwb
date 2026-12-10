.class Lcom/reandroid/dex/common/AccessFlag$FlagsIterator;
.super Ljava/lang/Object;
.source "AccessFlag.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/common/AccessFlag;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "FlagsIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lcom/reandroid/dex/common/AccessFlag;",
        ">;"
    }
.end annotation


# instance fields
.field private flags:I

.field private index:I

.field private final values:[Lcom/reandroid/dex/common/AccessFlag;


# direct methods
.method public constructor <init>([Lcom/reandroid/dex/common/AccessFlag;I)V
    .locals 0

    .line 259
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 260
    iput-object p1, p0, Lcom/reandroid/dex/common/AccessFlag$FlagsIterator;->values:[Lcom/reandroid/dex/common/AccessFlag;

    .line 261
    iput p2, p0, Lcom/reandroid/dex/common/AccessFlag$FlagsIterator;->flags:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 0

    .line 265
    iget p0, p0, Lcom/reandroid/dex/common/AccessFlag$FlagsIterator;->flags:I

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public next()Lcom/reandroid/dex/common/AccessFlag;
    .locals 3

    .line 269
    iget v0, p0, Lcom/reandroid/dex/common/AccessFlag$FlagsIterator;->flags:I

    if-eqz v0, :cond_1

    .line 273
    iget v1, p0, Lcom/reandroid/dex/common/AccessFlag$FlagsIterator;->index:I

    :goto_0
    and-int/lit8 v2, v0, 0x1

    if-nez v2, :cond_0

    ushr-int/lit8 v0, v0, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 278
    :cond_0
    iget-object v2, p0, Lcom/reandroid/dex/common/AccessFlag$FlagsIterator;->values:[Lcom/reandroid/dex/common/AccessFlag;

    aget-object v2, v2, v1

    ushr-int/lit8 v0, v0, 0x1

    .line 279
    iput v0, p0, Lcom/reandroid/dex/common/AccessFlag$FlagsIterator;->flags:I

    add-int/lit8 v1, v1, 0x1

    .line 280
    iput v1, p0, Lcom/reandroid/dex/common/AccessFlag$FlagsIterator;->index:I

    return-object v2

    .line 271
    :cond_1
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 0

    .line 253
    invoke-virtual {p0}, Lcom/reandroid/dex/common/AccessFlag$FlagsIterator;->next()Lcom/reandroid/dex/common/AccessFlag;

    move-result-object p0

    return-object p0
.end method
