.class public Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;
.super Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;
.source "PrimitiveKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/key/PrimitiveKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "IntegerKey"
.end annotation


# instance fields
.field private final value:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 445
    invoke-direct {p0}, Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;-><init>()V

    .line 446
    iput p1, p0, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->value:I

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

    .line 492
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->value()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendHex(I)V

    return-void
.end method

.method public asObject()Ljava/lang/Integer;
    .locals 0

    .line 454
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->value()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic asObject()Ljava/lang/Number;
    .locals 0

    .line 440
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->asObject()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic asObject()Ljava/lang/Object;
    .locals 0

    .line 440
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->asObject()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 484
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 487
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->value()I

    move-result p0

    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->value()I

    move-result p1

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public getValueAsLong()J
    .locals 2

    .line 463
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->value()I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public hashCode()I
    .locals 0

    .line 477
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->value()I

    move-result p0

    return p0
.end method

.method public isInteger()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 497
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->asObject()Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toSignedHex(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public value()I
    .locals 0

    .line 450
    iget p0, p0, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->value:I

    return p0
.end method

.method public valueType()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 468
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_I:Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public width()I
    .locals 0

    const/4 p0, 0x4

    return p0
.end method
