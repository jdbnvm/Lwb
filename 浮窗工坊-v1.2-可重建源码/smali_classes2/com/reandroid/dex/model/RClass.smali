.class public Lcom/reandroid/dex/model/RClass;
.super Lcom/reandroid/dex/model/DexClass;
.source "RClass.java"


# static fields
.field static final EMPTY_TABLE:Lcom/reandroid/arsc/chunk/TableBlock;

.field private static final SIMPLE_NAME_PREFIX:Ljava/lang/String; = "R$"


# direct methods
.method public static synthetic $r8$lambda$pDK0YcyJylfzly2MexM_DLPPnNI(Lcom/reandroid/dex/model/RClass;Lcom/reandroid/dex/data/FieldDef;)Lcom/reandroid/dex/model/RField;
    .locals 0

    invoke-direct {p0, p1}, Lcom/reandroid/dex/model/RClass;->createRField(Lcom/reandroid/dex/data/FieldDef;)Lcom/reandroid/dex/model/RField;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 202
    new-instance v0, Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/TableBlock;-><init>()V

    sput-object v0, Lcom/reandroid/dex/model/RClass;->EMPTY_TABLE:Lcom/reandroid/arsc/chunk/TableBlock;

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/dex/model/DexClass;)V
    .locals 1

    .line 49
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->getDexLayout()Lcom/reandroid/dex/model/DexLayout;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/model/RClass;-><init>(Lcom/reandroid/dex/model/DexLayout;Lcom/reandroid/dex/id/ClassId;)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/dex/model/DexLayout;Lcom/reandroid/dex/id/ClassId;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/model/DexClass;-><init>(Lcom/reandroid/dex/model/DexLayout;Lcom/reandroid/dex/id/ClassId;)V

    return-void
.end method

