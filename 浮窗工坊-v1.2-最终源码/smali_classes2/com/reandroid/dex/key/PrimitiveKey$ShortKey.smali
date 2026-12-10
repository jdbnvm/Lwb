.class public Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;
.super Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;
.source "PrimitiveKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/key/PrimitiveKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ShortKey"
.end annotation


# instance fields
.field private final value:S


# direct methods
.method public constructor <init>(S)V
    .locals 0

    .line 566
    invoke-direct {p0}, Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;-><init>()V

    .line 567
    iput-short p1, p0, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;->value:S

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

    .line 613
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;->value()S

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendHex(S)V

    return-void
.end method

.method public bridge synthetic asObject()Ljava/lang/Number;
    .locals 0

    .line 561
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;->asObject()Ljava/lang/Short;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic asObject()Ljava/lang/Object;
    .locals 0

    .line 561
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;->asObject()Ljava/lang/Short;

    move-result-object p0

    return-object p0
.end method

.method public asObject()Ljava/lang/Short;
    .locals 0

    .line 575
    iget-short p0, p0, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;->value:S

    invoke-static {p0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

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

    .line 605
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 608
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;->value()S

    move-result p0

    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;->value()S

    move-result p1

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public getValueAsLong()J
    .locals 2

    .line 584
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;->value()S

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public hashCode()I
    .locals 0

    .line 598
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;->value()S

    move-result p0

    return p0
.end method

.method public isShort()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 617
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;->value()S

    move-result p0

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toSignedHex(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "S"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public value()S
    .locals 0

    .line 571
    iget-short p0, p0, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;->value:S

    return p0
.end method

.method public valueType()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 589
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_S:Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public width()I
    .locals 0

    const/4 p0, 0x2

    return p0
.end method
