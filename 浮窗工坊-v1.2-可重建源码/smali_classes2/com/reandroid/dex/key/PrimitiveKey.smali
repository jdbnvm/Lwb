.class public abstract Lcom/reandroid/dex/key/PrimitiveKey;
.super Ljava/lang/Object;
.source "PrimitiveKey.java"

# interfaces
.implements Lcom/reandroid/dex/key/Key;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/key/PrimitiveKey$NumberXKey;,
        Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;,
        Lcom/reandroid/dex/key/PrimitiveKey$LongKey;,
        Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;,
        Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;,
        Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;,
        Lcom/reandroid/dex/key/PrimitiveKey$CharKey;,
        Lcom/reandroid/dex/key/PrimitiveKey$ByteKey;,
        Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;,
        Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;
    }
.end annotation


# static fields
.field private static FALSE_KEY:Lcom/reandroid/dex/key/PrimitiveKey;

.field private static TRUE_KEY:Lcom/reandroid/dex/key/PrimitiveKey;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static of(B)Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 1

    .line 80
    new-instance v0, Lcom/reandroid/dex/key/PrimitiveKey$ByteKey;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/PrimitiveKey$ByteKey;-><init>(B)V

    return-object v0
.end method

.method public static of(C)Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 1

    .line 81
    new-instance v0, Lcom/reandroid/dex/key/PrimitiveKey$CharKey;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/PrimitiveKey$CharKey;-><init>(C)V

    return-object v0
.end method

.method public static of(D)Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 1

    .line 82
    new-instance v0, Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;-><init>(D)V

    return-object v0
.end method

.method public static of(F)Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 1

    .line 83
    new-instance v0, Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/PrimitiveKey$FloatKey;-><init>(F)V

    return-object v0
.end method

.method public static of(I)Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 1

    .line 84
    new-instance v0, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;-><init>(I)V

    return-object v0
.end method

.method public static of(IJ)Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 1

    .line 87
    new-instance v0, Lcom/reandroid/dex/key/PrimitiveKey$NumberXKey;

    invoke-direct {v0, p0, p1, p2}, Lcom/reandroid/dex/key/PrimitiveKey$NumberXKey;-><init>(IJ)V

    return-object v0
.end method

.method public static of(J)Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 1

    .line 85
    new-instance v0, Lcom/reandroid/dex/key/PrimitiveKey$LongKey;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/key/PrimitiveKey$LongKey;-><init>(J)V

    return-object v0
.end method

.method public static of(S)Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 1

    .line 86
    new-instance v0, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;-><init>(S)V

    return-object v0
.end method

.method public static of(Z)Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 1

    if-eqz p0, :cond_1

    .line 66
    sget-object p0, Lcom/reandroid/dex/key/PrimitiveKey;->TRUE_KEY:Lcom/reandroid/dex/key/PrimitiveKey;

    if-nez p0, :cond_0

    .line 68
    new-instance p0, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;-><init>(Z)V

    .line 69
    sput-object p0, Lcom/reandroid/dex/key/PrimitiveKey;->TRUE_KEY:Lcom/reandroid/dex/key/PrimitiveKey;

    :cond_0
    return-object p0

    .line 72
    :cond_1
    sget-object p0, Lcom/reandroid/dex/key/PrimitiveKey;->FALSE_KEY:Lcom/reandroid/dex/key/PrimitiveKey;

    if-nez p0, :cond_2

    .line 74
    new-instance p0, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;-><init>(Z)V

    .line 75
    sput-object p0, Lcom/reandroid/dex/key/PrimitiveKey;->FALSE_KEY:Lcom/reandroid/dex/key/PrimitiveKey;

    :cond_2
    return-object p0
.end method

.method public static parse(Ljava/lang/String;)Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 0

    .line 90
    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKeyHelper;->parse(Ljava/lang/String;)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public static readSafe(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/PrimitiveKey;
    .locals 0

    .line 93
    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKeyHelper;->readSafe(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public abstract append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract asObject()Ljava/lang/Object;
.end method

.method public compareTo(Ljava/lang/Object;)I
    .locals 2

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 54
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/PrimitiveKey;

    if-nez v0, :cond_1

    .line 55
    invoke-static {p0, p1}, Lcom/reandroid/utils/StringsUtil;->compareToString(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 57
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey;

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->getValueAsLong()J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey;->getValueAsLong()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method public abstract getValueAsLong()J
.end method

.method public isBoolean()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isByte()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isChar()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isDouble()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isFloat()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isInteger()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isLong()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isNumber()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isShort()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isX()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public abstract valueType()Lcom/reandroid/dex/key/TypeKey;
.end method

.method public abstract width()I
.end method
