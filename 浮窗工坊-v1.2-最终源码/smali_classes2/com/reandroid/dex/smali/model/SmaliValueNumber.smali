.class public abstract Lcom/reandroid/dex/smali/model/SmaliValueNumber;
.super Lcom/reandroid/dex/smali/model/SmaliValue;
.source "SmaliValueNumber.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Number;",
        ">",
        "Lcom/reandroid/dex/smali/model/SmaliValue;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValue;-><init>()V

    return-void
.end method

.method public static createFor(Ljava/lang/Number;)Lcom/reandroid/dex/smali/model/SmaliValueNumber;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Number;",
            ">(TT1;)",
            "Lcom/reandroid/dex/smali/model/SmaliValueNumber<",
            "TT1;>;"
        }
    .end annotation

    .line 60
    invoke-static {p0}, Lcom/reandroid/dex/smali/model/SmaliValueNumber;->createUnchecked(Ljava/lang/Number;)Lcom/reandroid/dex/smali/model/SmaliValueNumber;

    move-result-object p0

    return-object p0
.end method

.method public static createNumber(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliValueNumber;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/smali/SmaliReader;",
            ")",
            "Lcom/reandroid/dex/smali/model/SmaliValueNumber<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 93
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result v1

    const/16 v2, 0x2d

    if-eq v1, v2, :cond_0

    const/16 v2, 0x2b

    if-ne v1, v2, :cond_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 96
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result v1

    :cond_1
    const/16 v2, 0x4c

    const/16 v3, 0x30

    if-ne v1, v3, :cond_5

    add-int/lit8 v4, v0, 0x1

    .line 98
    invoke-virtual {p0, v4}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result v4

    const/16 v5, 0x78

    if-ne v4, v5, :cond_5

    .line 99
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->indexOfWhiteSpaceOrComment()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result p0

    const/16 v0, 0x74

    if-ne p0, v0, :cond_2

    .line 101
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueByte;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueByte;-><init>()V

    return-object p0

    :cond_2
    const/16 v0, 0x53

    if-eq p0, v0, :cond_4

    const/16 v0, 0x73

    if-eq p0, v0, :cond_4

    if-ne p0, v2, :cond_3

    .line 107
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueLong;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueLong;-><init>()V

    return-object p0

    .line 109
    :cond_3
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueInteger;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;-><init>()V

    return-object p0

    .line 104
    :cond_4
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueShort;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueShort;-><init>()V

    return-object p0

    :cond_5
    const/16 v4, 0x8

    .line 111
    new-array v5, v4, [B

    fill-array-data v5, :array_0

    .line 112
    invoke-virtual {p0, v5, v0}, Lcom/reandroid/dex/smali/SmaliReader;->startsWith([BI)Z

    move-result v5

    const/16 v6, 0x66

    if-eqz v5, :cond_7

    add-int/2addr v4, v0

    .line 113
    invoke-virtual {p0, v4}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result p0

    if-ne p0, v6, :cond_6

    .line 115
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueFloat;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueFloat;-><init>()V

    return-object p0

    .line 117
    :cond_6
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueDouble;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueDouble;-><init>()V

    return-object p0

    :cond_7
    const/4 v4, 0x3

    .line 119
    new-array v5, v4, [B

    fill-array-data v5, :array_1

    .line 120
    invoke-virtual {p0, v5, v0}, Lcom/reandroid/dex/smali/SmaliReader;->startsWith([BI)Z

    move-result v5

    if-eqz v5, :cond_9

    add-int/2addr v4, v0

    .line 121
    invoke-virtual {p0, v4}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result p0

    if-ne p0, v6, :cond_8

    .line 123
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueFloat;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueFloat;-><init>()V

    return-object p0

    .line 125
    :cond_8
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueDouble;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueDouble;-><init>()V

    return-object p0

    :cond_9
    const/16 v0, 0x39

    if-gt v1, v0, :cond_d

    if-lt v1, v3, :cond_d

    .line 128
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->indexOfWhiteSpaceOrComment()I

    move-result v0

    add-int/lit8 v1, v0, -0x1

    .line 129
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result v1

    const/16 v3, 0x2e

    .line 130
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/smali/SmaliReader;->indexOfBeforeLineEnd(C)I

    move-result p0

    if-lez p0, :cond_b

    if-ge p0, v0, :cond_b

    if-ne v1, v6, :cond_a

    .line 133
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueFloat;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueFloat;-><init>()V

    return-object p0

    .line 135
    :cond_a
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueDouble;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueDouble;-><init>()V

    return-object p0

    :cond_b
    if-ne v1, v2, :cond_c

    .line 138
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueLong;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueLong;-><init>()V

    return-object p0

    .line 140
    :cond_c
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueInteger;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;-><init>()V

    return-object p0

    :cond_d
    const/16 v0, 0x27

    if-ne v1, v0, :cond_e

    .line 143
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueChar;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueChar;-><init>()V

    return-object p0

    .line 145
    :cond_e
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v1, "Unrecognized number format"

    invoke-direct {v0, v1, p0}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0

    :array_0
    .array-data 1
        0x49t
        0x6et
        0x66t
        0x69t
        0x6et
        0x69t
        0x74t
        0x79t
    .end array-data

    :array_1
    .array-data 1
        0x4et
        0x61t
        0x4et
    .end array-data
.end method

.method private static createUnchecked(Ljava/lang/Number;)Lcom/reandroid/dex/smali/model/SmaliValueNumber;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Number;",
            ")",
            "Lcom/reandroid/dex/smali/model/SmaliValueNumber<",
            "*>;"
        }
    .end annotation

    .line 64
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 66
    instance-of v0, p0, Ljava/lang/Byte;

    if-eqz v0, :cond_0

    .line 67
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliValueByte;

    check-cast p0, Ljava/lang/Byte;

    invoke-virtual {p0}, Ljava/lang/Byte;->byteValue()B

    move-result p0

    invoke-direct {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliValueByte;-><init>(B)V

    return-object v0

    .line 69
    :cond_0
    instance-of v0, p0, Ljava/lang/Short;

    if-eqz v0, :cond_1

    .line 70
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliValueShort;

    check-cast p0, Ljava/lang/Short;

    invoke-virtual {p0}, Ljava/lang/Short;->shortValue()S

    move-result p0

    invoke-direct {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliValueShort;-><init>(S)V

    return-object v0

    .line 72
    :cond_1
    instance-of v0, p0, Ljava/lang/Integer;

    if-eqz v0, :cond_2

    .line 73
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliValueInteger;

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-direct {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;-><init>(I)V

    return-object v0

    .line 75
    :cond_2
    instance-of v0, p0, Ljava/lang/Long;

    if-eqz v0, :cond_3

    .line 76
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliValueLong;

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/smali/model/SmaliValueLong;-><init>(J)V

    return-object v0

    .line 78
    :cond_3
    instance-of v0, p0, Ljava/lang/Float;

    if-eqz v0, :cond_4

    .line 79
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliValueFloat;

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    invoke-direct {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliValueFloat;-><init>(F)V

    return-object v0

    .line 81
    :cond_4
    instance-of v0, p0, Ljava/lang/Double;

    if-eqz v0, :cond_5

    .line 82
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliValueDouble;

    check-cast p0, Ljava/lang/Double;

    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/smali/model/SmaliValueDouble;-><init>(D)V

    return-object v0

    .line 84
    :cond_5
    instance-of v0, p0, Lcom/reandroid/utils/NumberX;

    if-eqz v0, :cond_6

    .line 85
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliValueX;

    check-cast p0, Lcom/reandroid/utils/NumberX;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliValueX;-><init>(Lcom/reandroid/utils/NumberX;)V

    return-object v0

    .line 87
    :cond_6
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unrecognized number class: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    if-eqz p1, :cond_1

    .line 46
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-ne v0, v1, :cond_1

    .line 49
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliValueNumber;

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueNumber;->getKey()Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliValueNumber;->getKey()Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueNumber;->getKey()Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0
.end method

.method public abstract getKey()Lcom/reandroid/dex/key/PrimitiveKey;
.end method

.method public abstract getNumber()Ljava/lang/Number;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public abstract getValueAsLong()J
.end method

.method public abstract getWidth()I
.end method

.method public hashCode()I
    .locals 0

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueNumber;->getKey()Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public abstract setKey(Lcom/reandroid/dex/key/Key;)V
.end method

.method public abstract setNumber(Ljava/lang/Number;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation
.end method
