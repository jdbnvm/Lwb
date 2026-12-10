.class public Lcom/reandroid/dex/dalvik/DalvikMethodParameters;
.super Lcom/reandroid/dex/dalvik/DalvikAnnotation;
.source "DalvikMethodParameters.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/dalvik/DalvikMethodParameters$Data;
    }
.end annotation


# static fields
.field private static final ACCESS_FLAGS_MASK:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 40
    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->FINAL:Lcom/reandroid/dex/common/AccessFlag;

    invoke-virtual {v0}, Lcom/reandroid/dex/common/AccessFlag;->getValue()I

    move-result v0

    sget-object v1, Lcom/reandroid/dex/common/AccessFlag;->MANDATED:Lcom/reandroid/dex/common/AccessFlag;

    .line 41
    invoke-virtual {v1}, Lcom/reandroid/dex/common/AccessFlag;->getValue()I

    move-result v1

    or-int/2addr v0, v1

    sget-object v1, Lcom/reandroid/dex/common/AccessFlag;->SYNTHETIC:Lcom/reandroid/dex/common/AccessFlag;

    invoke-virtual {v1}, Lcom/reandroid/dex/common/AccessFlag;->getValue()I

    move-result v1

    or-int/2addr v0, v1

    sput v0, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->ACCESS_FLAGS_MASK:I

    return-void
.end method

.method private constructor <init>(Lcom/reandroid/dex/program/MethodProgram;)V
    .locals 1

    .line 44
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_MethodParameters:Lcom/reandroid/dex/key/TypeKey;

    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;-><init>(Lcom/reandroid/dex/program/AnnotatedProgram;Lcom/reandroid/dex/key/TypeKey;)V

    return-void
.end method

