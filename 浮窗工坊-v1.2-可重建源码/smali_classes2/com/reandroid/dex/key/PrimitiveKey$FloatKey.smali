.class public Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;
.super Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;
.source "PrimitiveKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/key/PrimitiveKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FloatKey"
.end annotation


# instance fields
.field private final value:F


# direct methods
.method public constructor <init>(F)V
    .locals 0

    .line 373
    invoke-direct {p0}, Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;-><init>()V

    .line 374
    iput p1, p0, Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;->value:F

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

    .line 431
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;->value()F

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(F)V

    return-void
.end method

.method public asObject()Ljava/lang/Float;
    .locals 0

    .line 382
    iget p0, p0, Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;->value:F

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic asObject()Ljava/lang/Number;
    .locals 0

    .line 368
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;->asObject()Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic asObject()Ljava/lang/Object;
    .locals 0

    .line 368
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;->asObject()Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method public compareTo(Ljava/lang/Object;)I
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 408
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;

    if-nez v0, :cond_1

    .line 409
    invoke-static {p0, p1}, Lcom/reandroid/utils/StringsUtil;->compareToString(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 411
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;->value()F

    move-result p0

    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;->value()F

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 422
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 425
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;->value()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p0

    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;

    .line 426
    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;->value()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p1

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public getValueAsLong()J
    .locals 2

    .line 391
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;->value()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public hashCode()I
    .locals 0

    .line 415
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;->value()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->hashCode(F)I

    move-result p0

    return p0
.end method

.method public isFloat()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 436
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;->value()F

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "f"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public value()F
    .locals 0

    .line 378
    iget p0, p0, Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;->value:F

    return p0
.end method

.method public valueType()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 396
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_F:Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public width()I
    .locals 0

    const/4 p0, 0x4

    return p0
.end method
