.class public Lcom/reandroid/dex/data/FieldDef;
.super Lcom/reandroid/dex/data/Def;
.source "FieldDef.java"

# interfaces
.implements Lcom/reandroid/dex/program/FieldProgram;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/data/Def<",
        "Lcom/reandroid/dex/id/FieldId;",
        ">;",
        "Lcom/reandroid/dex/program/FieldProgram;"
    }
.end annotation


# instance fields
.field private cachedStaticValue:Lcom/reandroid/dex/key/Key;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    .line 45
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->FIELD_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/data/Def;-><init>(ILcom/reandroid/dex/sections/SectionType;)V

    return-void
.end method

.method private appendStaticValue(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 110
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->getStaticValue()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 114
    invoke-direct {p0, v0}, Lcom/reandroid/dex/data/FieldDef;->isNonDefaultValue(Lcom/reandroid/dex/key/Key;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->isInitializedInStaticConstructor()Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    return-void

    .line 115
    :cond_1
    const-string p0, " = "

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 116
    invoke-interface {v0, p1}, Lcom/reandroid/dex/key/Key;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method private isNonDefaultValue(Lcom/reandroid/dex/key/Key;)Z
    .locals 3

    .line 120
    instance-of p0, p1, Lcom/reandroid/dex/key/PrimitiveKey;

    const/4 v0, 0x1

    if-eqz p0, :cond_1

    .line 121
    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey;

    .line 122
    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey;->getValueAsLong()J

    move-result-wide p0

    const-wide/16 v1, 0x0

    cmp-long p0, p0, v1

    if-eqz p0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0

    .line 124
    :cond_1
    instance-of p0, p1, Lcom/reandroid/dex/key/NullValueKey;

    xor-int/2addr p0, v0

    return p0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 91
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->getModifiers()Ljava/util/Iterator;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->appendModifiers(Ljava/util/Iterator;)V

    .line 95
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/FieldKey;->appendDefinition(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 97
    invoke-direct {p0, p1}, Lcom/reandroid/dex/data/FieldDef;->appendStaticValue(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 99
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v0

    .line 100
    invoke-virtual {v0}, Lcom/reandroid/dex/key/AnnotationSetKey;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 103
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentPlus()V

    .line 104
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 105
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentMinus()V

    .line 107
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->appendEnd(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void

    .line 88
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Null FieldKey"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method cachedStaticValue()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/reandroid/dex/data/FieldDef;->cachedStaticValue:Lcom/reandroid/dex/key/Key;

    return-object p0
.end method

.method cachedStaticValue(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/reandroid/dex/data/FieldDef;->cachedStaticValue:Lcom/reandroid/dex/key/Key;

    return-void
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/Smali;)V
    .locals 1

    .line 209
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliField;

    .line 210
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliField;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/FieldDef;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 211
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliField;->getAccessFlagsValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/FieldDef;->setAccessFlagsValue(I)V

    .line 212
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliField;->getHiddenApiFlags()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/FieldDef;->addHiddenApiFlags(Ljava/util/Iterator;)V

    .line 213
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliField;->hasAnnotation()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 214
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliField;->getAnnotationSetKey()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/FieldDef;->setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V

    .line 216
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliField;->getStaticValue()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 218
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/FieldDef;->setStaticValue(Lcom/reandroid/dex/key/Key;)V

    :cond_1
    return-void
.end method

.method public getKey()Lcom/reandroid/dex/key/FieldKey;
    .locals 0

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->getId()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/FieldId;

    if-eqz p0, :cond_0

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/dex/id/FieldId;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/MemberKey;
    .locals 0

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/ProgramKey;
    .locals 0

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    .line 194
    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->FIELD:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method public getStaticValue()Lcom/reandroid/dex/key/Key;
    .locals 1

    .line 59
    const-class v0, Lcom/reandroid/dex/data/StaticFieldDefArray;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/FieldDef;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/StaticFieldDefArray;

    if-eqz v0, :cond_0

    .line 62
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/StaticFieldDefArray;->getStaticValue(Lcom/reandroid/dex/data/FieldDef;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public isInitializedInStaticConstructor()Z
    .locals 1

    .line 127
    const-class v0, Lcom/reandroid/dex/data/StaticFieldDefArray;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/FieldDef;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/StaticFieldDefArray;

    if-eqz v0, :cond_0

    .line 130
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/data/StaticFieldDefArray;->isInitializedInStaticConstructor(Lcom/reandroid/dex/data/FieldDef;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/data/Def;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/data/Def<",
            "*>;)V"
        }
    .end annotation

    .line 199
    invoke-super {p0, p1}, Lcom/reandroid/dex/data/Def;->merge(Lcom/reandroid/dex/data/Def;)V

    .line 200
    check-cast p1, Lcom/reandroid/dex/data/FieldDef;

    .line 201
    invoke-virtual {p1}, Lcom/reandroid/dex/data/FieldDef;->getStaticValue()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 203
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/FieldDef;->setStaticValue(Lcom/reandroid/dex/key/Key;)V

    :cond_0
    return-void
.end method

.method protected onRefreshed()V
    .locals 0

    .line 157
    invoke-super {p0}, Lcom/reandroid/dex/data/Def;->onRefreshed()V

    .line 158
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->validateStaticValue()V

    return-void
.end method

.method public setStaticValue(Lcom/reandroid/dex/key/Key;)V
    .locals 2

    .line 67
    const-class v0, Lcom/reandroid/dex/data/StaticFieldDefArray;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/FieldDef;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/data/StaticFieldDefArray;

    if-eqz v0, :cond_0

    .line 73
    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/data/StaticFieldDefArray;->setStaticValue(Lcom/reandroid/dex/data/FieldDef;Lcom/reandroid/dex/key/Key;)V

    .line 74
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->validateStaticValue()V

    return-void

    .line 70
    :cond_0
    new-instance p1, Lcom/reandroid/dex/base/DexException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Not a member of StaticFieldDefArray: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->getModifiers()Ljava/util/Iterator;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/dex/common/Modifier;->toString(Ljava/util/Iterator;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public bridge synthetic toSmali()Lcom/reandroid/dex/smali/model/SmaliDef;
    .locals 0

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->toSmali()Lcom/reandroid/dex/smali/model/SmaliField;

    move-result-object p0

    return-object p0
.end method

.method public toSmali()Lcom/reandroid/dex/smali/model/SmaliField;
    .locals 2

    .line 224
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliField;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliField;-><init>()V

    .line 225
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliField;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 226
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->getAccessFlagsValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliField;->setAccessFlagsValue(I)V

    .line 227
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->getHiddenApiFlagsValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliField;->setHiddenApiFlagsValue(I)V

    .line 228
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->getStaticValue()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliField;->setStaticValue(Lcom/reandroid/dex/key/Key;)V

    .line 229
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliField;->setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 235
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

    .line 137
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->getId()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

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

    .line 152
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->getStaticValue()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->singleOne(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public uses(Lcom/reandroid/dex/key/Key;)Z
    .locals 2

    .line 141
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v0

    .line 142
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 145
    :cond_0
    invoke-interface {v0, p1}, Lcom/reandroid/dex/key/Key;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 148
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->getStaticValue()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public validateStaticValue()V
    .locals 7

    .line 163
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->getStaticValue()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 167
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v1

    .line 168
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->isStatic()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 173
    invoke-virtual {v1}, Lcom/reandroid/dex/key/FieldKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    .line 174
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->isPrimitive()Z

    move-result v2

    instance-of v3, v0, Lcom/reandroid/dex/key/PrimitiveKey;

    const-string v4, ", in field: "

    if-ne v2, v3, :cond_3

    .line 178
    const-string v2, "Mismatch in type: "

    if-eqz v3, :cond_0

    .line 179
    move-object v3, v0

    check-cast v3, Lcom/reandroid/dex/key/PrimitiveKey;

    invoke-virtual {v3}, Lcom/reandroid/dex/key/PrimitiveKey;->valueType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v3

    .line 180
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 181
    new-instance v5, Lcom/reandroid/dex/base/DexException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " vs "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, ", for value: "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 184
    invoke-static {v0}, Lcom/reandroid/dex/smali/SmaliWriter;->toStringSafe(Lcom/reandroid/dex/smali/SmaliFormat;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v5, p0}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 186
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->isPrimitive()Z

    move-result v3

    if-nez v3, :cond_2

    :cond_1
    return-void

    .line 187
    :cond_2
    new-instance v3, Lcom/reandroid/dex/base/DexException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " vs L , for value: "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 189
    invoke-static {v0}, Lcom/reandroid/dex/smali/SmaliWriter;->toStringSafe(Lcom/reandroid/dex/smali/SmaliFormat;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v3, p0}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 175
    :cond_3
    new-instance p0, Lcom/reandroid/dex/base/DexException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Mismatch in type object vs primitive for value: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 176
    invoke-static {v0}, Lcom/reandroid/dex/smali/SmaliWriter;->toStringSafe(Lcom/reandroid/dex/smali/SmaliFormat;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 169
    :cond_4
    new-instance v2, Lcom/reandroid/dex/base/DexException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Instance field could not have initial value: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 170
    invoke-virtual {p0}, Lcom/reandroid/dex/data/FieldDef;->getAccessFlags()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/common/Modifier;->toString(Ljava/util/Iterator;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, " "

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " = "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 171
    invoke-static {v0}, Lcom/reandroid/dex/smali/SmaliWriter;->toStringSafe(Lcom/reandroid/dex/smali/SmaliFormat;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw v2
.end method
