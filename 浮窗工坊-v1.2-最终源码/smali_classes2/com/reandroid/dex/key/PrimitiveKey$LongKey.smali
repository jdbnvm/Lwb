.class public Lcom/reandroid/dex/key/PrimitiveKey$LongKey;
.super Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;
.source "PrimitiveKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/key/PrimitiveKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LongKey"
.end annotation


# instance fields
.field private final value:J


# direct methods
.method public constructor <init>(J)V
    .locals 0

    .line 506
    invoke-direct {p0}, Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;-><init>()V

    .line 507
    iput-wide p1, p0, Lcom/reandroid/dex/key/PrimitiveKey$LongKey;->value:J

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 553
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$LongKey;->value()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->appendHex(J)V

    return-void
.end method

.method public asObject()Ljava/lang/Long;
    .locals 2

    .line 515
    iget-wide v0, p0, Lcom/reandroid/dex/key/PrimitiveKey$LongKey;->value:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic asObject()Ljava/lang/Number;
    .locals 0

    .line 501
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$LongKey;->asObject()Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic asObject()Ljava/lang/Object;
    .locals 0

    .line 501
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$LongKey;->asObject()Ljava/lang/Long;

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

    .line 545
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 548
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$LongKey;->value()J

    move-result-wide v2

    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$LongKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$LongKey;->value()J

    move-result-wide p0

    cmp-long p0, v2, p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public getValueAsLong()J
    .locals 2

    .line 524
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$LongKey;->value()J

    move-result-wide v0

    return-wide v0
.end method

.method public hashCode()I
    .locals 2

    .line 538
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$LongKey;->value()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result p0

    return p0
.end method

.method public isLong()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 557
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$LongKey;->asObject()Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/reandroid/utils/HexUtil;->toSignedHex(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public value()J
    .locals 2

    .line 511
    iget-wide v0, p0, Lcom/reandroid/dex/key/PrimitiveKey$LongKey;->value:J

    return-wide v0
.end method

.method public valueType()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 529
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_J:Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public width()I
    .locals 0

    const/16 p0, 0x8

    return p0
.end method
