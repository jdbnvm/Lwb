.class public Lcom/reandroid/dex/resource/RDeclareStyleable;
.super Lcom/reandroid/dex/resource/RStyleableItem;
.source "RDeclareStyleable.java"

# interfaces
.implements Ljava/lang/Iterable;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/resource/RStyleableItem;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/arsc/item/IntegerReference;",
        ">;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/resource/RDeclareStyleable;",
        ">;"
    }
.end annotation


# static fields
.field public static final INT_ARRAY:Lcom/reandroid/dex/key/TypeKey;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 315
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_I:Lcom/reandroid/dex/key/TypeKey;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/key/TypeKey;->setArrayDimension(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/resource/RDeclareStyleable;->INT_ARRAY:Lcom/reandroid/dex/key/TypeKey;

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/dex/model/DexField;)V
    .locals 0

    .line 51
    invoke-direct {p0, p1}, Lcom/reandroid/dex/resource/RStyleableItem;-><init>(Lcom/reandroid/dex/model/DexField;)V

    return-void
.end method

.method private decodeAttributeName(Lcom/reandroid/arsc/chunk/TableBlock;Lcom/reandroid/arsc/model/ResourceEntry;Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 168
    invoke-virtual {p2}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object p0

    .line 169
    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/model/ResourceEntry;->isContext(Lcom/reandroid/arsc/base/Block;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 170
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ":"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_0
    const/4 p1, 0x0

    .line 172
    const-string p2, "name"

    invoke-interface {p3, p1, p2, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method private decodeFormat(Lcom/reandroid/arsc/model/ResourceEntry;Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 151
    invoke-direct {p0, p1}, Lcom/reandroid/dex/resource/RDeclareStyleable;->decodeFormatValue(Lcom/reandroid/arsc/model/ResourceEntry;)Ljava/lang/String;

    move-result-object p0

    .line 152
    invoke-static {p0}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 153
    const-string v0, "format"

    invoke-interface {p2, p1, v0, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    :cond_0
    return-void
.end method

.method private decodeFormatValue(Lcom/reandroid/arsc/model/ResourceEntry;)Ljava/lang/String;
    .locals 0

    .line 157
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->get()Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    .line 158
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getResTableMapEntry()Lcom/reandroid/arsc/value/ResTableMapEntry;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 160
    sget-object p1, Lcom/reandroid/arsc/value/AttributeType;->FORMATS:Lcom/reandroid/arsc/value/AttributeType;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getByType(Lcom/reandroid/arsc/value/AttributeType;)Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 162
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValueMap;->decodeValue()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private findArrayData(Lcom/reandroid/dex/model/DexInstruction;)Lcom/reandroid/dex/ins/InsArrayData;
    .locals 2

    .line 93
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->getRegister()I

    move-result p0

    .line 94
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->getPrevious()Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p1

    :goto_0
    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 96
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->getRegister()I

    move-result v1

    if-ne v1, p0, :cond_2

    .line 97
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->FILL_ARRAY_DATA:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexInstruction;->is(Lcom/reandroid/dex/ins/Opcode;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 98
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->getIns()Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/ins/InsFillArrayData;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsFillArrayData;->getInsArrayData()Lcom/reandroid/dex/ins/InsArrayData;

    move-result-object p0

    return-object p0

    .line 100
    :cond_0
    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->MOVE_OBJECT:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexInstruction;->is(Lcom/reandroid/dex/ins/Opcode;)Z

    move-result p0

    if-nez p0, :cond_1

    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->MOVE_OBJECT_16:Lcom/reandroid/dex/ins/Opcode;

    .line 101
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexInstruction;->is(Lcom/reandroid/dex/ins/Opcode;)Z

    move-result p0

    if-nez p0, :cond_1

    sget-object p0, Lcom/reandroid/dex/ins/Opcode;->MOVE_OBJECT_FROM16:Lcom/reandroid/dex/ins/Opcode;

    .line 102
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexInstruction;->is(Lcom/reandroid/dex/ins/Opcode;)Z

    move-result p0

    if-nez p0, :cond_1

    return-object v0

    :cond_1
    const/4 p0, 0x1

    .line 103
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/model/DexInstruction;->getRegister(I)I

    move-result p0

    .line 108
    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexInstruction;->getPrevious()Lcom/reandroid/dex/model/DexInstruction;

    move-result-object p1

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method private getSputObjectInstruction()Lcom/reandroid/dex/model/DexInstruction;
    .locals 4

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RDeclareStyleable;->getDexField()Lcom/reandroid/dex/model/DexField;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexField;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object v0

    .line 114
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->getStaticConstructor()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 118
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RDeclareStyleable;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    .line 119
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexMethod;->getInstructions()Ljava/util/Iterator;

    move-result-object v0

    .line 120
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 121
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/model/DexInstruction;

    .line 122
    sget-object v3, Lcom/reandroid/dex/ins/Opcode;->SPUT_OBJECT:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {v2, v3}, Lcom/reandroid/dex/model/DexInstruction;->is(Lcom/reandroid/dex/ins/Opcode;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Lcom/reandroid/dex/model/DexInstruction;->getKeyAsField()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/reandroid/dex/key/FieldKey;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    return-object v2

    :cond_2
    return-object v1
.end method

.method private toAttr(Lcom/reandroid/dex/resource/DeclareStyleable;Lcom/reandroid/arsc/chunk/TableBlock;Lcom/reandroid/arsc/item/IntegerReference;)Lcom/reandroid/dex/resource/DeclareStyleable$Attr;
    .locals 3

    .line 64
    invoke-interface {p3}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p3

    .line 65
    invoke-virtual {p2, p3}, Lcom/reandroid/arsc/chunk/TableBlock;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 66
    invoke-virtual {v0}, Lcom/reandroid/arsc/model/ResourceEntry;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 69
    invoke-virtual {v0}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object v1

    .line 70
    invoke-virtual {v0, p2}, Lcom/reandroid/arsc/model/ResourceEntry;->isContext(Lcom/reandroid/arsc/base/Block;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 71
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, ":"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 73
    :cond_0
    invoke-direct {p0, v0}, Lcom/reandroid/dex/resource/RDeclareStyleable;->decodeFormatValue(Lcom/reandroid/arsc/model/ResourceEntry;)Ljava/lang/String;

    move-result-object p0

    .line 74
    new-instance p2, Lcom/reandroid/dex/resource/DeclareStyleable$Attr;

    invoke-direct {p2, p1, p3, v1, p0}, Lcom/reandroid/dex/resource/DeclareStyleable$Attr;-><init>(Lcom/reandroid/dex/resource/DeclareStyleable;ILjava/lang/String;Ljava/lang/String;)V

    return-object p2

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public appendJavaValue(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 178
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RDeclareStyleable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 179
    const-string v0, "new int[]{"

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    const/4 v0, 0x0

    .line 180
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 181
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/item/IntegerReference;

    if-eqz v0, :cond_0

    .line 183
    const-string v0, ", "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 185
    :cond_0
    invoke-interface {v1}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendHex(I)V

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/16 p0, 0x7d

    .line 188
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public compareTo(Lcom/reandroid/dex/resource/RDeclareStyleable;)I
    .locals 0

    .line 208
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RDeclareStyleable;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/resource/RDeclareStyleable;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 47
    check-cast p1, Lcom/reandroid/dex/resource/RDeclareStyleable;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/resource/RDeclareStyleable;->compareTo(Lcom/reandroid/dex/resource/RDeclareStyleable;)I

    move-result p0

    return p0
.end method

.method public isValid()Z
    .locals 3

    .line 193
    invoke-super {p0}, Lcom/reandroid/dex/resource/RStyleableItem;->isValid()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 197
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RDeclareStyleable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v0, v1

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/item/IntegerReference;

    .line 198
    invoke-interface {v2}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v2

    invoke-static {v2}, Lcom/reandroid/arsc/chunk/PackageBlock;->isResourceId(I)Z

    move-result v2

    if-nez v2, :cond_1

    return v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    if-eqz v0, :cond_3

    const/4 p0, 0x1

    return p0

    :cond_3
    return v1
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            ">;"
        }
    .end annotation

    .line 78
    invoke-direct {p0}, Lcom/reandroid/dex/resource/RDeclareStyleable;->getSputObjectInstruction()Lcom/reandroid/dex/model/DexInstruction;

    move-result-object v0

    if-nez v0, :cond_0

    .line 80
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 82
    :cond_0
    invoke-direct {p0, v0}, Lcom/reandroid/dex/resource/RDeclareStyleable;->findArrayData(Lcom/reandroid/dex/model/DexInstruction;)Lcom/reandroid/dex/ins/InsArrayData;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayData;->getReferences()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 86
    :cond_1
    new-instance p0, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;-><init>(Lcom/reandroid/dex/model/DexInstruction;)V

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;->isValid()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 90
    :cond_2
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public serialize(Lcom/reandroid/arsc/chunk/TableBlock;Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 132
    const-string v1, "declare-styleable"

    invoke-interface {p2, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 133
    const-string v2, "name"

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RDeclareStyleable;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p2, v0, v2, v3}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 134
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RDeclareStyleable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/arsc/item/IntegerReference;

    .line 135
    invoke-interface {v3}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v3

    invoke-virtual {p1, v3}, Lcom/reandroid/arsc/chunk/TableBlock;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 136
    invoke-virtual {v3}, Lcom/reandroid/arsc/model/ResourceEntry;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    .line 139
    const-string v4, "attr"

    invoke-interface {p2, v0, v4}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const/4 v5, 0x0

    .line 140
    invoke-static {p2, v5}, Lcom/reandroid/apk/XmlHelper;->setIndent(Lorg/xmlpull/v1/XmlSerializer;Z)V

    .line 142
    invoke-direct {p0, p1, v3, p2}, Lcom/reandroid/dex/resource/RDeclareStyleable;->decodeAttributeName(Lcom/reandroid/arsc/chunk/TableBlock;Lcom/reandroid/arsc/model/ResourceEntry;Lorg/xmlpull/v1/XmlSerializer;)V

    .line 143
    invoke-direct {p0, v3, p2}, Lcom/reandroid/dex/resource/RDeclareStyleable;->decodeFormat(Lcom/reandroid/arsc/model/ResourceEntry;Lorg/xmlpull/v1/XmlSerializer;)V

    const/4 v3, 0x1

    .line 145
    invoke-static {p2, v3}, Lcom/reandroid/apk/XmlHelper;->setIndent(Lorg/xmlpull/v1/XmlSerializer;Z)V

    .line 146
    invoke-interface {p2, v0, v4}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_0

    .line 148
    :cond_1
    invoke-interface {p2, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method public toDeclareStyleable(Lcom/reandroid/arsc/chunk/TableBlock;)Lcom/reandroid/dex/resource/DeclareStyleable;
    .locals 3

    .line 56
    new-instance v0, Lcom/reandroid/dex/resource/DeclareStyleable;

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RDeclareStyleable;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/reandroid/dex/resource/DeclareStyleable;-><init>(Ljava/lang/String;)V

    .line 57
    new-instance v1, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v1}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RDeclareStyleable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/item/IntegerReference;

    .line 59
    invoke-direct {p0, v0, p1, v2}, Lcom/reandroid/dex/resource/RDeclareStyleable;->toAttr(Lcom/reandroid/dex/resource/DeclareStyleable;Lcom/reandroid/arsc/chunk/TableBlock;Lcom/reandroid/arsc/item/IntegerReference;)Lcom/reandroid/dex/resource/DeclareStyleable$Attr;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/reandroid/dex/resource/DeclareStyleable;->add(Lcom/reandroid/dex/resource/DeclareStyleable$Attr;)V

    goto :goto_0

    :cond_0
    return-object v0
.end method