.method public static getOrCreate(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikMethodParameters;
    .locals 7

    .line 157
    instance-of v0, p0, Lcom/reandroid/dex/program/MethodProgram;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_MethodParameters:Lcom/reandroid/dex/key/TypeKey;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/AnnotatedProgram;->hasAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 158
    move-object v0, p0

    check-cast v0, Lcom/reandroid/dex/program/MethodProgram;

    invoke-interface {v0}, Lcom/reandroid/dex/program/MethodProgram;->getParametersCount()I

    move-result v0

    .line 159
    sget-object v1, Lcom/reandroid/dex/common/AnnotationVisibility;->SYSTEM:Lcom/reandroid/dex/common/AnnotationVisibility;

    sget-object v2, Lcom/reandroid/dex/key/TypeKey;->DALVIK_MethodParameters:Lcom/reandroid/dex/key/TypeKey;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/reandroid/dex/key/AnnotationElementKey;

    sget-object v4, Lcom/reandroid/dex/key/Key;->DALVIK_accessFlags:Ljava/lang/String;

    .line 163
    invoke-static {}, Lcom/reandroid/dex/key/ArrayValueKey;->empty()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v5

    sget-object v6, Lcom/reandroid/dex/common/AccessFlag;->SYNTHETIC:Lcom/reandroid/dex/common/AccessFlag;

    invoke-virtual {v6}, Lcom/reandroid/dex/common/AccessFlag;->getValue()I

    move-result v6

    invoke-static {v6}, Lcom/reandroid/dex/key/PrimitiveKey;->of(I)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object v6

    invoke-virtual {v5, v0, v6}, Lcom/reandroid/dex/key/ArrayValueKey;->setSize(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v5

    .line 162
    invoke-static {v4, v5}, Lcom/reandroid/dex/key/AnnotationElementKey;->create(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Lcom/reandroid/dex/key/Key;->DALVIK_names:Ljava/lang/String;

    .line 165
    invoke-static {}, Lcom/reandroid/dex/key/ArrayValueKey;->empty()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v5

    sget-object v6, Lcom/reandroid/dex/key/StringKey;->EMPTY:Lcom/reandroid/dex/key/StringKey;

    invoke-virtual {v5, v0, v6}, Lcom/reandroid/dex/key/ArrayValueKey;->setSize(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v0

    .line 164
    invoke-static {v4, v0}, Lcom/reandroid/dex/key/AnnotationElementKey;->create(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object v0

    const/4 v4, 0x1

    aput-object v0, v3, v4

    .line 159
    invoke-static {v1, v2, v3}, Lcom/reandroid/dex/key/AnnotationItemKey;->create(Lcom/reandroid/dex/common/AnnotationVisibility;Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/AnnotatedProgram;->addAnnotation(Lcom/reandroid/dex/key/AnnotationItemKey;)V

    .line 169
    :cond_0
    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikMethodParameters;

    move-result-object p0

    return-object p0
.end method

.method public static of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikMethodParameters;
    .locals 1

    .line 150
    instance-of v0, p0, Lcom/reandroid/dex/program/MethodProgram;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_MethodParameters:Lcom/reandroid/dex/key/TypeKey;

    .line 151
    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/AnnotatedProgram;->hasAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 152
    new-instance v0, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;

    check-cast p0, Lcom/reandroid/dex/program/MethodProgram;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;-><init>(Lcom/reandroid/dex/program/MethodProgram;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public ensureSize(I)V
    .locals 1

    .line 138
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->size()I

    move-result v0

    if-le p1, v0, :cond_0

    .line 139
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->setSize(I)V

    :cond_0
    return-void
.end method

.method public get(I)Lcom/reandroid/dex/dalvik/DalvikMethodParameters$Data;
    .locals 1

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->getAnnotatedProgram()Lcom/reandroid/dex/program/MethodProgram;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/reandroid/dex/program/MethodProgram;->getParameter(I)Lcom/reandroid/dex/program/MethodParameter;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->get(Lcom/reandroid/dex/program/MethodParameter;)Lcom/reandroid/dex/dalvik/DalvikMethodParameters$Data;

    move-result-object p0

    return-object p0
.end method

.method public get(Lcom/reandroid/dex/program/MethodParameter;)Lcom/reandroid/dex/dalvik/DalvikMethodParameters$Data;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 59
    :cond_0
    invoke-interface {p1}, Lcom/reandroid/dex/program/MethodParameter;->getDefinitionIndex()I

    move-result v1

    if-ltz v1, :cond_1

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 63
    new-instance v0, Lcom/reandroid/dex/dalvik/DalvikMethodParameters$Data;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters$Data;-><init>(Lcom/reandroid/dex/dalvik/DalvikMethodParameters;Lcom/reandroid/dex/program/MethodParameter;)V

    :cond_1
    return-object v0
.end method

.method public getAccessFlags(I)I
    .locals 0

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->getAccessFlags()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 68
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayValueKey;->getInt(I)I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getAccessFlags()Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 1

    .line 143
    sget-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_accessFlags:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->readValue(Ljava/lang/String;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ArrayKey;

    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayValueKey;->create(Lcom/reandroid/dex/key/ArrayKey;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getAnnotatedProgram()Lcom/reandroid/dex/program/AnnotatedProgram;
    .locals 0

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->getAnnotatedProgram()Lcom/reandroid/dex/program/MethodProgram;

    move-result-object p0

    return-object p0
.end method

.method public getAnnotatedProgram()Lcom/reandroid/dex/program/MethodProgram;
    .locals 0

    .line 49
    invoke-super {p0}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;->getAnnotatedProgram()Lcom/reandroid/dex/program/AnnotatedProgram;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/program/MethodProgram;

    return-object p0
.end method

.method public getName(I)Ljava/lang/String;
    .locals 0

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->getNames()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 84
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayValueKey;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getNames()Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 1

    .line 146
    sget-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_names:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->readValue(Ljava/lang/String;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ArrayKey;

    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayValueKey;->create(Lcom/reandroid/dex/key/ArrayKey;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public setAccessFlags(II)V
    .locals 2

    .line 73
    sget v0, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->ACCESS_FLAGS_MASK:I

    and-int/2addr v0, p2

    if-nez v0, :cond_0

    .line 75
    sget-object p2, Lcom/reandroid/dex/common/AccessFlag;->SYNTHETIC:Lcom/reandroid/dex/common/AccessFlag;

    invoke-virtual {p2}, Lcom/reandroid/dex/common/AccessFlag;->getValue()I

    move-result v0

    :cond_0
    add-int/lit8 p2, p1, 0x1

    .line 77
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->ensureSize(I)V

    .line 78
    sget-object p2, Lcom/reandroid/dex/key/Key;->DALVIK_accessFlags:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->getAccessFlags()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v1

    .line 79
    invoke-static {v0}, Lcom/reandroid/dex/key/PrimitiveKey;->of(I)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Lcom/reandroid/dex/key/ArrayValueKey;->set(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p1

    .line 78
    invoke-virtual {p0, p2, p1}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->writeValue(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setName(ILjava/lang/String;)V
    .locals 2

    add-int/lit8 v0, p1, 0x1

    .line 89
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->ensureSize(I)V

    if-nez p2, :cond_0

    .line 92
    sget-object p2, Lcom/reandroid/dex/key/NullValueKey;->INSTANCE:Lcom/reandroid/dex/key/NullValueKey;

    goto :goto_0

    .line 94
    :cond_0
    invoke-static {p2}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p2

    .line 96
    :goto_0
    sget-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_names:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->getNames()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Lcom/reandroid/dex/key/ArrayValueKey;->set(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->writeValue(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setSize(I)V
    .locals 2

    if-gez p1, :cond_0

    const/4 p1, 0x0

    .line 119
    :cond_0
    sget-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_accessFlags:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->readValue(Ljava/lang/String;)Lcom/reandroid/dex/key/Key;

    move-result-object v0

    .line 120
    instance-of v1, v0, Lcom/reandroid/dex/key/ArrayKey;

    if-eqz v1, :cond_1

    .line 121
    check-cast v0, Lcom/reandroid/dex/key/ArrayKey;

    goto :goto_0

    .line 123
    :cond_1
    invoke-static {}, Lcom/reandroid/dex/key/ArrayValueKey;->empty()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v0

    .line 125
    :goto_0
    sget-object v1, Lcom/reandroid/dex/common/AccessFlag;->SYNTHETIC:Lcom/reandroid/dex/common/AccessFlag;

    invoke-virtual {v1}, Lcom/reandroid/dex/common/AccessFlag;->getValue()I

    move-result v1

    invoke-static {v1}, Lcom/reandroid/dex/key/PrimitiveKey;->of(I)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/reandroid/dex/key/ArrayKey;->setSize(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object v0

    .line 126
    sget-object v1, Lcom/reandroid/dex/key/Key;->DALVIK_accessFlags:Ljava/lang/String;

    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->writeValue(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)V

    .line 128
    sget-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_names:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->readValue(Ljava/lang/String;)Lcom/reandroid/dex/key/Key;

    move-result-object v0

    .line 129
    instance-of v1, v0, Lcom/reandroid/dex/key/ArrayKey;

    if-eqz v1, :cond_2

    .line 130
    check-cast v0, Lcom/reandroid/dex/key/ArrayKey;

    goto :goto_1

    .line 132
    :cond_2
    invoke-static {}, Lcom/reandroid/dex/key/ArrayValueKey;->empty()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v0

    .line 134
    :goto_1
    sget-object v1, Lcom/reandroid/dex/key/StringKey;->EMPTY:Lcom/reandroid/dex/key/StringKey;

    invoke-virtual {v0, p1, v1}, Lcom/reandroid/dex/key/ArrayKey;->setSize(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p1

    .line 135
    sget-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_names:Ljava/lang/String;

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->writeValue(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public size()I
    .locals 3

    .line 100
    sget-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_accessFlags:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->readValue(Ljava/lang/String;)Lcom/reandroid/dex/key/Key;

    move-result-object v0

    .line 101
    instance-of v1, v0, Lcom/reandroid/dex/key/ArrayKey;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 102
    check-cast v0, Lcom/reandroid/dex/key/ArrayKey;

    invoke-virtual {v0}, Lcom/reandroid/dex/key/ArrayKey;->size()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v2

    .line 106
    :goto_0
    sget-object v1, Lcom/reandroid/dex/key/Key;->DALVIK_names:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->readValue(Ljava/lang/String;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    .line 107
    instance-of v1, p0, Lcom/reandroid/dex/key/ArrayKey;

    if-eqz v1, :cond_1

    .line 108
    check-cast p0, Lcom/reandroid/dex/key/ArrayKey;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/ArrayKey;->size()I

    move-result p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/NumbersUtil;->min(II)I

    move-result p0

    return p0

    :cond_1
    return v2
.end method
