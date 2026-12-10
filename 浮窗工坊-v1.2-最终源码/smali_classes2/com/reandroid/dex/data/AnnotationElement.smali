.class public Lcom/reandroid/dex/data/AnnotationElement;
.super Lcom/reandroid/arsc/container/FixedBlockContainer;
.source "AnnotationElement.java"

# interfaces
.implements Lcom/reandroid/dex/key/KeyReference;
.implements Lcom/reandroid/dex/common/IdUsageIterator;
.implements Ljava/lang/Comparable;
.implements Lcom/reandroid/dex/smali/SmaliFormat;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/container/FixedBlockContainer;",
        "Lcom/reandroid/dex/key/KeyReference;",
        "Lcom/reandroid/dex/common/IdUsageIterator;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/data/AnnotationElement;",
        ">;",
        "Lcom/reandroid/dex/smali/SmaliFormat;"
    }
.end annotation


# static fields
.field public static final CREATOR:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/dex/data/AnnotationElement;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final elementName:Lcom/reandroid/dex/reference/StringUle128Reference;

.field private mLastKey:Lcom/reandroid/dex/key/AnnotationElementKey;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 237
    new-instance v0, Lcom/reandroid/dex/data/AnnotationElement$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/data/AnnotationElement$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/dex/data/AnnotationElement;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x2

    .line 54
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/container/FixedBlockContainer;-><init>(I)V

    .line 55
    new-instance v0, Lcom/reandroid/dex/reference/StringUle128Reference;

    sget v1, Lcom/reandroid/dex/id/StringId;->USAGE_METHOD_NAME:I

    invoke-direct {v0, v1}, Lcom/reandroid/dex/reference/StringUle128Reference;-><init>(I)V

    iput-object v0, p0, Lcom/reandroid/dex/data/AnnotationElement;->elementName:Lcom/reandroid/dex/reference/StringUle128Reference;

    const/4 v1, 0x0

    .line 56
    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/data/AnnotationElement;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 166
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    if-nez v0, :cond_0

    .line 168
    const-string p0, "Error: null element name"

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;)V

    return-void

    .line 171
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getValueBlock()Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p0

    if-nez p0, :cond_1

    .line 173
    const-string p0, "Error: null element value block"

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;)V

    return-void

    .line 176
    :cond_1
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/StringKey;->appendSimpleName(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 177
    const-string v0, " = "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 178
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/DexValueBlock;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public compareTo(Lcom/reandroid/dex/data/AnnotationElement;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 190
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getNameId()Lcom/reandroid/dex/id/StringId;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/data/AnnotationElement;->getNameId()Lcom/reandroid/dex/id/StringId;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/dex/common/SectionTool;->compareIdx(Lcom/reandroid/dex/common/SectionItem;Lcom/reandroid/dex/common/SectionItem;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 46
    check-cast p1, Lcom/reandroid/dex/data/AnnotationElement;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationElement;->compareTo(Lcom/reandroid/dex/data/AnnotationElement;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 224
    :cond_0
    instance-of v1, p1, Lcom/reandroid/dex/data/AnnotationElement;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 227
    :cond_1
    check-cast p1, Lcom/reandroid/dex/data/AnnotationElement;

    .line 228
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/data/AnnotationElement;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 229
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getValueBlock()Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/data/AnnotationElement;->getValueBlock()Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;)V
    .locals 1

    .line 159
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationElement;->setName(Ljava/lang/String;)V

    .line 160
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;->getValue()Lcom/reandroid/dex/smali/model/SmaliValue;

    move-result-object p1

    .line 161
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliValue;->getValueType()Lcom/reandroid/dex/value/DexValueType;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationElement;->getOrCreateValue(Lcom/reandroid/dex/value/DexValueType;)Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p0

    .line 162
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/DexValueBlock;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliValue;)V

    return-void
.end method

.method public getDataTypeKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 193
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getValueBlock()Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 195
    invoke-virtual {p0}, Lcom/reandroid/dex/value/DexValueBlock;->getDataTypeKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/AnnotationElementKey;
    .locals 4

    .line 61
    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationElement;->mLastKey:Lcom/reandroid/dex/key/AnnotationElementKey;

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getValue()Lcom/reandroid/dex/key/Key;

    move-result-object v2

    if-eqz v0, :cond_0

    .line 64
    invoke-virtual {v0, v1, v2}, Lcom/reandroid/dex/key/AnnotationElementKey;->equals(Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/Key;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v0

    .line 65
    :cond_0
    invoke-static {v1, v2}, Lcom/reandroid/dex/key/AnnotationElementKey;->create(Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object v0

    .line 66
    iput-object v0, p0, Lcom/reandroid/dex/data/AnnotationElement;->mLastKey:Lcom/reandroid/dex/key/AnnotationElementKey;

    return-object v0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getKey()Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object p0

    return-object p0
.end method

.method public getMethodKey()Lcom/reandroid/dex/key/MethodKey;
    .locals 2

    .line 207
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getParentType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getName()Ljava/lang/String;

    move-result-object v1

    .line 208
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getDataTypeKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/ProtoKey;->emptyParameters(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    .line 207
    invoke-static {v0, v1, p0}, Lcom/reandroid/dex/key/MethodKey;->create(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/ProtoKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 119
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationElement;->elementName:Lcom/reandroid/dex/reference/StringUle128Reference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/StringUle128Reference;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getNameId()Lcom/reandroid/dex/id/StringId;
    .locals 0

    .line 131
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationElement;->elementName:Lcom/reandroid/dex/reference/StringUle128Reference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/StringUle128Reference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/StringId;

    return-object p0
.end method

.method public getNameKey()Lcom/reandroid/dex/key/StringKey;
    .locals 0

    .line 122
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationElement;->elementName:Lcom/reandroid/dex/reference/StringUle128Reference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/StringUle128Reference;->getKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateValue(Lcom/reandroid/dex/value/DexValueType;)Lcom/reandroid/dex/value/DexValueBlock;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;>(",
            "Lcom/reandroid/dex/value/DexValueType<",
            "TT1;>;)TT1;"
        }
    .end annotation

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getValueBlock()Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 95
    sget-object v1, Lcom/reandroid/dex/value/NullValue;->PLACE_HOLDER:Lcom/reandroid/dex/value/NullValue;

    if-eq v0, v1, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/dex/value/DexValueBlock;->getValueType()Lcom/reandroid/dex/value/DexValueType;

    move-result-object v1

    if-eq v1, p1, :cond_1

    .line 96
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/value/DexValueType;->newInstance()Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object v0

    .line 97
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationElement;->setValue(Lcom/reandroid/dex/value/DexValueBlock;)V

    .line 99
    :cond_1
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/value/DexValueBlock;

    return-object p0
.end method

.method public getParentType()Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    .line 200
    const-class v0, Lcom/reandroid/dex/data/AnnotationItem;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationElement;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/AnnotationItem;

    if-eqz p0, :cond_0

    .line 202
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getValue()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getValueBlock()Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/dex/value/DexValueBlock;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getValueBlock()Lcom/reandroid/dex/value/DexValueBlock;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;"
        }
    .end annotation

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getChildes()[Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    const/4 v0, 0x1

    aget-object p0, p0, v0

    check-cast p0, Lcom/reandroid/dex/value/DexValueBlock;

    return-object p0
.end method

.method public getValueType()Lcom/reandroid/dex/value/DexValueType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/value/DexValueType<",
            "*>;"
        }
    .end annotation

    .line 112
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getValueBlock()Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 114
    invoke-virtual {p0}, Lcom/reandroid/dex/value/DexValueBlock;->getValueType()Lcom/reandroid/dex/value/DexValueType;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    .line 217
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getValueBlock()Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public is(Lcom/reandroid/dex/key/MethodKey;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 109
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getMethodKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/key/MethodKey;->equalsIgnoreReturnType(Lcom/reandroid/dex/key/MethodKey;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public is(Lcom/reandroid/dex/value/DexValueType;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/value/DexValueType<",
            "*>;)Z"
        }
    .end annotation

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getValueType()Lcom/reandroid/dex/value/DexValueType;

    move-result-object p0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/data/AnnotationElement;)V
    .locals 1

    if-ne p1, p0, :cond_0

    return-void

    .line 153
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/data/AnnotationElement;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationElement;->setName(Lcom/reandroid/dex/key/StringKey;)V

    .line 154
    invoke-virtual {p1}, Lcom/reandroid/dex/data/AnnotationElement;->getValueBlock()Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p1

    .line 155
    invoke-virtual {p1}, Lcom/reandroid/dex/value/DexValueBlock;->getValueType()Lcom/reandroid/dex/value/DexValueType;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationElement;->getOrCreateValue(Lcom/reandroid/dex/value/DexValueType;)Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p0

    .line 156
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/value/DexValueBlock;->merge(Lcom/reandroid/dex/value/DexValueBlock;)V

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 136
    iget-object v0, p0, Lcom/reandroid/dex/data/AnnotationElement;->elementName:Lcom/reandroid/dex/reference/StringUle128Reference;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/reference/StringUle128Reference;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 137
    invoke-static {p1}, Lcom/reandroid/dex/value/DexValueType;->create(Lcom/reandroid/arsc/io/BlockReader;)Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object v0

    .line 138
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationElement;->setValue(Lcom/reandroid/dex/value/DexValueBlock;)V

    .line 139
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/value/DexValueBlock;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 143
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getValueBlock()Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/value/DexValueBlock;->replaceKeys(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 72
    check-cast p1, Lcom/reandroid/dex/key/AnnotationElementKey;

    .line 73
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationElementKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationElement;->setName(Lcom/reandroid/dex/key/StringKey;)V

    .line 74
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationElementKey;->getValue()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationElement;->setValue(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setName(Lcom/reandroid/dex/key/StringKey;)V
    .locals 0

    .line 128
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationElement;->elementName:Lcom/reandroid/dex/reference/StringUle128Reference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/StringUle128Reference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/reandroid/dex/data/AnnotationElement;->elementName:Lcom/reandroid/dex/reference/StringUle128Reference;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/StringUle128Reference;->setString(Ljava/lang/String;)V

    return-void
.end method

.method public setValue(Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 85
    invoke-static {p1}, Lcom/reandroid/dex/value/DexValueType;->forKey(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/value/DexValueType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/value/DexValueType;->newInstance()Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object v0

    .line 86
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationElement;->setValue(Lcom/reandroid/dex/value/DexValueBlock;)V

    .line 87
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/value/DexValueBlock;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setValue(Lcom/reandroid/dex/value/DexValueBlock;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;)V"
        }
    .end annotation

    const/4 v0, 0x1

    .line 102
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/data/AnnotationElement;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 234
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getValueBlock()Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public usedIds()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 147
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getNameId()Lcom/reandroid/dex/id/StringId;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getValueBlock()Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/value/DexValueBlock;->usedIds()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->singleOne(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public usedKeys()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/Key;",
            ">;"
        }
    .end annotation

    .line 213
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationElement;->getMethodKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    invoke-super {p0}, Lcom/reandroid/dex/common/IdUsageIterator;->usedKeys()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->singleOne(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