.method private createRField(Lcom/reandroid/dex/data/FieldDef;)Lcom/reandroid/dex/model/RField;
    .locals 1

    .line 102
    invoke-virtual {p1}, Lcom/reandroid/dex/data/FieldDef;->isStatic()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 103
    invoke-virtual {p1}, Lcom/reandroid/dex/data/FieldDef;->getStaticValue()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/dex/model/RField;->isResourceIdValue(Lcom/reandroid/dex/key/Key;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 104
    new-instance v0, Lcom/reandroid/dex/model/RField;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/model/RField;-><init>(Lcom/reandroid/dex/model/RClass;Lcom/reandroid/dex/data/FieldDef;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private ensureDalvikEnclosingClass()V
    .locals 2

    .line 139
    invoke-virtual {p0}, Lcom/reandroid/dex/model/RClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 143
    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getEnclosingClass()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    .line 144
    invoke-virtual {v0, v1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    return-void

    .line 148
    :cond_1
    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikEnclosingClass;->getOrCreate(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikEnclosingClass;

    move-result-object p0

    .line 149
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dalvik/DalvikEnclosingClass;->setEnclosing(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method private ensureDalvikInnerClass()V
    .locals 4

    .line 124
    invoke-virtual {p0}, Lcom/reandroid/dex/model/RClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 128
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getSimpleInnerName()Ljava/lang/String;

    move-result-object v1

    .line 129
    sget-object v2, Lcom/reandroid/dex/common/AccessFlag;->SYNTHETIC:Lcom/reandroid/dex/common/AccessFlag;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/RClass;->getAccessFlagsValue()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/reandroid/dex/common/AccessFlag;->isSet(I)Z

    move-result v2

    if-nez v2, :cond_1

    .line 130
    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 131
    invoke-static {v1}, Lcom/reandroid/utils/StringsUtil;->isDigits(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const/4 v1, 0x0

    .line 134
    :cond_2
    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikInnerClass;->getOrCreate(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikInnerClass;

    move-result-object v0

    .line 135
    invoke-virtual {v0, v1}, Lcom/reandroid/dex/dalvik/DalvikInnerClass;->setName(Ljava/lang/String;)V

    .line 136
    invoke-virtual {p0}, Lcom/reandroid/dex/model/RClass;->getAccessFlagsValue()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/dalvik/DalvikInnerClass;->setAccessFlagsValue(I)V

    return-void
.end method

.method private initializeAnnotations()V
    .locals 0

    .line 119
    invoke-direct {p0}, Lcom/reandroid/dex/model/RClass;->ensureDalvikEnclosingClass()V

    .line 120
    invoke-direct {p0}, Lcom/reandroid/dex/model/RClass;->ensureDalvikInnerClass()V

    return-void
.end method

.method static isRClassName(Lcom/reandroid/dex/id/ClassId;)Z
    .locals 0

    if-eqz p0, :cond_0

    .line 159
    invoke-virtual {p0}, Lcom/reandroid/dex/id/ClassId;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/model/RClass;->isRClassName(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static isRClassName(Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 167
    :cond_0
    invoke-static {p0}, Lcom/reandroid/dex/model/RClass;->toResourceTypeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method public static serializePublicXml(Ljava/util/Collection;Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/reandroid/dex/model/RField;",
            ">;",
            "Lorg/xmlpull/v1/XmlSerializer;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 182
    const-string v0, "utf-8"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 183
    const-string v0, "\n"

    invoke-interface {p1, v0}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 184
    sget-object v2, Lcom/reandroid/arsc/chunk/PackageBlock;->TAG_resources:Ljava/lang/String;

    invoke-interface {p1, v1, v2}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 186
    new-instance v2, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v2}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    .line 187
    invoke-interface {v2, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 188
    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object p0

    invoke-interface {v2, p0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 189
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/model/RField;

    .line 190
    invoke-virtual {v2, p1}, Lcom/reandroid/dex/model/RField;->serializePublicXml(Lorg/xmlpull/v1/XmlSerializer;)V

    goto :goto_0

    .line 193
    :cond_0
    invoke-interface {p1, v0}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 194
    sget-object p0, Lcom/reandroid/arsc/chunk/PackageBlock;->TAG_resources:Ljava/lang/String;

    invoke-interface {p1, v1, p0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 195
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    .line 196
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlSerializer;->flush()V

    .line 197
    invoke-static {p1}, Lcom/reandroid/utils/io/IOUtil;->close(Ljava/lang/Object;)V

    return-void
.end method

.method private static toResourceTypeName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 170
    invoke-static {p0}, Lcom/reandroid/dex/common/DexUtils;->getSimpleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 172
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-lt v0, v1, :cond_1

    const-string v0, "R$"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 175
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x24

    .line 176
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_0

    return-object v2

    :cond_0
    return-object p0

    :cond_1
    return-object v2
.end method


# virtual methods
.method public bridge synthetic getOrCreateStaticField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/model/DexField;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/RClass;->getOrCreateStaticField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/model/RField;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateStaticField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/model/RField;
    .locals 1

    .line 90
    new-instance v0, Lcom/reandroid/dex/model/RField;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/RClass;->getOrCreateStatic(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/data/FieldDef;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/model/RField;-><init>(Lcom/reandroid/dex/model/RClass;Lcom/reandroid/dex/data/FieldDef;)V

    return-object v0
.end method

.method public getResourceType()Ljava/lang/String;
    .locals 0

    .line 85
    invoke-virtual {p0}, Lcom/reandroid/dex/model/RClass;->getDefining()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/model/RClass;->toResourceTypeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getStaticFields()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/DexField;",
            ">;"
        }
    .end annotation

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/dex/model/RClass;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 97
    invoke-virtual {v0}, Lcom/reandroid/dex/data/ClassData;->getStaticFields()Ljava/util/Iterator;

    move-result-object v0

    new-instance v1, Lcom/reandroid/dex/model/RClass$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/reandroid/dex/model/RClass$$ExternalSyntheticLambda1;-><init>(Lcom/reandroid/dex/model/RClass;)V

    .line 96
    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 99
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public initialize()V
    .locals 2

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/dex/model/RClass;->getId()Lcom/reandroid/dex/id/ClassId;

    move-result-object v0

    .line 111
    sget-object v1, Lcom/reandroid/dex/key/TypeKey;->OBJECT:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/id/ClassId;->setSuperClass(Lcom/reandroid/dex/key/TypeKey;)V

    .line 112
    const-string v1, "R.java"

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/id/ClassId;->setSourceFile(Ljava/lang/String;)V

    .line 115
    invoke-direct {p0}, Lcom/reandroid/dex/model/RClass;->initializeAnnotations()V

    return-void
.end method

.method public load(Lcom/reandroid/arsc/model/ResourceEntry;)Lcom/reandroid/dex/model/RField;
    .locals 3

    .line 56
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 59
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/dex/model/RField;->sanitizeResourceName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/dex/model/RClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    sget-object v2, Lcom/reandroid/dex/key/TypeKey;->TYPE_I:Lcom/reandroid/dex/key/TypeKey;

    invoke-static {v1, v0, v2}, Lcom/reandroid/dex/key/FieldKey;->create(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object v0

    .line 61
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/RClass;->getOrCreateStaticField(Lcom/reandroid/dex/key/FieldKey;)Lcom/reandroid/dex/model/RField;

    move-result-object p0

    .line 62
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getResourceId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/RField;->setResourceId(I)V

    return-object p0
.end method

.method public loadAll(Ljava/util/Iterator;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/arsc/model/ResourceEntry;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/model/RField;",
            ">;"
        }
    .end annotation

    .line 53
    new-instance v0, Lcom/reandroid/dex/model/RClass$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/model/RClass$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/dex/model/RClass;)V

    invoke-static {p1, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public toJavaDeclare()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    .line 66
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/RClass;->toJavaDeclare(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toJavaDeclare(Z)Ljava/lang/String;
    .locals 2

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "    public static class "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/dex/model/RClass;->getResourceType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    const-string v1, " {"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/model/RClass;->getStaticFields()Ljava/util/Iterator;

    move-result-object p0

    .line 75
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 76
    const-string v1, "\n        "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/model/RField;

    .line 78
    invoke-virtual {v1, p1}, Lcom/reandroid/dex/model/RField;->toJavaDeclare(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 80
    :cond_0
    const-string p0, "\n    }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 154
    invoke-virtual {p0}, Lcom/reandroid/dex/model/RClass;->toJavaDeclare()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
