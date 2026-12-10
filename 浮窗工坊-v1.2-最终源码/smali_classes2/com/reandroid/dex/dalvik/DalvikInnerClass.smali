.class public Lcom/reandroid/dex/dalvik/DalvikInnerClass;
.super Lcom/reandroid/dex/dalvik/DalvikAnnotation;
.source "DalvikInnerClass.java"

# interfaces
.implements Lcom/reandroid/dex/program/AccessibleItem;


# direct methods
.method private constructor <init>(Lcom/reandroid/dex/program/AnnotatedProgram;)V
    .locals 1

    .line 36
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_InnerClass:Lcom/reandroid/dex/key/TypeKey;

    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;-><init>(Lcom/reandroid/dex/program/AnnotatedProgram;Lcom/reandroid/dex/key/TypeKey;)V

    return-void
.end method

.method public static getOrCreate(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikInnerClass;
    .locals 7

    .line 84
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_InnerClass:Lcom/reandroid/dex/key/TypeKey;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/AnnotatedProgram;->hasAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 87
    instance-of v0, p0, Lcom/reandroid/dex/program/ClassProgram;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 88
    move-object v0, p0

    check-cast v0, Lcom/reandroid/dex/program/ClassProgram;

    .line 89
    invoke-interface {v0}, Lcom/reandroid/dex/program/ClassProgram;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/dex/key/TypeKey;->getSimpleInnerName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object v2

    .line 90
    invoke-interface {v0}, Lcom/reandroid/dex/program/ClassProgram;->getAccessFlagsValue()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    move v0, v1

    :goto_0
    if-nez v2, :cond_1

    .line 93
    sget-object v2, Lcom/reandroid/dex/key/NullValueKey;->INSTANCE:Lcom/reandroid/dex/key/NullValueKey;

    .line 95
    :cond_1
    sget-object v3, Lcom/reandroid/dex/common/AnnotationVisibility;->SYSTEM:Lcom/reandroid/dex/common/AnnotationVisibility;

    sget-object v4, Lcom/reandroid/dex/key/TypeKey;->DALVIK_InnerClass:Lcom/reandroid/dex/key/TypeKey;

    const/4 v5, 0x2

    new-array v5, v5, [Lcom/reandroid/dex/key/AnnotationElementKey;

    sget-object v6, Lcom/reandroid/dex/key/Key;->DALVIK_accessFlags:Ljava/lang/String;

    .line 98
    invoke-static {v0}, Lcom/reandroid/dex/key/PrimitiveKey;->of(I)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/reandroid/dex/key/AnnotationElementKey;->create(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object v0

    aput-object v0, v5, v1

    sget-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_name:Ljava/lang/String;

    .line 99
    invoke-static {v0, v2}, Lcom/reandroid/dex/key/AnnotationElementKey;->create(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, v5, v1

    .line 95
    invoke-static {v3, v4, v5}, Lcom/reandroid/dex/key/AnnotationItemKey;->create(Lcom/reandroid/dex/common/AnnotationVisibility;Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/AnnotatedProgram;->addAnnotation(Lcom/reandroid/dex/key/AnnotationItemKey;)V

    .line 103
    :cond_2
    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikInnerClass;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikInnerClass;

    move-result-object p0

    return-object p0
.end method

.method public static of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikInnerClass;
    .locals 1

    .line 78
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_InnerClass:Lcom/reandroid/dex/key/TypeKey;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/AnnotatedProgram;->hasAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 79
    new-instance v0, Lcom/reandroid/dex/dalvik/DalvikInnerClass;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/dalvik/DalvikInnerClass;-><init>(Lcom/reandroid/dex/program/AnnotatedProgram;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public getAccessFlagsValue()I
    .locals 2

    .line 41
    sget-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_accessFlags:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dalvik/DalvikInnerClass;->readValue(Ljava/lang/String;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    .line 42
    instance-of v0, p0, Lcom/reandroid/dex/key/PrimitiveKey;

    if-eqz v0, :cond_0

    .line 43
    check-cast p0, Lcom/reandroid/dex/key/PrimitiveKey;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->getValueAsLong()J

    move-result-wide v0

    long-to-int p0, v0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getElementType()Ljava/lang/annotation/ElementType;
    .locals 0

    .line 54
    sget-object p0, Ljava/lang/annotation/ElementType;->TYPE:Ljava/lang/annotation/ElementType;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 58
    sget-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_name:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dalvik/DalvikInnerClass;->readValue(Ljava/lang/String;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    .line 59
    instance-of v0, p0, Lcom/reandroid/dex/key/StringKey;

    if-eqz v0, :cond_0

    .line 60
    check-cast p0, Lcom/reandroid/dex/key/StringKey;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public hasName()Z
    .locals 1

    .line 65
    sget-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_name:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dalvik/DalvikInnerClass;->readValue(Ljava/lang/String;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    instance-of p0, p0, Lcom/reandroid/dex/key/StringKey;

    return p0
.end method

.method public setAccessFlagsValue(I)V
    .locals 1

    .line 49
    sget-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_accessFlags:Ljava/lang/String;

    invoke-static {p1}, Lcom/reandroid/dex/key/PrimitiveKey;->of(I)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/dalvik/DalvikInnerClass;->writeValue(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 1

    if-nez p1, :cond_0

    .line 68
    sget-object p1, Lcom/reandroid/dex/key/NullValueKey;->INSTANCE:Lcom/reandroid/dex/key/NullValueKey;

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    .line 69
    :goto_0
    sget-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_name:Ljava/lang/String;

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/dalvik/DalvikInnerClass;->writeValue(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 74
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikInnerClass;->getAccessFlags()Ljava/util/Iterator;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/dex/common/AccessFlag;->toString(Ljava/util/Iterator;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikInnerClass;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
