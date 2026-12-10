.class public Lcom/reandroid/arsc/base/BlockLocator$Result;
.super Ljava/lang/Object;
.source "BlockLocator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/base/BlockLocator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Result"
.end annotation


# instance fields
.field public final block:Lcom/reandroid/arsc/base/Block;

.field public final parentTraces:[Lcom/reandroid/arsc/base/Block;

.field public final position:I


# direct methods
.method constructor <init>(ILcom/reandroid/arsc/base/Block;[Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    iput p1, p0, Lcom/reandroid/arsc/base/BlockLocator$Result;->position:I

    .line 95
    iput-object p2, p0, Lcom/reandroid/arsc/base/BlockLocator$Result;->block:Lcom/reandroid/arsc/base/Block;

    .line 96
    iput-object p3, p0, Lcom/reandroid/arsc/base/BlockLocator$Result;->parentTraces:[Lcom/reandroid/arsc/base/Block;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 107
    :cond_0
    iget-object v0, p0, Lcom/reandroid/arsc/base/BlockLocator$Result;->block:Lcom/reandroid/arsc/base/Block;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-ne v0, v2, :cond_2

    .line 110
    check-cast p1, Lcom/reandroid/arsc/base/BlockLocator$Result;

    .line 111
    iget-object v0, p1, Lcom/reandroid/arsc/base/BlockLocator$Result;->block:Lcom/reandroid/arsc/base/Block;

    if-nez v0, :cond_1

    return v1

    .line 114
    :cond_1
    iget-object p0, p0, Lcom/reandroid/arsc/base/BlockLocator$Result;->block:Lcom/reandroid/arsc/base/Block;

    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->getBytes()[B

    move-result-object p0

    iget-object p1, p1, Lcom/reandroid/arsc/base/BlockLocator$Result;->block:Lcom/reandroid/arsc/base/Block;

    invoke-virtual {p1}, Lcom/reandroid/arsc/base/Block;->getBytes()[B

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/arsc/item/ByteArray;->equals([B[B)Z

    move-result p0

    return p0

    :cond_2
    return v1
.end method

.method public getMessage()Ljava/lang/String;
    .locals 2

    .line 99
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Position="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/reandroid/arsc/base/BlockLocator$Result;->position:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/arsc/base/BlockLocator$Result;->block:Lcom/reandroid/arsc/base/Block;

    invoke-static {p0}, Lcom/reandroid/arsc/base/BlockLocator;->toResultName(Lcom/reandroid/arsc/base/Block;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 119
    iget-object p0, p0, Lcom/reandroid/arsc/base/BlockLocator$Result;->block:Lcom/reandroid/arsc/base/Block;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 124
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 125
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockLocator$Result;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    iget-object p0, p0, Lcom/reandroid/arsc/base/BlockLocator$Result;->parentTraces:[Lcom/reandroid/arsc/base/Block;

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p0, v2

    .line 127
    const-string v4, "\n  "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    invoke-static {v3}, Lcom/reandroid/arsc/base/BlockLocator;->toResultName(Lcom/reandroid/arsc/base/Block;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 130
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
