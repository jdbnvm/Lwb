.class public Lcom/reandroid/arsc/coder/ValueCoder;
.super Ljava/lang/Object;


# static fields
.field public static final CODERS:[Lcom/reandroid/arsc/coder/Coder;

.field private static final CODERS_NULL:[Lcom/reandroid/arsc/coder/Coder;

.field private static final CODER_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/reandroid/arsc/value/ValueType;",
            "Lcom/reandroid/arsc/coder/Coder;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 7

    const/16 v0, 0xb

    new-array v0, v0, [Lcom/reandroid/arsc/coder/Coder;

    sget-object v1, Lcom/reandroid/arsc/coder/CoderNull;->INS:Lcom/reandroid/arsc/coder/CoderNull;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/reandroid/arsc/coder/CoderBoolean;->INS:Lcom/reandroid/arsc/coder/CoderBoolean;

    const/4 v3, 0x1

    aput-object v1, v0, v3

    sget-object v1, Lcom/reandroid/arsc/coder/CoderDimension;->INS:Lcom/reandroid/arsc/coder/CoderDimension;

    const/4 v4, 0x2

    aput-object v1, v0, v4

    sget-object v1, Lcom/reandroid/arsc/coder/CoderFraction;->INS:Lcom/reandroid/arsc/coder/CoderFraction;

    const/4 v5, 0x3

    aput-object v1, v0, v5

    const/4 v1, 0x4

    sget-object v6, Lcom/reandroid/arsc/coder/CoderColorARGB4;->INS:Lcom/reandroid/arsc/coder/CoderColorARGB4;

    aput-object v6, v0, v1

    const/4 v1, 0x5

    sget-object v6, Lcom/reandroid/arsc/coder/CoderColorRGB4;->INS:Lcom/reandroid/arsc/coder/CoderColorRGB4;

    aput-object v6, v0, v1

    const/4 v1, 0x6

    sget-object v6, Lcom/reandroid/arsc/coder/CoderColorRGB8;->INS:Lcom/reandroid/arsc/coder/CoderColorRGB8;

    aput-object v6, v0, v1

    const/4 v1, 0x7

    sget-object v6, Lcom/reandroid/arsc/coder/CoderColorARGB8;->INS:Lcom/reandroid/arsc/coder/CoderColorARGB8;

    aput-object v6, v0, v1

    const/16 v1, 0x8

    sget-object v6, Lcom/reandroid/arsc/coder/CoderFloat;->INS:Lcom/reandroid/arsc/coder/CoderFloat;

    aput-object v6, v0, v1

    const/16 v1, 0x9

    sget-object v6, Lcom/reandroid/arsc/coder/CoderHex;->INS:Lcom/reandroid/arsc/coder/CoderHex;

    aput-object v6, v0, v1

    const/16 v1, 0xa

    sget-object v6, Lcom/reandroid/arsc/coder/CoderInteger;->INS:Lcom/reandroid/arsc/coder/CoderInteger;

    aput-object v6, v0, v1

    sput-object v0, Lcom/reandroid/arsc/coder/ValueCoder;->CODERS:[Lcom/reandroid/arsc/coder/Coder;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sget-object v1, Lcom/reandroid/arsc/coder/CoderNull;->INS:Lcom/reandroid/arsc/coder/CoderNull;

    invoke-virtual {v1}, Lcom/reandroid/arsc/coder/CoderNull;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v6, Lcom/reandroid/arsc/coder/CoderNull;->INS:Lcom/reandroid/arsc/coder/CoderNull;

    invoke-interface {v0, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/reandroid/arsc/coder/CoderBoolean;->INS:Lcom/reandroid/arsc/coder/CoderBoolean;

    invoke-virtual {v1}, Lcom/reandroid/arsc/coder/CoderBoolean;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v6, Lcom/reandroid/arsc/coder/CoderBoolean;->INS:Lcom/reandroid/arsc/coder/CoderBoolean;

    invoke-interface {v0, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/reandroid/arsc/coder/CoderDimension;->INS:Lcom/reandroid/arsc/coder/CoderDimension;

    invoke-virtual {v1}, Lcom/reandroid/arsc/coder/CoderDimension;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v6, Lcom/reandroid/arsc/coder/CoderDimension;->INS:Lcom/reandroid/arsc/coder/CoderDimension;

    invoke-interface {v0, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/reandroid/arsc/coder/CoderFraction;->INS:Lcom/reandroid/arsc/coder/CoderFraction;

    invoke-virtual {v1}, Lcom/reandroid/arsc/coder/CoderFraction;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v6, Lcom/reandroid/arsc/coder/CoderFraction;->INS:Lcom/reandroid/arsc/coder/CoderFraction;

    invoke-interface {v0, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/reandroid/arsc/coder/CoderColorRGB4;->INS:Lcom/reandroid/arsc/coder/CoderColorRGB4;

    invoke-virtual {v1}, Lcom/reandroid/arsc/coder/CoderColorRGB4;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v6, Lcom/reandroid/arsc/coder/CoderColorRGB4;->INS:Lcom/reandroid/arsc/coder/CoderColorRGB4;

    invoke-interface {v0, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/reandroid/arsc/coder/CoderColorARGB4;->INS:Lcom/reandroid/arsc/coder/CoderColorARGB4;

    invoke-virtual {v1}, Lcom/reandroid/arsc/coder/CoderColorARGB4;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v6, Lcom/reandroid/arsc/coder/CoderColorARGB4;->INS:Lcom/reandroid/arsc/coder/CoderColorARGB4;

    invoke-interface {v0, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/reandroid/arsc/coder/CoderColorRGB8;->INS:Lcom/reandroid/arsc/coder/CoderColorRGB8;

    invoke-virtual {v1}, Lcom/reandroid/arsc/coder/CoderColorRGB8;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v6, Lcom/reandroid/arsc/coder/CoderColorRGB8;->INS:Lcom/reandroid/arsc/coder/CoderColorRGB8;

    invoke-interface {v0, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/reandroid/arsc/coder/CoderColorARGB8;->INS:Lcom/reandroid/arsc/coder/CoderColorARGB8;

    invoke-virtual {v1}, Lcom/reandroid/arsc/coder/CoderColorARGB8;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v6, Lcom/reandroid/arsc/coder/CoderColorARGB8;->INS:Lcom/reandroid/arsc/coder/CoderColorARGB8;

    invoke-interface {v0, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/reandroid/arsc/coder/CoderFloat;->INS:Lcom/reandroid/arsc/coder/CoderFloat;

    invoke-virtual {v1}, Lcom/reandroid/arsc/coder/CoderFloat;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v6, Lcom/reandroid/arsc/coder/CoderFloat;->INS:Lcom/reandroid/arsc/coder/CoderFloat;

    invoke-interface {v0, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/reandroid/arsc/coder/CoderHex;->INS:Lcom/reandroid/arsc/coder/CoderHex;

    invoke-virtual {v1}, Lcom/reandroid/arsc/coder/CoderHex;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v6, Lcom/reandroid/arsc/coder/CoderHex;->INS:Lcom/reandroid/arsc/coder/CoderHex;

    invoke-interface {v0, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/reandroid/arsc/coder/CoderInteger;->INS:Lcom/reandroid/arsc/coder/CoderInteger;

    invoke-virtual {v1}, Lcom/reandroid/arsc/coder/CoderInteger;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    sget-object v6, Lcom/reandroid/arsc/coder/CoderInteger;->INS:Lcom/reandroid/arsc/coder/CoderInteger;

    invoke-interface {v0, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sput-object v0, Lcom/reandroid/arsc/coder/ValueCoder;->CODER_MAP:Ljava/util/Map;

    new-array v0, v5, [Lcom/reandroid/arsc/coder/Coder;

    sget-object v1, Lcom/reandroid/arsc/coder/CoderNullReference;->INS:Lcom/reandroid/arsc/coder/CoderNullReference;

    aput-object v1, v0, v2

    sget-object v1, Lcom/reandroid/arsc/coder/CoderNullAttribute;->INS:Lcom/reandroid/arsc/coder/CoderNullAttribute;

    aput-object v1, v0, v3

    sget-object v1, Lcom/reandroid/arsc/coder/CoderNull;->INS:Lcom/reandroid/arsc/coder/CoderNull;

    aput-object v1, v0, v4

    sput-object v0, Lcom/reandroid/arsc/coder/ValueCoder;->CODERS_NULL:[Lcom/reandroid/arsc/coder/Coder;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildResourceNotFoundMessage(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Resource not found for: \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\', package "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ", parent table = null"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {v0, p1}, Lcom/reandroid/arsc/coder/ValueCoder;->buildResourceNotFoundMessage(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static buildResourceNotFoundMessage(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Resource not found for: \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\', frameworks "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->getFrameWorks()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/StringsUtil;->toString(Ljava/util/Collection;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static decode(Lcom/reandroid/arsc/value/ValueType;I)Ljava/lang/String;
    .locals 1

    invoke-static {p0, p1}, Lcom/reandroid/arsc/coder/ValueCoder;->decodeNull(Lcom/reandroid/arsc/value/ValueType;I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lcom/reandroid/arsc/coder/ValueCoder;->CODER_MAP:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/coder/Coder;

    if-nez p0, :cond_1

    const/4 p0, 0x0

    return-object p0

    :cond_1
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/coder/Coder;->decode(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static decodeNull(Lcom/reandroid/arsc/value/ValueType;I)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    if-eq p1, v1, :cond_0

    return-object v0

    :cond_0
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->NULL:Lcom/reandroid/arsc/value/ValueType;

    if-ne p0, v1, :cond_1

    sget-object p0, Lcom/reandroid/arsc/coder/CoderNull;->INS:Lcom/reandroid/arsc/coder/CoderNull;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/coder/CoderNull;->decode(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    if-eqz p1, :cond_2

    return-object v0

    :cond_2
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->ATTRIBUTE:Lcom/reandroid/arsc/value/ValueType;

    if-ne p0, v1, :cond_3

    sget-object p0, Lcom/reandroid/arsc/coder/CoderNullAttribute;->INS:Lcom/reandroid/arsc/coder/CoderNullAttribute;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/coder/CoderNullAttribute;->decode(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    if-ne p0, v1, :cond_4

    sget-object p0, Lcom/reandroid/arsc/coder/CoderNullReference;->INS:Lcom/reandroid/arsc/coder/CoderNullReference;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/coder/CoderNullReference;->decode(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    return-object v0
.end method

.method public static decodeReference(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/value/ValueType;I)Ljava/lang/String;
    .locals 2

    if-nez p2, :cond_1

    sget-object p0, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    if-ne p1, p0, :cond_0

    sget-object p0, Lcom/reandroid/arsc/coder/CoderNullReference;->INS:Lcom/reandroid/arsc/coder/CoderNullReference;

    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/coder/CoderNullReference;->decode(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    sget-object p0, Lcom/reandroid/arsc/coder/CoderNullAttribute;->INS:Lcom/reandroid/arsc/coder/CoderNullAttribute;

    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/coder/CoderNullAttribute;->decode(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    invoke-virtual {v0, p0, p2}, Lcom/reandroid/arsc/chunk/TableBlock;->getResource(Lcom/reandroid/arsc/chunk/PackageBlock;I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/reandroid/arsc/model/ResourceEntry;->isDefined()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0, p0, p1}, Lcom/reandroid/arsc/model/ResourceEntry;->buildReference(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/value/ValueType;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    sget-object p0, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    if-ne p1, p0, :cond_3

    const/4 p0, 0x1

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0, p2}, Lcom/reandroid/arsc/coder/ValueCoder;->decodeUnknownResourceId(ZI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static decodeUnknownNameId(I)Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/reandroid/arsc/coder/CoderUnknownNameId;->INS:Lcom/reandroid/arsc/coder/CoderUnknownNameId;

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/coder/CoderUnknownNameId;->decode(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static decodeUnknownResourceId(ZI)Ljava/lang/String;
    .locals 0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/reandroid/arsc/coder/CoderUnknownReferenceId;->INS:Lcom/reandroid/arsc/coder/CoderUnknownReferenceId;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/coder/CoderUnknownReferenceId;->decode(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    sget-object p0, Lcom/reandroid/arsc/coder/CoderUnknownAttributeId;->INS:Lcom/reandroid/arsc/coder/CoderUnknownAttributeId;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/coder/CoderUnknownAttributeId;->decode(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 0

    invoke-static {p0}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeAny(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    return-object p0
.end method

.method public static varargs encode(Ljava/lang/String;[Lcom/reandroid/arsc/value/AttributeDataFormat;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 1

    invoke-static {p1}, Lcom/reandroid/arsc/coder/ValueCoder;->isEmpty([Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeAny(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    return-object p0

    :cond_0
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p0}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeUnknown(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v0

    if-eqz v0, :cond_1

    return-object v0

    :cond_1
    invoke-static {p0, p1}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeWithin(Ljava/lang/String;[Lcom/reandroid/arsc/value/AttributeDataFormat;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public static varargs encode(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 1

    invoke-static {p1}, Lcom/reandroid/arsc/coder/ValueCoder;->isEmpty([Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeAny(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    return-object p0

    :cond_0
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p0}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeUnknown(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v0

    if-eqz v0, :cond_1

    return-object v0

    :cond_1
    invoke-static {p0, p1}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeWithin(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static encodeAny(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 7

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {p0}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeUnknown(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    sget-object v3, Lcom/reandroid/arsc/coder/ValueCoder;->CODERS:[Lcom/reandroid/arsc/coder/Coder;

    array-length v4, v3

    :goto_0
    if-ge v1, v4, :cond_2

    aget-object v5, v3, v1

    invoke-virtual {v5, v2}, Lcom/reandroid/arsc/coder/Coder;->canStartWith(C)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v5, p0}, Lcom/reandroid/arsc/coder/Coder;->encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v5

    if-eqz v5, :cond_1

    return-object v5

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static encodeAttributeValue(ZLcom/reandroid/arsc/value/Value;Lcom/reandroid/arsc/model/ResourceEntry;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 2

    invoke-interface {p1}, Lcom/reandroid/arsc/value/Value;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    invoke-static {v0, p3}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeReference(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/reandroid/arsc/coder/EncodeResult;->isError()Z

    move-result p0

    if-eqz p0, :cond_0

    return-object v0

    :cond_0
    invoke-interface {p1, v0}, Lcom/reandroid/arsc/value/Value;->setValue(Lcom/reandroid/arsc/coder/EncodeResult;)V

    return-object v0

    :cond_1
    if-eqz p2, :cond_4

    invoke-virtual {p2}, Lcom/reandroid/arsc/model/ResourceEntry;->resolveReference()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p2

    invoke-virtual {p2}, Lcom/reandroid/arsc/model/ResourceEntry;->get()Lcom/reandroid/arsc/value/Entry;

    move-result-object p2

    invoke-static {p2}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->create(Lcom/reandroid/arsc/value/Entry;)Lcom/reandroid/arsc/value/attribute/AttributeBag;

    move-result-object p2

    if-eqz p2, :cond_4

    invoke-virtual {p2, p3}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object p2, v0, Lcom/reandroid/arsc/coder/EncodeResult;->valueType:Lcom/reandroid/arsc/value/ValueType;

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne p2, v1, :cond_2

    invoke-static {p3}, Lcom/reandroid/arsc/coder/XmlSanitizer;->unEscapeSpecialCharacter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/reandroid/arsc/value/Value;->setValueAsString(Ljava/lang/String;)V

    new-instance p0, Lcom/reandroid/arsc/coder/EncodeResult;

    sget-object p2, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    invoke-interface {p1}, Lcom/reandroid/arsc/value/Value;->getData()I

    move-result p1

    invoke-direct {p0, p2, p1}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object p0

    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/arsc/coder/EncodeResult;->isError()Z

    move-result p2

    if-eqz p2, :cond_4

    if-eqz p0, :cond_3

    return-object v0

    :cond_3
    const/4 v0, 0x0

    :cond_4
    if-nez v0, :cond_5

    invoke-static {p3}, Lcom/reandroid/arsc/coder/ValueCoder;->encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v0

    :cond_5
    if-eqz v0, :cond_6

    invoke-interface {p1, v0}, Lcom/reandroid/arsc/value/Value;->setValue(Lcom/reandroid/arsc/coder/EncodeResult;)V

    return-object v0

    :cond_6
    invoke-static {p3}, Lcom/reandroid/arsc/coder/XmlSanitizer;->unEscapeSpecialCharacter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/reandroid/arsc/value/Value;->setValueAsString(Ljava/lang/String;)V

    new-instance p0, Lcom/reandroid/arsc/coder/EncodeResult;

    sget-object p2, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    invoke-interface {p1}, Lcom/reandroid/arsc/value/Value;->getData()I

    move-result p1

    invoke-direct {p0, p2, p1}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object p0
.end method

.method public static encodeHexOrInteger(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    sget-object v0, Lcom/reandroid/arsc/coder/CoderHex;->INS:Lcom/reandroid/arsc/coder/CoderHex;

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/coder/CoderHex;->encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/reandroid/arsc/coder/CoderInteger;->INS:Lcom/reandroid/arsc/coder/CoderInteger;

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/coder/CoderInteger;->encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method private static encodeNull(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 7

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x5

    if-eq v1, v2, :cond_1

    const/4 v2, 0x6

    if-eq v1, v2, :cond_1

    return-object v0

    :cond_1
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    sget-object v3, Lcom/reandroid/arsc/coder/ValueCoder;->CODERS_NULL:[Lcom/reandroid/arsc/coder/Coder;

    array-length v4, v3

    :goto_0
    if-ge v1, v4, :cond_3

    aget-object v5, v3, v1

    invoke-virtual {v5, v2}, Lcom/reandroid/arsc/coder/Coder;->canStartWith(C)Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-virtual {v5, p0}, Lcom/reandroid/arsc/coder/Coder;->encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v5

    if-eqz v5, :cond_2

    return-object v5

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method public static encodeReference(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_1

    invoke-static {p1}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeUnknownResourceId(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    invoke-static {p1}, Lcom/reandroid/arsc/coder/ReferenceString;->parseReference(Ljava/lang/String;)Lcom/reandroid/arsc/coder/ReferenceString;

    move-result-object v1

    if-eqz v1, :cond_1

    sget-object v0, Lcom/reandroid/arsc/coder/EncodeResult;->RESOURCE_NOT_FOUND:Lcom/reandroid/arsc/coder/EncodeResult;

    invoke-virtual {v1, p0, v0}, Lcom/reandroid/arsc/coder/ReferenceString;->encode(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/coder/EncodeResult;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/coder/EncodeResult;->isError()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v0, Lcom/reandroid/arsc/coder/EncodeResult;

    invoke-static {p0, p1}, Lcom/reandroid/arsc/coder/ValueCoder;->buildResourceNotFoundMessage(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Ljava/lang/String;)V

    :cond_1
    return-object v0
.end method

.method public static encodeReference(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_1

    invoke-static {p1}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeUnknownResourceId(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    invoke-static {p1}, Lcom/reandroid/arsc/coder/ReferenceString;->parseReference(Ljava/lang/String;)Lcom/reandroid/arsc/coder/ReferenceString;

    move-result-object v1

    if-eqz v1, :cond_1

    sget-object v0, Lcom/reandroid/arsc/coder/EncodeResult;->RESOURCE_NOT_FOUND:Lcom/reandroid/arsc/coder/EncodeResult;

    invoke-virtual {v1, p0, v0}, Lcom/reandroid/arsc/coder/ReferenceString;->encode(Lcom/reandroid/arsc/chunk/TableBlock;Lcom/reandroid/arsc/coder/EncodeResult;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/coder/EncodeResult;->isError()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v0, Lcom/reandroid/arsc/coder/EncodeResult;

    invoke-static {p0, p1}, Lcom/reandroid/arsc/coder/ValueCoder;->buildResourceNotFoundMessage(Lcom/reandroid/arsc/chunk/TableBlock;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Ljava/lang/String;)V

    :cond_1
    return-object v0
.end method

.method private static encodeUnknown(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 3

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    sget-object v1, Lcom/reandroid/arsc/coder/CoderUnknownReferenceId;->INS:Lcom/reandroid/arsc/coder/CoderUnknownReferenceId;

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/coder/Coder;->canStartWith(C)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1, p0}, Lcom/reandroid/arsc/coder/Coder;->encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    sget-object v1, Lcom/reandroid/arsc/coder/CoderUnknownAttributeId;->INS:Lcom/reandroid/arsc/coder/CoderUnknownAttributeId;

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/coder/Coder;->canStartWith(C)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1, p0}, Lcom/reandroid/arsc/coder/Coder;->encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v1

    if-eqz v1, :cond_1

    return-object v1

    :cond_1
    sget-object v1, Lcom/reandroid/arsc/coder/CoderUnknownStringRef;->INS:Lcom/reandroid/arsc/coder/CoderUnknownStringRef;

    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/coder/Coder;->canStartWith(C)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {v1, p0}, Lcom/reandroid/arsc/coder/Coder;->encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public static encodeUnknownNameId(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 1

    sget-object v0, Lcom/reandroid/arsc/coder/CoderUnknownNameId;->INS:Lcom/reandroid/arsc/coder/CoderUnknownNameId;

    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/coder/CoderUnknownNameId;->encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    return-object p0
.end method

.method public static encodeUnknownResourceId(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeNull(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    invoke-static {p0}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeUnknown(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static varargs encodeWithin(Ljava/lang/String;[Lcom/reandroid/arsc/value/AttributeDataFormat;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_1

    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p1, v2

    invoke-virtual {v3}, Lcom/reandroid/arsc/value/AttributeDataFormat;->valueTypes()[Lcom/reandroid/arsc/value/ValueType;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeWithin(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v3

    if-eqz v3, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private static varargs encodeWithin(Ljava/lang/String;[Lcom/reandroid/arsc/value/ValueType;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 6

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    array-length v3, p1

    :goto_0
    if-ge v1, v3, :cond_1

    aget-object v4, p1, v1

    invoke-static {v4}, Lcom/reandroid/arsc/coder/ValueCoder;->getCoder(Lcom/reandroid/arsc/value/ValueType;)Lcom/reandroid/arsc/coder/Coder;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v4, v2}, Lcom/reandroid/arsc/coder/Coder;->canStartWith(C)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v4, p0}, Lcom/reandroid/arsc/coder/Coder;->encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v4

    if-eqz v4, :cond_0

    return-object v4

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public static getCoder(Lcom/reandroid/arsc/value/ValueType;)Lcom/reandroid/arsc/coder/Coder;
    .locals 1

    sget-object v0, Lcom/reandroid/arsc/coder/ValueCoder;->CODER_MAP:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/coder/Coder;

    return-object p0
.end method

.method private static isEmpty([Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-eqz p0, :cond_1

    array-length v1, p0

    if-eqz v1, :cond_1

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p0, v3

    if-eqz v4, :cond_0

    return v2

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method
