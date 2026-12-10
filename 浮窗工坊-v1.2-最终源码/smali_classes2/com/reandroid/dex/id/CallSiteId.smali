.class public Lcom/reandroid/dex/id/CallSiteId;
.super Lcom/reandroid/dex/id/IdItem;
.source "CallSiteId.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/id/IdItem;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/id/CallSiteId;",
        ">;"
    }
.end annotation


# static fields
.field private static final METHOD_HANDLE_INDEX:I = 0x0

.field private static final NAME_INDEX:I = 0x1

.field public static final NAME_PREFIX:Ljava/lang/String;

.field private static final TYPE_INDEX:I = 0x2


# instance fields
.field private final encodedArrayReference:Lcom/reandroid/dex/reference/DataItemIndirectReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/reference/DataItemIndirectReference<",
            "Lcom/reandroid/dex/data/EncodedArray;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 287
    const-string v0, "call_site_"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/id/CallSiteId;->NAME_PREFIX:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    const/4 v0, 0x4

    .line 41
    invoke-direct {p0, v0}, Lcom/reandroid/dex/id/IdItem;-><init>(I)V

    .line 42
    new-instance v0, Lcom/reandroid/dex/reference/DataItemIndirectReference;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->ENCODED_ARRAY:Lcom/reandroid/dex/sections/SectionType;

    const/4 v2, 0x0

    sget v3, Lcom/reandroid/dex/base/UsageMarker;->USAGE_CALL_SITE:I

    invoke-direct {v0, v1, p0, v2, v3}, Lcom/reandroid/dex/reference/DataItemIndirectReference;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/common/SectionItem;II)V

    iput-object v0, p0, Lcom/reandroid/dex/id/CallSiteId;->encodedArrayReference:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    return-void
.end method

.method private getValue(Lcom/reandroid/dex/sections/SectionType;I)Lcom/reandroid/dex/id/IdItem;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/id/IdItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;I)TT1;"
        }
    .end annotation

    .line 167
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getEncodedArray()Lcom/reandroid/dex/data/EncodedArray;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 171
    :cond_0
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/data/EncodedArray;->get(I)Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p0

    .line 172
    instance-of p2, p0, Lcom/reandroid/dex/value/SectionValue;

    if-nez p2, :cond_1

    return-object v0

    .line 175
    :cond_1
    check-cast p0, Lcom/reandroid/dex/value/SectionValue;

    if-eqz p1, :cond_2

    .line 176
    invoke-virtual {p0}, Lcom/reandroid/dex/value/SectionValue;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p2

    if-eq p1, p2, :cond_2

    return-object v0

    .line 179
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/value/SectionValue;->getItem()Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/IdItem;

    return-object p0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 218
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->callSiteName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    const/16 v0, 0x28

    .line 219
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 220
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getMethodNameId()Lcom/reandroid/dex/id/StringId;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/id/StringId;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 221
    const-string v0, ", "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 222
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getTypeId()Lcom/reandroid/dex/id/IdItem;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/id/IdItem;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 223
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getArgumentValues()Ljava/util/Iterator;

    move-result-object v1

    .line 224
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 225
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 226
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/value/DexValueBlock;

    invoke-virtual {v2, p1}, Lcom/reandroid/dex/value/DexValueBlock;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    goto :goto_0

    :cond_0
    const/16 v0, 0x29

    .line 228
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 229
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getMethodHandle()Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/key/MethodHandleKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;Z)V

    return-void
.end method

.method cacheItems()V
    .locals 0

    .line 190
    iget-object p0, p0, Lcom/reandroid/dex/id/CallSiteId;->encodedArrayReference:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->pullItem()V

    return-void
.end method

