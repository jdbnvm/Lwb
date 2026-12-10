.class public Lcom/reandroid/dex/smali/model/SmaliValueFactory;
.super Ljava/lang/Object;
.source "SmaliValueFactory.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliValue;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 30
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result v1

    const/16 v2, 0x2e

    if-ne v1, v2, :cond_2

    const/4 v0, 0x0

    .line 32
    invoke-static {p0, v0}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;Z)Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    .line 33
    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->ENUM:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne v0, v1, :cond_0

    .line 34
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueEnum;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueEnum;-><init>()V

    return-object p0

    .line 36
    :cond_0
    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->SUB_ANNOTATION:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne v0, v1, :cond_1

    .line 37
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueAnnotation;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueAnnotation;-><init>()V

    return-object p0

    .line 39
    :cond_1
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v1, "Unrecognized value"

    invoke-direct {v0, v1, p0}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0

    :cond_2
    const/16 v2, 0x7b

    if-ne v1, v2, :cond_3

    .line 42
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueArray;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueArray;-><init>()V

    return-object p0

    :cond_3
    const/16 v2, 0x27

    if-ne v1, v2, :cond_4

    .line 45
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueChar;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueChar;-><init>()V

    return-object p0

    :cond_4
    const/16 v2, 0x6e

    if-ne v1, v2, :cond_5

    .line 48
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueNull;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueNull;-><init>()V

    return-object p0

    :cond_5
    const/16 v2, 0x74

    if-eq v1, v2, :cond_12

    const/16 v3, 0x66

    if-eq v1, v3, :cond_12

    const/16 v4, 0x2d

    if-eq v1, v4, :cond_6

    const/16 v4, 0x2b

    if-ne v1, v4, :cond_7

    :cond_6
    add-int/lit8 v0, v0, 0x1

    .line 55
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result v1

    :cond_7
    const/16 v4, 0x30

    if-ne v1, v4, :cond_b

    add-int/lit8 v5, v0, 0x1

    .line 57
    invoke-virtual {p0, v5}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result v5

    const/16 v6, 0x78

    if-ne v5, v6, :cond_b

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->indexOfWhiteSpaceOrComment()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result p0

    if-ne p0, v2, :cond_8

    .line 60
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueByte;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueByte;-><init>()V

    return-object p0

    :cond_8
    const/16 v0, 0x53

    if-eq p0, v0, :cond_a

    const/16 v0, 0x73

    if-eq p0, v0, :cond_a

    const/16 v0, 0x4c

    if-ne p0, v0, :cond_9

    .line 66
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueLong;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueLong;-><init>()V

    return-object p0

    .line 68
    :cond_9
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueInteger;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;-><init>()V

    return-object p0

    .line 63
    :cond_a
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueShort;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueShort;-><init>()V

    return-object p0

    :cond_b
    const/16 v2, 0x8

    .line 70
    new-array v5, v2, [B

    fill-array-data v5, :array_0

    .line 71
    invoke-virtual {p0, v5, v0}, Lcom/reandroid/dex/smali/SmaliReader;->startsWith([BI)Z

    move-result v5

    if-eqz v5, :cond_d

    add-int/2addr v2, v0

    .line 72
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result p0

    if-ne p0, v3, :cond_c

    .line 74
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueFloat;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueFloat;-><init>()V

    return-object p0

    .line 76
    :cond_c
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueDouble;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueDouble;-><init>()V

    return-object p0

    :cond_d
    const/4 v2, 0x3

    .line 78
    new-array v5, v2, [B

    fill-array-data v5, :array_1

    .line 79
    invoke-virtual {p0, v5, v0}, Lcom/reandroid/dex/smali/SmaliReader;->startsWith([BI)Z

    move-result v5

    if-eqz v5, :cond_f

    add-int/2addr v2, v0

    .line 80
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result p0

    if-ne p0, v3, :cond_e

    .line 82
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueFloat;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueFloat;-><init>()V

    return-object p0

    .line 84
    :cond_e
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueDouble;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueDouble;-><init>()V

    return-object p0

    :cond_f
    const/16 v0, 0x39

    if-gt v1, v0, :cond_11

    if-lt v1, v4, :cond_11

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->indexOfWhiteSpaceOrComment()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result p0

    if-ne p0, v3, :cond_10

    .line 89
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueFloat;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueFloat;-><init>()V

    return-object p0

    .line 91
    :cond_10
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueDouble;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueDouble;-><init>()V

    return-object p0

    .line 93
    :cond_11
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueSectionData;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueSectionData;-><init>()V

    return-object p0

    .line 51
    :cond_12
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueBoolean;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueBoolean;-><init>()V

    return-object p0

    nop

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

.method public static createForField(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/smali/model/SmaliValue;
    .locals 3

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->isTypeArray()Z

    move-result v0

    if-nez v0, :cond_8

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->isPrimitive()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 100
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_I:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 101
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueInteger;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;-><init>()V

    return-object p0

    .line 102
    :cond_0
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_J:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 103
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueLong;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueLong;-><init>()V

    return-object p0

    .line 104
    :cond_1
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_D:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 105
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueDouble;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueDouble;-><init>()V

    return-object p0

    .line 106
    :cond_2
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_F:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 107
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueFloat;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueFloat;-><init>()V

    return-object p0

    .line 108
    :cond_3
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_S:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 109
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueShort;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueShort;-><init>()V

    return-object p0

    .line 110
    :cond_4
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_B:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 111
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueByte;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueByte;-><init>()V

    return-object p0

    .line 112
    :cond_5
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_C:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 113
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueChar;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueChar;-><init>()V

    return-object p0

    .line 114
    :cond_6
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_Z:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 115
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueBoolean;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueBoolean;-><init>()V

    return-object p0

    .line 117
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Undefined: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 99
    :cond_8
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueNull;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueNull;-><init>()V

    return-object p0
.end method

.method public static createForValue(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/smali/model/SmaliValue;
    .locals 1

    .line 123
    invoke-static {p0}, Lcom/reandroid/dex/smali/model/SmaliValueFactory;->initializeForValue(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/smali/model/SmaliValue;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 125
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliValue;->setKey(Lcom/reandroid/dex/key/Key;)V

    :cond_0
    return-object v0
.end method

.method public static initializeForValue(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/smali/model/SmaliValue;
    .locals 4

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 133
    :cond_0
    instance-of v0, p0, Lcom/reandroid/dex/key/PrimitiveKey;

    const-string v1, ", "

    if-eqz v0, :cond_a

    .line 134
    move-object v0, p0

    check-cast v0, Lcom/reandroid/dex/key/PrimitiveKey;

    .line 135
    invoke-virtual {v0}, Lcom/reandroid/dex/key/PrimitiveKey;->isX()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 136
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueX;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueX;-><init>()V

    return-object p0

    .line 137
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/dex/key/PrimitiveKey;->isBoolean()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 138
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueBoolean;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueBoolean;-><init>()V

    return-object p0

    .line 139
    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/dex/key/PrimitiveKey;->isByte()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 140
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueByte;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueByte;-><init>()V

    return-object p0

    .line 141
    :cond_3
    invoke-virtual {v0}, Lcom/reandroid/dex/key/PrimitiveKey;->isChar()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 142
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueChar;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueChar;-><init>()V

    return-object p0

    .line 143
    :cond_4
    invoke-virtual {v0}, Lcom/reandroid/dex/key/PrimitiveKey;->isDouble()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 144
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueDouble;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueDouble;-><init>()V

    return-object p0

    .line 145
    :cond_5
    invoke-virtual {v0}, Lcom/reandroid/dex/key/PrimitiveKey;->isFloat()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 146
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueFloat;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueFloat;-><init>()V

    return-object p0

    .line 147
    :cond_6
    invoke-virtual {v0}, Lcom/reandroid/dex/key/PrimitiveKey;->isInteger()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 148
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueInteger;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;-><init>()V

    return-object p0

    .line 149
    :cond_7
    invoke-virtual {v0}, Lcom/reandroid/dex/key/PrimitiveKey;->isLong()Z

    move-result v2

    if-eqz v2, :cond_8

    .line 150
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueLong;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueLong;-><init>()V

    return-object p0

    .line 151
    :cond_8
    invoke-virtual {v0}, Lcom/reandroid/dex/key/PrimitiveKey;->isShort()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 152
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueShort;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueShort;-><init>()V

    return-object p0

    .line 154
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unknown primitive key: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 156
    :cond_a
    instance-of v0, p0, Lcom/reandroid/dex/key/StringKey;

    if-nez v0, :cond_f

    instance-of v0, p0, Lcom/reandroid/dex/key/TypeKey;

    if-nez v0, :cond_f

    instance-of v0, p0, Lcom/reandroid/dex/key/MethodKey;

    if-nez v0, :cond_f

    instance-of v0, p0, Lcom/reandroid/dex/key/MethodHandleKey;

    if-nez v0, :cond_f

    .line 161
    instance-of v0, p0, Lcom/reandroid/dex/key/FieldKey;

    if-eqz v0, :cond_b

    .line 162
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueEnum;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueEnum;-><init>()V

    return-object p0

    .line 163
    :cond_b
    instance-of v0, p0, Lcom/reandroid/dex/key/ArrayValueKey;

    if-eqz v0, :cond_c

    .line 164
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueArray;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueArray;-><init>()V

    return-object p0

    .line 165
    :cond_c
    instance-of v0, p0, Lcom/reandroid/dex/key/AnnotationItemKey;

    if-eqz v0, :cond_d

    .line 166
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueAnnotation;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueAnnotation;-><init>()V

    return-object p0

    .line 167
    :cond_d
    instance-of v0, p0, Lcom/reandroid/dex/key/NullValueKey;

    if-eqz v0, :cond_e

    .line 168
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueNull;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueNull;-><init>()V

    return-object p0

    .line 170
    :cond_e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Undefined key: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 160
    :cond_f
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueSectionData;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueSectionData;-><init>()V

    return-object p0
.end method

.method public static valueNumberFor(Lcom/reandroid/dex/key/PrimitiveKey;)Lcom/reandroid/dex/smali/model/SmaliValueNumber;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/PrimitiveKey;",
            ")",
            "Lcom/reandroid/dex/smali/model/SmaliValueNumber<",
            "*>;"
        }
    .end annotation

    .line 176
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->isByte()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 177
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueByte;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueByte;-><init>()V

    return-object p0

    .line 179
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->isShort()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 180
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueShort;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueShort;-><init>()V

    return-object p0

    .line 182
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->isInteger()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 183
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueInteger;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;-><init>()V

    return-object p0

    .line 185
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->isLong()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 186
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueLong;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueLong;-><init>()V

    return-object p0

    .line 188
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->isX()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 189
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueLong;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueLong;-><init>()V

    return-object p0

    .line 191
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown primitive key type: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 192
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static valueNumberForWidth(I)Lcom/reandroid/dex/smali/model/SmaliValueNumber;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/reandroid/dex/smali/model/SmaliValueNumber<",
            "*>;"
        }
    .end annotation

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    .line 196
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueByte;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueByte;-><init>()V

    return-object p0

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    .line 199
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueShort;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueShort;-><init>()V

    return-object p0

    :cond_1
    const/4 v0, 0x4

    if-ne p0, v0, :cond_2

    .line 202
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueInteger;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;-><init>()V

    return-object p0

    :cond_2
    const/16 v0, 0x8

    if-ne p0, v0, :cond_3

    .line 205
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueLong;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueLong;-><init>()V

    return-object p0

    :cond_3
    if-ltz p0, :cond_4

    if-ge p0, v0, :cond_4

    .line 208
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliValueX;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValueX;-><init>()V

    return-object p0

    .line 210
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown width: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
