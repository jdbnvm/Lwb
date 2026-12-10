.class Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;
.super Lorg/jf/dexlib2/dexbacked/util/VariableSizeLookaheadIterator;
.source "DebugInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/dexlib2/dexbacked/util/VariableSizeLookaheadIterator<",
        "Lorg/jf/dexlib2/iface/debug/DebugItem;",
        ">;"
    }
.end annotation


# instance fields
.field private codeAddress:I

.field private lineNumber:I

.field final synthetic this$0:Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl;

.field final synthetic val$lineNumberStart:I

.field final synthetic val$locals:[Lorg/jf/dexlib2/iface/debug/LocalInfo;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl;Lorg/jf/dexlib2/dexbacked/DexBuffer;II[Lorg/jf/dexlib2/iface/debug/LocalInfo;)V
    .locals 0

    .line 174
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->this$0:Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl;

    iput p4, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->val$lineNumberStart:I

    iput-object p5, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->val$locals:[Lorg/jf/dexlib2/iface/debug/LocalInfo;

    invoke-direct {p0, p2, p3}, Lorg/jf/dexlib2/dexbacked/util/VariableSizeLookaheadIterator;-><init>(Lorg/jf/dexlib2/dexbacked/DexBuffer;I)V

    const/4 p1, 0x0

    .line 175
    iput p1, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->codeAddress:I

    .line 176
    iput p4, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->lineNumber:I

    return-void
.end method


# virtual methods
.method protected bridge synthetic readNextItem(Lorg/jf/dexlib2/dexbacked/DexReader;)Ljava/lang/Object;
    .locals 0

    .line 174
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->readNextItem(Lorg/jf/dexlib2/dexbacked/DexReader;)Lorg/jf/dexlib2/iface/debug/DebugItem;

    move-result-object p0

    return-object p0
.end method

.method protected readNextItem(Lorg/jf/dexlib2/dexbacked/DexReader;)Lorg/jf/dexlib2/iface/debug/DebugItem;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/dexbacked/DexReader<",
            "*>;)",
            "Lorg/jf/dexlib2/iface/debug/DebugItem;"
        }
    .end annotation

    .line 181
    :goto_0
    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/DexReader;->readUbyte()I

    move-result v0

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_0

    add-int/lit8 v0, v0, -0xa

    .line 276
    iget p1, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->codeAddress:I

    div-int/lit8 v1, v0, 0xf

    add-int/2addr p1, v1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->codeAddress:I

    .line 277
    iget p1, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->lineNumber:I

    rem-int/lit8 v0, v0, 0xf

    add-int/lit8 v0, v0, -0x4

    add-int/2addr p1, v0

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->lineNumber:I

    .line 278
    new-instance p1, Lorg/jf/dexlib2/immutable/debug/ImmutableLineNumber;

    iget v0, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->codeAddress:I

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->lineNumber:I

    invoke-direct {p1, v0, p0}, Lorg/jf/dexlib2/immutable/debug/ImmutableLineNumber;-><init>(II)V

    return-object p1

    .line 270
    :pswitch_0
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->this$0:Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl;

    iget-object v0, v0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getStringSection()Ljava/util/List;

    move-result-object v0

    .line 271
    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result p1

    sub-int/2addr p1, v1

    .line 270
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 272
    new-instance v0, Lorg/jf/dexlib2/immutable/debug/ImmutableSetSourceFile;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->codeAddress:I

    invoke-direct {v0, p0, p1}, Lorg/jf/dexlib2/immutable/debug/ImmutableSetSourceFile;-><init>(ILjava/lang/String;)V

    return-object v0

    .line 267
    :pswitch_1
    new-instance p1, Lorg/jf/dexlib2/immutable/debug/ImmutableEpilogueBegin;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->codeAddress:I

    invoke-direct {p1, p0}, Lorg/jf/dexlib2/immutable/debug/ImmutableEpilogueBegin;-><init>(I)V

    return-object p1

    .line 264
    :pswitch_2
    new-instance p1, Lorg/jf/dexlib2/immutable/debug/ImmutablePrologueEnd;

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->codeAddress:I

    invoke-direct {p1, p0}, Lorg/jf/dexlib2/immutable/debug/ImmutablePrologueEnd;-><init>(I)V

    return-object p1

    .line 248
    :pswitch_3
    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result v2

    if-ltz v2, :cond_0

    .line 250
    iget-object p1, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->val$locals:[Lorg/jf/dexlib2/iface/debug/LocalInfo;

    array-length v0, p1

    if-ge v2, v0, :cond_0

    .line 251
    aget-object p1, p1, v2

    goto :goto_1

    .line 253
    :cond_0
    invoke-static {}, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl;->access$100()Lorg/jf/dexlib2/iface/debug/LocalInfo;

    move-result-object p1

    .line 255
    :goto_1
    new-instance v0, Lorg/jf/dexlib2/immutable/debug/ImmutableRestartLocal;

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->codeAddress:I

    .line 256
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/debug/LocalInfo;->getName()Ljava/lang/String;

    move-result-object v3

    .line 257
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/debug/LocalInfo;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/debug/LocalInfo;->getSignature()Ljava/lang/String;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lorg/jf/dexlib2/immutable/debug/ImmutableRestartLocal;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    if-ltz v2, :cond_1

    .line 258
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->val$locals:[Lorg/jf/dexlib2/iface/debug/LocalInfo;

    array-length p1, p0

    if-ge v2, p1, :cond_1

    .line 259
    aput-object v0, p0, v2

    :cond_1
    return-object v0

    .line 221
    :pswitch_4
    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result v5

    const/4 p1, 0x0

    if-ltz v5, :cond_2

    .line 225
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->val$locals:[Lorg/jf/dexlib2/iface/debug/LocalInfo;

    array-length v2, v0

    if-ge v5, v2, :cond_2

    .line 226
    aget-object v0, v0, v5

    goto :goto_2

    .line 228
    :cond_2
    invoke-static {}, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl;->access$100()Lorg/jf/dexlib2/iface/debug/LocalInfo;

    move-result-object v0

    move v1, p1

    .line 232
    :goto_2
    instance-of v2, v0, Lorg/jf/dexlib2/iface/debug/EndLocal;

    if-eqz v2, :cond_3

    .line 233
    invoke-static {}, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl;->access$100()Lorg/jf/dexlib2/iface/debug/LocalInfo;

    move-result-object v0

    goto :goto_3

    :cond_3
    move p1, v1

    .line 239
    :goto_3
    new-instance v3, Lorg/jf/dexlib2/immutable/debug/ImmutableEndLocal;

    iget v4, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->codeAddress:I

    .line 240
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/debug/LocalInfo;->getName()Ljava/lang/String;

    move-result-object v6

    .line 241
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/debug/LocalInfo;->getType()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/debug/LocalInfo;->getSignature()Ljava/lang/String;

    move-result-object v8

    invoke-direct/range {v3 .. v8}, Lorg/jf/dexlib2/immutable/debug/ImmutableEndLocal;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_4

    .line 243
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->val$locals:[Lorg/jf/dexlib2/iface/debug/LocalInfo;

    aput-object v3, p0, v5

    :cond_4
    return-object v3

    .line 208
    :pswitch_5
    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result v8

    .line 209
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->this$0:Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl;

    iget-object v0, v0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getStringSection()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Ljava/lang/String;

    .line 210
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->this$0:Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl;

    iget-object v0, v0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getTypeSection()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Ljava/lang/String;

    .line 211
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->this$0:Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl;

    iget-object v0, v0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getStringSection()Ljava/util/List;

    move-result-object v0

    .line 212
    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result p1

    sub-int/2addr p1, v1

    .line 211
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v11, p1

    check-cast v11, Ljava/lang/String;

    .line 213
    new-instance v6, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;

    iget v7, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->codeAddress:I

    invoke-direct/range {v6 .. v11}, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    if-ltz v8, :cond_5

    .line 215
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->val$locals:[Lorg/jf/dexlib2/iface/debug/LocalInfo;

    array-length p1, p0

    if-ge v8, p1, :cond_5

    .line 216
    aput-object v6, p0, v8

    :cond_5
    return-object v6

    .line 197
    :pswitch_6
    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result v2

    .line 198
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->this$0:Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl;

    iget-object v0, v0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getStringSection()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/lang/String;

    .line 199
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->this$0:Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl;

    iget-object v0, v0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getTypeSection()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result p1

    sub-int/2addr p1, v1

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v4, p1

    check-cast v4, Ljava/lang/String;

    .line 200
    new-instance v0, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->codeAddress:I

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    if-ltz v2, :cond_6

    .line 202
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->val$locals:[Lorg/jf/dexlib2/iface/debug/LocalInfo;

    array-length p1, p0

    if-ge v2, p1, :cond_6

    .line 203
    aput-object v0, p0, v2

    :cond_6
    return-object v0

    .line 192
    :pswitch_7
    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSleb128()I

    move-result v0

    .line 193
    iget v1, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->lineNumber:I

    add-int/2addr v1, v0

    iput v1, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->lineNumber:I

    goto/16 :goto_0

    .line 187
    :pswitch_8
    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result v0

    .line 188
    iget v1, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->codeAddress:I

    add-int/2addr v1, v0

    iput v1, p0, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->codeAddress:I

    goto/16 :goto_0

    .line 184
    :pswitch_9
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$3;->endOfData()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/iface/debug/DebugItem;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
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