.method public callSiteName()Ljava/lang/String;
    .locals 2

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/reandroid/dex/id/CallSiteId;->NAME_PREFIX:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getIdx()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public compareTo(Lcom/reandroid/dex/id/CallSiteId;)I
    .locals 3

    const/4 v0, 0x0

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    if-nez p1, :cond_1

    const/4 p0, -0x1

    return p0

    .line 240
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getMethodHandleId()Lcom/reandroid/dex/id/MethodHandleId;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/id/CallSiteId;->getMethodHandleId()Lcom/reandroid/dex/id/MethodHandleId;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v1

    if-eqz v1, :cond_2

    return v1

    .line 244
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getArguments()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/id/CallSiteId;->getArguments()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v1

    if-eqz v1, :cond_3

    return v1

    .line 248
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getMethodNameId()Lcom/reandroid/dex/id/StringId;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/id/CallSiteId;->getMethodNameId()Lcom/reandroid/dex/id/StringId;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v1

    if-eqz v1, :cond_4

    return v1

    .line 252
    :cond_4
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getTypeId()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    .line 253
    invoke-virtual {p1}, Lcom/reandroid/dex/id/CallSiteId;->getTypeId()Lcom/reandroid/dex/id/IdItem;

    move-result-object p1

    .line 254
    instance-of v1, p0, Lcom/reandroid/dex/id/ProtoId;

    if-eqz v1, :cond_5

    instance-of v1, p1, Lcom/reandroid/dex/id/ProtoId;

    if-eqz v1, :cond_5

    .line 255
    check-cast p0, Lcom/reandroid/dex/id/ProtoId;

    check-cast p1, Lcom/reandroid/dex/id/ProtoId;

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0

    .line 257
    :cond_5
    instance-of v1, p0, Lcom/reandroid/dex/id/TypeId;

    if-eqz v1, :cond_6

    instance-of v1, p1, Lcom/reandroid/dex/id/TypeId;

    if-eqz v1, :cond_6

    .line 258
    check-cast p0, Lcom/reandroid/dex/id/TypeId;

    check-cast p1, Lcom/reandroid/dex/id/TypeId;

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0

    :cond_6
    return v0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 32
    check-cast p1, Lcom/reandroid/dex/id/CallSiteId;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/CallSiteId;->compareTo(Lcom/reandroid/dex/id/CallSiteId;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    if-eqz p1, :cond_1

    .line 267
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-ne v0, v1, :cond_1

    .line 270
    check-cast p1, Lcom/reandroid/dex/id/CallSiteId;

    .line 271
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getEncodedArray()Lcom/reandroid/dex/data/EncodedArray;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/id/CallSiteId;->getEncodedArray()Lcom/reandroid/dex/data/EncodedArray;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public getArgument(I)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 135
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/CallSiteId;->getArgumentValue(I)Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 137
    invoke-virtual {p0}, Lcom/reandroid/dex/value/DexValueBlock;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getArgumentValue(I)Lcom/reandroid/dex/value/DexValueBlock;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;"
        }
    .end annotation

    if-ltz p1, :cond_0

    .line 143
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getEncodedArray()Lcom/reandroid/dex/data/EncodedArray;

    move-result-object p0

    if-eqz p0, :cond_0

    add-int/lit8 p1, p1, 0x3

    .line 145
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/EncodedArray;->get(I)Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getArgumentValues()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;>;"
        }
    .end annotation

    .line 128
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getEncodedArray()Lcom/reandroid/dex/data/EncodedArray;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 130
    invoke-virtual {p0}, Lcom/reandroid/dex/data/EncodedArray;->size()I

    move-result v0

    const/4 v1, 0x3

    sub-int/2addr v0, v1

    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/data/EncodedArray;->iterator(II)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 132
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getArguments()Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 4

    .line 120
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getArgumentsSize()I

    move-result v0

    .line 121
    new-array v1, v0, [Lcom/reandroid/dex/key/Key;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 123
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/id/CallSiteId;->getArgument(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 125
    :cond_0
    invoke-static {v1}, Lcom/reandroid/dex/key/ArrayValueKey;->of([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public getArgumentsSize()I
    .locals 0

    .line 151
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getEncodedArray()Lcom/reandroid/dex/data/EncodedArray;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 153
    invoke-virtual {p0}, Lcom/reandroid/dex/data/EncodedArray;->size()I

    move-result p0

    if-lez p0, :cond_0

    add-int/lit8 p0, p0, -0x3

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getBootstrap()Lcom/reandroid/dex/key/BootstrapMethodKey;
    .locals 1

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getArguments()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getMethodHandle()Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/dex/key/BootstrapMethodKey;->create(Lcom/reandroid/dex/key/ArrayKey;Lcom/reandroid/dex/key/MethodHandleKey;)Lcom/reandroid/dex/key/BootstrapMethodKey;

    move-result-object p0

    return-object p0
.end method

.method public getEncodedArray()Lcom/reandroid/dex/data/EncodedArray;
    .locals 0

    .line 185
    iget-object p0, p0, Lcom/reandroid/dex/id/CallSiteId;->encodedArrayReference:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/EncodedArray;

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/CallSiteKey;
    .locals 4

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getLastKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/CallSiteKey;

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getNameAndType()Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object v1

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getBootstrap()Lcom/reandroid/dex/key/BootstrapMethodKey;

    move-result-object v2

    if-eqz v0, :cond_0

    .line 51
    invoke-virtual {v0, v1, v2}, Lcom/reandroid/dex/key/CallSiteKey;->equals(Lcom/reandroid/dex/key/NamedTypeKey;Lcom/reandroid/dex/key/BootstrapMethodKey;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v0

    .line 52
    :cond_0
    invoke-static {v1, v2}, Lcom/reandroid/dex/key/CallSiteKey;->create(Lcom/reandroid/dex/key/NamedTypeKey;Lcom/reandroid/dex/key/BootstrapMethodKey;)Lcom/reandroid/dex/key/CallSiteKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/id/CallSiteId;->checkKey(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/CallSiteKey;

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getKey()Lcom/reandroid/dex/key/CallSiteKey;

    move-result-object p0

    return-object p0
.end method

.method public getMethodHandle()Lcom/reandroid/dex/key/MethodHandleKey;
    .locals 0

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getMethodHandleId()Lcom/reandroid/dex/id/MethodHandleId;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/id/MethodHandleId;->getKey()Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getMethodHandleId()Lcom/reandroid/dex/id/MethodHandleId;
    .locals 2

    .line 79
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->METHOD_HANDLE:Lcom/reandroid/dex/sections/SectionType;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/id/CallSiteId;->getValue(Lcom/reandroid/dex/sections/SectionType;I)Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/MethodHandleId;

    return-object p0
.end method

.method public getMethodName()Lcom/reandroid/dex/key/StringKey;
    .locals 0

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getMethodNameId()Lcom/reandroid/dex/id/StringId;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 89
    invoke-virtual {p0}, Lcom/reandroid/dex/id/StringId;->getKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getMethodNameId()Lcom/reandroid/dex/id/StringId;
    .locals 2

    .line 102
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/id/CallSiteId;->getValue(Lcom/reandroid/dex/sections/SectionType;I)Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/StringId;

    return-object p0
.end method

.method public getNameAndType()Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 1

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getMethodName()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/dex/key/NamedTypeKey;->create(Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateEncodedArray()Lcom/reandroid/dex/data/EncodedArray;
    .locals 0

    .line 182
    iget-object p0, p0, Lcom/reandroid/dex/id/CallSiteId;->encodedArrayReference:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->getOrCreate()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/EncodedArray;

    return-object p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/id/CallSiteId;",
            ">;"
        }
    .end annotation

    .line 207
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->CALL_SITE_ID:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public getType()Lcom/reandroid/dex/key/TypeDescriptorKey;
    .locals 0

    .line 108
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getTypeId()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/dex/id/IdItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeDescriptorKey;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTypeId()Lcom/reandroid/dex/id/IdItem;
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x2

    .line 105
    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/id/CallSiteId;->getValue(Lcom/reandroid/dex/sections/SectionType;I)Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 275
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getEncodedArray()Lcom/reandroid/dex/data/EncodedArray;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 277
    invoke-virtual {p0}, Lcom/reandroid/dex/data/EncodedArray;->hashCode()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/id/CallSiteId;)V
    .locals 0

    if-ne p1, p0, :cond_0

    return-void

    .line 213
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getOrCreateEncodedArray()Lcom/reandroid/dex/data/EncodedArray;

    move-result-object p0

    .line 214
    invoke-virtual {p1}, Lcom/reandroid/dex/id/CallSiteId;->getEncodedArray()Lcom/reandroid/dex/data/EncodedArray;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/EncodedArray;->merge(Lcom/reandroid/dex/data/EncodedArray;)V

    return-void
.end method

.method public refresh()V
    .locals 0

    .line 194
    iget-object p0, p0, Lcom/reandroid/dex/id/CallSiteId;->encodedArrayReference:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->refresh()V

    return-void
.end method

.method public setArguments(Lcom/reandroid/dex/key/ArrayKey;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "*>;)V"
        }
    .end annotation

    .line 161
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getArguments()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/key/ArrayKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 162
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getKey()Lcom/reandroid/dex/key/CallSiteKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/CallSiteKey;->changeArguments(Lcom/reandroid/dex/key/ArrayKey;)Lcom/reandroid/dex/key/CallSiteKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/CallSiteId;->setKey(Lcom/reandroid/dex/key/Key;)V

    :cond_0
    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 58
    check-cast p1, Lcom/reandroid/dex/key/CallSiteKey;

    .line 59
    iget-object p0, p0, Lcom/reandroid/dex/id/CallSiteId;->encodedArrayReference:Lcom/reandroid/dex/reference/DataItemIndirectReference;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/CallSiteKey;->toArrayKey()Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/DataItemIndirectReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setMethodHandle(Lcom/reandroid/dex/key/MethodHandleKey;)V
    .locals 1

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getMethodHandle()Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/key/MethodHandleKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getKey()Lcom/reandroid/dex/key/CallSiteKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/CallSiteKey;->changeMethodHandle(Lcom/reandroid/dex/key/MethodHandleKey;)Lcom/reandroid/dex/key/CallSiteKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/CallSiteId;->setKey(Lcom/reandroid/dex/key/Key;)V

    :cond_0
    return-void
.end method

.method public setMethodName(Lcom/reandroid/dex/key/StringKey;)V
    .locals 1

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getMethodName()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/key/StringKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getKey()Lcom/reandroid/dex/key/CallSiteKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/CallSiteKey;->changeName(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/CallSiteKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/CallSiteId;->setKey(Lcom/reandroid/dex/key/Key;)V

    :cond_0
    return-void
.end method

.method public setMethodName(Ljava/lang/String;)V
    .locals 0

    .line 94
    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/CallSiteId;->setMethodName(Lcom/reandroid/dex/key/StringKey;)V

    return-void
.end method

.method public setProto(Lcom/reandroid/dex/key/TypeDescriptorKey;)V
    .locals 1

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 116
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getKey()Lcom/reandroid/dex/key/CallSiteKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/CallSiteKey;->changeType(Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/CallSiteKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/id/CallSiteId;->setKey(Lcom/reandroid/dex/key/Key;)V

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 284
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->toStringSafe(Lcom/reandroid/dex/smali/SmaliFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public usedIds()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 198
    invoke-virtual {p0}, Lcom/reandroid/dex/id/CallSiteId;->getEncodedArray()Lcom/reandroid/dex/data/EncodedArray;

    move-result-object p0

    if-nez p0, :cond_0

    .line 200
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 202
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/EncodedArray;->usedIds()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
