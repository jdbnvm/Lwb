.class final Lcom/inject/MemTool;
.super Ljava/lang/Object;
.source "MemTool.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/inject/MemTool$Cancel;,
        Lcom/inject/MemTool$Progress;
    }
.end annotation


# static fields
.field private static final CHUNK:I = 0x100000

.field static final LIMIT:I = 0x493e0

.field static final OP_CHANGED:I = 0x4

.field static final OP_DEC:I = 0x7

.field static final OP_EQ:I = 0x0

.field static final OP_GT:I = 0x1

.field static final OP_INC:I = 0x6

.field static final OP_LT:I = 0x2

.field static final OP_RANGE:I = 0x3

.field static final OP_UNCHANGED:I = 0x5

.field static final T_BYTE:I = 0x0

.field static final T_DOUBLE:I = 0x4

.field static final T_DWORD:I = 0x1

.field static final T_FLOAT:I = 0x3

.field static final T_QWORD:I = 0x2


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    return-void
.end method

.method static decode(Ljava/nio/ByteBuffer;II)D
    .locals 0

    .line 133
    packed-switch p2, :pswitch_data_0

    .line 138
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->getDouble(I)D

    move-result-wide p0

    return-wide p0

    .line 137
    :pswitch_0
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result p0

    float-to-double p0, p0

    return-wide p0

    .line 136
    :pswitch_1
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide p0

    long-to-double p0, p0

    return-wide p0

    .line 135
    :pswitch_2
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p0

    int-to-double p0, p0

    return-wide p0

    .line 134
    :pswitch_3
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p0

    int-to-double p0, p0

    return-wide p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static encode(ID)[B
    .locals 2

    .line 107
    const/16 v0, 0x8

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 108
    packed-switch p0, :pswitch_data_0

    .line 122
    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->putDouble(D)Ljava/nio/ByteBuffer;

    goto :goto_0

    .line 119
    :pswitch_0
    double-to-float p1, p1

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 120
    goto :goto_0

    .line 116
    :pswitch_1
    double-to-long p1, p1

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 117
    goto :goto_0

    .line 113
    :pswitch_2
    double-to-long p1, p1

    long-to-int p2, p1

    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 114
    goto :goto_0

    .line 110
    :pswitch_3
    double-to-long p1, p1

    long-to-int p2, p1

    int-to-byte p1, p2

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 111
    nop

    .line 125
    :goto_0
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    .line 126
    invoke-static {p0}, Lcom/inject/MemTool;->sizeOf(I)I

    move-result p0

    .line 127
    new-array p2, p0, [B

    .line 128
    const/4 v0, 0x0

    invoke-static {p1, v0, p2, v0, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 129
    return-object p2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static formatValue(ID)Ljava/lang/String;
    .locals 1

    .line 101
    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    double-to-float p0, p1

    invoke-static {p0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 102
    :cond_0
    const/4 v0, 0x4

    if-ne p0, v0, :cond_1

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 103
    :cond_1
    double-to-long p0, p1

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static isCompare(I)Z
    .locals 1

    .line 42
    const/4 v0, 0x4

    if-lt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static isFloat(I)Z
    .locals 1

    .line 79
    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    const/4 v0, 0x4

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    :goto_0
    return p0
.end method

.method static match(DDDID)Z
    .locals 2

    .line 143
    const/4 v0, 0x1

    const/4 v1, 0x0

    packed-switch p6, :pswitch_data_0

    .line 161
    return v1

    .line 159
    :pswitch_0
    cmpg-double p2, p0, p7

    if-ltz p2, :cond_0

    const/4 v0, 0x0

    :cond_0
    return v0

    .line 157
    :pswitch_1
    cmpl-double p2, p0, p7

    if-gtz p2, :cond_1

    const/4 v0, 0x0

    :cond_1
    return v0

    .line 155
    :pswitch_2
    cmpl-double p2, p0, p7

    if-eqz p2, :cond_2

    const/4 v0, 0x0

    :cond_2
    return v0

    .line 153
    :pswitch_3
    cmpl-double p2, p0, p7

    if-nez p2, :cond_3

    const/4 v0, 0x0

    :cond_3
    return v0

    .line 151
    :pswitch_4
    cmpl-double p6, p0, p2

    if-ltz p6, :cond_4

    cmpg-double p2, p0, p4

    if-gtz p2, :cond_4

    goto :goto_0

    :cond_4
    const/4 v0, 0x0

    :goto_0
    return v0

    .line 149
    :pswitch_5
    cmpg-double p4, p0, p2

    if-ltz p4, :cond_5

    const/4 v0, 0x0

    :cond_5
    return v0

    .line 147
    :pswitch_6
    cmpl-double p4, p0, p2

    if-gtz p4, :cond_6

    const/4 v0, 0x0

    :cond_6
    return v0

    .line 145
    :pswitch_7
    cmpl-double p4, p0, p2

    if-eqz p4, :cond_7

    const/4 v0, 0x0

    :cond_7
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static needValue(I)Z
    .locals 2

    .line 38
    const/4 v0, 0x1

    if-eqz p0, :cond_0

    if-eq p0, v0, :cond_0

    const/4 v1, 0x2

    if-eq p0, v1, :cond_0

    const/4 v1, 0x3

    if-eq p0, v1, :cond_0

    const/4 v0, 0x0

    :cond_0
    return v0
.end method

.method static opName(I)Ljava/lang/String;
    .locals 0

    .line 46
    packed-switch p0, :pswitch_data_0

    .line 54
    const-string p0, "\u51cf\u5c0f"

    return-object p0

    .line 53
    :pswitch_0
    const-string p0, "\u589e\u5927"

    return-object p0

    .line 52
    :pswitch_1
    const-string p0, "\u672a\u53d8"

    return-object p0

    .line 51
    :pswitch_2
    const-string p0, "\u53d8\u5316"

    return-object p0

    .line 50
    :pswitch_3
    const-string p0, "\u533a\u95f4"

    return-object p0

    .line 49
    :pswitch_4
    const-string p0, "\u5c0f\u4e8e"

    return-object p0

    .line 48
    :pswitch_5
    const-string p0, "\u5927\u4e8e"

    return-object p0

    .line 47
    :pswitch_6
    const-string p0, "\u7b49\u4e8e"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static parseValue(ILjava/lang/String;)D
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NumberFormatException;
        }
    .end annotation

    .line 83
    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 84
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    .line 85
    invoke-static {p0}, Lcom/inject/MemTool;->isFloat(I)Z

    move-result v0

    const/4 v1, 0x3

    if-eqz v0, :cond_2

    .line 86
    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2

    .line 87
    if-ne p0, v1, :cond_1

    double-to-float p0, v2

    float-to-double v2, p0

    :cond_1
    return-wide v2

    .line 90
    :cond_2
    const-string p0, "0x"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    const/16 v0, 0x10

    if-nez p0, :cond_4

    const-string p0, "0X"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_4

    .line 92
    const-string p0, "-0x"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_3

    const-string p0, "-0X"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_3

    .line 95
    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0

    goto :goto_1

    .line 93
    :cond_3
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide p0

    neg-long p0, p0

    goto :goto_1

    .line 91
    :cond_4
    const/4 p0, 0x2

    invoke-virtual {p1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide p0

    .line 97
    :goto_1
    long-to-double p0, p0

    return-wide p0

    .line 84
    :cond_5
    new-instance p0, Ljava/lang/NumberFormatException;

    const-string p1, "\u7a7a"

    invoke-direct {p0, p1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static readAsString(IJ)Ljava/lang/String;
    .locals 3

    .line 267
    invoke-static {p0}, Lcom/inject/MemTool;->sizeOf(I)I

    move-result v0

    .line 268
    new-array v1, v0, [B

    .line 269
    const/4 v2, 0x0

    invoke-static {p1, p2, v1, v2, v0}, Lcom/inject/Mem;->nativeRead(J[BII)I

    move-result p1

    if-eq p1, v0, :cond_0

    const-string p0, "?"

    return-object p0

    .line 270
    :cond_0
    invoke-static {v1, v2, v0}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p1

    sget-object p2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {p1, v2, p0}, Lcom/inject/MemTool;->decode(Ljava/nio/ByteBuffer;II)D

    move-result-wide p1

    .line 271
    invoke-static {p0, p1, p2}, Lcom/inject/MemTool;->formatValue(ID)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static refine(IDDI[J[D[I[D)[J
    .locals 30

    .line 226
    move-object/from16 v0, p6

    move-object/from16 v1, p7

    invoke-static/range {p0 .. p0}, Lcom/inject/MemTool;->sizeOf(I)I

    move-result v2

    .line 227
    if-eqz v0, :cond_c

    array-length v4, v0

    if-nez v4, :cond_0

    const/4 v3, 0x0

    goto/16 :goto_4

    .line 228
    :cond_0
    array-length v4, v0

    new-array v4, v4, [J

    .line 229
    nop

    .line 231
    const/high16 v5, 0x10000

    new-array v6, v5, [B

    .line 232
    invoke-static {v6}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v7

    sget-object v8, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 233
    nop

    .line 234
    nop

    .line 235
    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, -0x1

    const/4 v14, 0x0

    :goto_0
    array-length v15, v0

    if-ge v10, v15, :cond_b

    .line 236
    aget-wide v15, v0, v10

    .line 237
    const-wide/16 v17, 0x0

    cmp-long v19, v15, v17

    if-gtz v19, :cond_1

    move/from16 v3, p0

    move-object/from16 v20, v4

    goto/16 :goto_3

    .line 238
    :cond_1
    cmp-long v19, v12, v17

    if-ltz v19, :cond_2

    cmp-long v17, v15, v12

    if-ltz v17, :cond_2

    int-to-long v8, v2

    add-long/2addr v8, v15

    move-object/from16 v20, v4

    int-to-long v3, v14

    add-long/2addr v3, v12

    cmp-long v21, v8, v3

    if-lez v21, :cond_4

    goto :goto_1

    :cond_2
    move-object/from16 v20, v4

    .line 239
    :goto_1
    const-wide/16 v3, -0x1000

    and-long v12, v15, v3

    .line 240
    const/4 v3, 0x0

    invoke-static {v12, v13, v6, v3, v5}, Lcom/inject/Mem;->nativeRead(J[BII)I

    move-result v4

    .line 241
    sub-long v8, v15, v12

    long-to-int v3, v8

    add-int/2addr v3, v2

    if-ge v4, v3, :cond_3

    .line 242
    nop

    .line 243
    const-wide/16 v12, -0x1

    move/from16 v3, p0

    goto :goto_3

    .line 245
    :cond_3
    nop

    .line 246
    move v14, v4

    .line 248
    :cond_4
    sub-long v3, v15, v12

    long-to-int v4, v3

    .line 249
    if-ltz v4, :cond_9

    add-int v3, v4, v2

    if-le v3, v14, :cond_5

    move/from16 v3, p0

    goto :goto_3

    .line 250
    :cond_5
    move/from16 v3, p0

    invoke-static {v7, v4, v3}, Lcom/inject/MemTool;->decode(Ljava/nio/ByteBuffer;II)D

    move-result-wide v21

    .line 251
    if-eqz v1, :cond_6

    array-length v4, v1

    if-ge v10, v4, :cond_6

    aget-wide v8, v1, v10

    goto :goto_2

    :cond_6
    const-wide/high16 v8, 0x7ff8000000000000L    # Double.NaN

    :goto_2
    move-wide/from16 v28, v8

    .line 252
    if-eqz p8, :cond_7

    .line 253
    const/16 v19, 0x0

    aget v4, p8, v19

    const/4 v8, 0x1

    add-int/2addr v4, v8

    aput v4, p8, v19

    .line 254
    cmpl-double v4, v28, v21

    if-nez v4, :cond_7

    aget v4, p8, v8

    add-int/2addr v4, v8

    aput v4, p8, v8

    .line 256
    :cond_7
    move-wide/from16 v23, p1

    move-wide/from16 v25, p3

    move/from16 v27, p5

    invoke-static/range {v21 .. v29}, Lcom/inject/MemTool;->match(DDDID)Z

    move-result v4

    if-eqz v4, :cond_a

    .line 257
    if-eqz p9, :cond_8

    aput-wide v21, p9, v11

    .line 258
    :cond_8
    add-int/lit8 v4, v11, 0x1

    aput-wide v15, v20, v11

    move v11, v4

    goto :goto_3

    .line 249
    :cond_9
    move/from16 v3, p0

    .line 235
    :cond_a
    :goto_3
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v4, v20

    goto/16 :goto_0

    .line 261
    :cond_b
    move-object/from16 v20, v4

    new-array v0, v11, [J

    .line 262
    move-object/from16 v1, v20

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 263
    return-object v0

    .line 227
    :cond_c
    const/4 v3, 0x0

    :goto_4
    new-array v0, v3, [J

    return-object v0
.end method

.method static search(IDDILcom/inject/MemTool$Progress;Lcom/inject/MemTool$Cancel;I[I[D)[J
    .locals 28

    .line 168
    move-object/from16 v0, p6

    move/from16 v1, p8

    invoke-static/range {p0 .. p0}, Lcom/inject/MemTool;->sizeOf(I)I

    move-result v2

    .line 169
    new-array v3, v1, [J

    .line 170
    nop

    .line 171
    nop

    .line 172
    const/high16 v4, 0x100000

    new-array v4, v4, [B

    .line 173
    nop

    .line 174
    invoke-static {}, Lcom/inject/Mem;->ranges()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    const/4 v11, 0x1

    if-eqz v10, :cond_a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [J

    .line 175
    add-int/lit8 v7, v7, 0x1

    .line 176
    aget-wide v12, v10, v6

    .line 177
    :goto_1
    aget-wide v14, v10, v11

    cmp-long v16, v12, v14

    if-gez v16, :cond_8

    if-ge v9, v1, :cond_8

    .line 178
    if-eqz p7, :cond_1

    invoke-interface/range {p7 .. p7}, Lcom/inject/MemTool$Cancel;->cancelled()Z

    move-result v14

    if-eqz v14, :cond_1

    .line 179
    if-eqz p9, :cond_0

    .line 180
    aput v7, p9, v6

    .line 181
    aput v8, p9, v11

    .line 183
    :cond_0
    invoke-static {v3, v9}, Lcom/inject/MemTool;->trim([JI)[J

    move-result-object v0

    return-object v0

    .line 185
    :cond_1
    aget-wide v14, v10, v11

    sub-long/2addr v14, v12

    move/from16 v17, v7

    const-wide/32 v6, 0x100000

    invoke-static {v6, v7, v14, v15}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v7, v6

    .line 186
    rem-int v6, v7, v2

    sub-int/2addr v7, v6

    .line 187
    if-gtz v7, :cond_2

    move/from16 v11, p0

    move-object/from16 v20, v4

    move-object/from16 v21, v5

    const/16 v18, 0x1

    goto/16 :goto_4

    .line 188
    :cond_2
    const/4 v6, 0x0

    invoke-static {v12, v13, v4, v6, v7}, Lcom/inject/Mem;->nativeRead(J[BII)I

    move-result v14

    .line 189
    if-eq v14, v7, :cond_3

    .line 190
    int-to-long v14, v7

    add-long/2addr v12, v14

    .line 191
    move/from16 v7, v17

    goto :goto_1

    .line 193
    :cond_3
    invoke-static {v4, v6, v7}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v14

    sget-object v6, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v14, v6}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v6

    .line 194
    move v14, v9

    const/4 v9, 0x0

    :goto_2
    add-int v15, v9, v2

    if-gt v15, v7, :cond_6

    if-ge v14, v1, :cond_6

    .line 195
    const/16 v18, 0x1

    move/from16 v11, p0

    invoke-static {v6, v9, v11}, Lcom/inject/MemTool;->decode(Ljava/nio/ByteBuffer;II)D

    move-result-wide v19

    .line 196
    const-wide/16 v26, 0x0

    move-wide/from16 v21, p1

    move-wide/from16 v23, p3

    move/from16 v25, p5

    invoke-static/range {v19 .. v27}, Lcom/inject/MemTool;->match(DDDID)Z

    move-result v26

    if-eqz v26, :cond_5

    .line 197
    if-eqz p10, :cond_4

    aput-wide v19, p10, v14

    .line 198
    :cond_4
    add-int/lit8 v19, v14, 0x1

    move-object/from16 v20, v4

    move-object/from16 v21, v5

    int-to-long v4, v9

    add-long/2addr v4, v12

    aput-wide v4, v3, v14

    move/from16 v14, v19

    goto :goto_3

    .line 196
    :cond_5
    move-object/from16 v20, v4

    move-object/from16 v21, v5

    .line 194
    :goto_3
    move v9, v15

    move-object/from16 v4, v20

    move-object/from16 v5, v21

    const/4 v11, 0x1

    goto :goto_2

    :cond_6
    move/from16 v11, p0

    move-object/from16 v20, v4

    move-object/from16 v21, v5

    const/16 v18, 0x1

    .line 201
    int-to-long v4, v7

    add-long/2addr v12, v4

    .line 202
    add-int/2addr v8, v7

    .line 203
    if-eqz v0, :cond_7

    const/high16 v4, 0x2000000

    rem-int v4, v8, v4

    if-ge v4, v7, :cond_7

    .line 204
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5df2\u626b\u63cf "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    shr-int/lit8 v5, v8, 0x14

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " MB\uff0c\u547d\u4e2d "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Lcom/inject/MemTool$Progress;->onProgress(Ljava/lang/String;)V

    .line 206
    :cond_7
    move v9, v14

    move/from16 v7, v17

    move-object/from16 v4, v20

    move-object/from16 v5, v21

    const/4 v6, 0x0

    const/4 v11, 0x1

    goto/16 :goto_1

    .line 177
    :cond_8
    move/from16 v11, p0

    move-object/from16 v20, v4

    move-object/from16 v21, v5

    move/from16 v17, v7

    const/16 v18, 0x1

    .line 207
    :goto_4
    if-lt v9, v1, :cond_9

    move/from16 v7, v17

    goto :goto_5

    .line 208
    :cond_9
    move/from16 v7, v17

    move-object/from16 v4, v20

    move-object/from16 v5, v21

    const/4 v6, 0x0

    goto/16 :goto_0

    .line 174
    :cond_a
    const/16 v18, 0x1

    .line 209
    :goto_5
    if-eqz p9, :cond_b

    .line 210
    const/16 v16, 0x0

    aput v7, p9, v16

    .line 211
    aput v8, p9, v18

    .line 213
    :cond_b
    if-eqz v0, :cond_c

    .line 214
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u626b\u63cf\u5b8c\u6210\uff1a\u5171 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    shr-int/lit8 v8, v8, 0x14

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " MB / "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a\u533a\u95f4\uff0c\u547d\u4e2d "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/inject/MemTool$Progress;->onProgress(Ljava/lang/String;)V

    .line 216
    :cond_c
    invoke-static {v3, v9}, Lcom/inject/MemTool;->trim([JI)[J

    move-result-object v0

    return-object v0
.end method

.method static sizeOf(I)I
    .locals 2

    .line 59
    const/16 v0, 0x8

    const/4 v1, 0x4

    packed-switch p0, :pswitch_data_0

    .line 64
    :pswitch_0
    return v0

    .line 63
    :pswitch_1
    return v0

    .line 62
    :pswitch_2
    return v1

    .line 61
    :pswitch_3
    return v1

    .line 60
    :pswitch_4
    const/4 p0, 0x1

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private static trim([JI)[J
    .locals 2

    .line 279
    array-length v0, p0

    if-ne p1, v0, :cond_0

    return-object p0

    .line 280
    :cond_0
    new-array v0, p1, [J

    .line 281
    const/4 v1, 0x0

    invoke-static {p0, v1, v0, v1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 282
    return-object v0
.end method

.method static typeName(I)Ljava/lang/String;
    .locals 0

    .line 69
    packed-switch p0, :pswitch_data_0

    .line 74
    const-string p0, "DOUBLE"

    return-object p0

    .line 73
    :pswitch_0
    const-string p0, "FLOAT"

    return-object p0

    .line 72
    :pswitch_1
    const-string p0, "QWORD"

    return-object p0

    .line 71
    :pswitch_2
    const-string p0, "DWORD"

    return-object p0

    .line 70
    :pswitch_3
    const-string p0, "BYTE"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static writeValue(IJD)Z
    .locals 0

    .line 275
    invoke-static {p0, p3, p4}, Lcom/inject/MemTool;->encode(ID)[B

    move-result-object p0

    invoke-static {p1, p2, p0}, Lcom/inject/Mem;->write(J[B)Z

    move-result p0

    return p0
.end method
