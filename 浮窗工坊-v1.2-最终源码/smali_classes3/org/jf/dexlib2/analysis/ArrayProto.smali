.class public Lorg/jf/dexlib2/analysis/ArrayProto;
.super Ljava/lang/Object;
.source "ArrayProto.java"

# interfaces
.implements Lorg/jf/dexlib2/analysis/TypeProto;


# static fields
.field private static final BRACKETS:Ljava/lang/String;


# instance fields
.field protected final classPath:Lorg/jf/dexlib2/analysis/ClassPath;

.field protected final dimensions:I

.field protected final elementType:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 156
    const-string v0, "["

    const/16 v1, 0x100

    invoke-static {v0, v1}, Lorg/jf/util/StringUtils;->repeat(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/jf/dexlib2/analysis/ArrayProto;->BRACKETS:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lorg/jf/dexlib2/analysis/ClassPath;Ljava/lang/String;)V
    .locals 3

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lorg/jf/dexlib2/analysis/ArrayProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    const/4 p1, 0x0

    .line 53
    :cond_0
    invoke-virtual {p2, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x5b

    const-string v2, "Invalid array type: %s"

    if-ne v0, v1, :cond_1

    add-int/lit8 p1, p1, 0x1

    .line 55
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-ne p1, v0, :cond_0

    .line 56
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, v2, p1}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    :cond_1
    if-eqz p1, :cond_2

    .line 64
    iput p1, p0, Lorg/jf/dexlib2/analysis/ArrayProto;->dimensions:I

    .line 65
    invoke-virtual {p2, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/analysis/ArrayProto;->elementType:Ljava/lang/String;

    return-void

    .line 61
    :cond_2
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, v2, p1}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method private static makeArrayType(Ljava/lang/String;I)Ljava/lang/String;
    .locals 3

    .line 160
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lorg/jf/dexlib2/analysis/ArrayProto;->BRACKETS:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public findMethodIndexInVtable(Lorg/jf/dexlib2/iface/reference/MethodReference;)I
    .locals 1

    .line 181
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ArrayProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    const-string v0, "Ljava/lang/Object;"

    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object p0

    invoke-interface {p0, p1}, Lorg/jf/dexlib2/analysis/TypeProto;->findMethodIndexInVtable(Lorg/jf/dexlib2/iface/reference/MethodReference;)I

    move-result p0

    return p0
.end method

.method public getClassPath()Lorg/jf/dexlib2/analysis/ClassPath;
    .locals 0

    .line 72
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ArrayProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    return-object p0
.end method

.method public getCommonSuperclass(Lorg/jf/dexlib2/analysis/TypeProto;)Lorg/jf/dexlib2/analysis/TypeProto;
    .locals 5

    .line 112
    instance-of v0, p1, Lorg/jf/dexlib2/analysis/ArrayProto;

    const-string v1, "Ljava/lang/Object;"

    if-eqz v0, :cond_4

    .line 113
    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ArrayProto;->getElementType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jf/dexlib2/util/TypeUtils;->isPrimitiveType(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    move-object v0, p1

    check-cast v0, Lorg/jf/dexlib2/analysis/ArrayProto;

    .line 114
    invoke-virtual {v0}, Lorg/jf/dexlib2/analysis/ArrayProto;->getElementType()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lorg/jf/dexlib2/util/TypeUtils;->isPrimitiveType(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 122
    iget v2, p0, Lorg/jf/dexlib2/analysis/ArrayProto;->dimensions:I

    iget v3, v0, Lorg/jf/dexlib2/analysis/ArrayProto;->dimensions:I

    .line 136
    iget-object v4, p0, Lorg/jf/dexlib2/analysis/ArrayProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    if-ne v2, v3, :cond_0

    .line 123
    iget-object v1, p0, Lorg/jf/dexlib2/analysis/ArrayProto;->elementType:Ljava/lang/String;

    invoke-virtual {v4, v1}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object v1

    .line 124
    iget-object v2, p0, Lorg/jf/dexlib2/analysis/ArrayProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    iget-object v0, v0, Lorg/jf/dexlib2/analysis/ArrayProto;->elementType:Ljava/lang/String;

    invoke-virtual {v2, v0}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object v0

    .line 125
    invoke-interface {v1, v0}, Lorg/jf/dexlib2/analysis/TypeProto;->getCommonSuperclass(Lorg/jf/dexlib2/analysis/TypeProto;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object v2

    if-eq v1, v2, :cond_2

    if-eq v0, v2, :cond_5

    .line 132
    iget-object p1, p0, Lorg/jf/dexlib2/analysis/ArrayProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-interface {v2}, Lorg/jf/dexlib2/analysis/TypeProto;->getType()Ljava/lang/String;

    move-result-object v0

    iget p0, p0, Lorg/jf/dexlib2/analysis/ArrayProto;->dimensions:I

    invoke-static {v0, p0}, Lorg/jf/dexlib2/analysis/ArrayProto;->makeArrayType(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object p0

    return-object p0

    .line 135
    :cond_0
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 136
    invoke-static {v1, p0}, Lorg/jf/dexlib2/analysis/ArrayProto;->makeArrayType(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4, p0}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object p0

    return-object p0

    .line 115
    :cond_1
    iget v0, p0, Lorg/jf/dexlib2/analysis/ArrayProto;->dimensions:I

    check-cast p1, Lorg/jf/dexlib2/analysis/ArrayProto;

    iget v2, p1, Lorg/jf/dexlib2/analysis/ArrayProto;->dimensions:I

    if-ne v0, v2, :cond_3

    .line 116
    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ArrayProto;->getElementType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/jf/dexlib2/analysis/ArrayProto;->getElementType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    :cond_2
    return-object p0

    .line 119
    :cond_3
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ArrayProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-virtual {p0, v1}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object p0

    return-object p0

    .line 139
    :cond_4
    instance-of v0, p1, Lorg/jf/dexlib2/analysis/ClassProto;

    if-eqz v0, :cond_7

    .line 141
    :try_start_0
    invoke-interface {p1}, Lorg/jf/dexlib2/analysis/TypeProto;->isInterface()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 142
    invoke-interface {p1}, Lorg/jf/dexlib2/analysis/TypeProto;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/analysis/ArrayProto;->implementsInterface(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catch Lorg/jf/dexlib2/analysis/UnresolvedClassException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_6

    :cond_5
    return-object p1

    .line 149
    :catch_0
    :cond_6
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ArrayProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    invoke-virtual {p0, v1}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object p0

    return-object p0

    .line 153
    :cond_7
    invoke-interface {p1, p0}, Lorg/jf/dexlib2/analysis/TypeProto;->getCommonSuperclass(Lorg/jf/dexlib2/analysis/TypeProto;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object p0

    return-object p0
.end method

.method public getDimensions()I
    .locals 0

    .line 76
    iget p0, p0, Lorg/jf/dexlib2/analysis/ArrayProto;->dimensions:I

    return p0
.end method

.method public getElementType()Ljava/lang/String;
    .locals 0

    .line 84
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ArrayProto;->elementType:Ljava/lang/String;

    return-object p0
.end method

.method public getFieldByOffset(I)Lorg/jf/dexlib2/iface/reference/FieldReference;
    .locals 2

    const/16 v0, 0x8

    if-ne p1, v0, :cond_0

    .line 168
    new-instance p1, Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ArrayProto;->getType()Ljava/lang/String;

    move-result-object p0

    const-string v0, "length"

    const-string v1, "int"

    invoke-direct {p1, p0, v0, v1}, Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getImmediateElementType()Ljava/lang/String;
    .locals 2

    .line 92
    iget v0, p0, Lorg/jf/dexlib2/analysis/ArrayProto;->dimensions:I

    .line 95
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ArrayProto;->elementType:Ljava/lang/String;

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    sub-int/2addr v0, v1

    .line 93
    invoke-static {p0, v0}, Lorg/jf/dexlib2/analysis/ArrayProto;->makeArrayType(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public getMethodByVtableIndex(I)Lorg/jf/dexlib2/iface/Method;
    .locals 1

    .line 176
    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ArrayProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    const-string v0, "Ljava/lang/Object;"

    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/analysis/TypeProto;

    move-result-object p0

    invoke-interface {p0, p1}, Lorg/jf/dexlib2/analysis/TypeProto;->getMethodByVtableIndex(I)Lorg/jf/dexlib2/iface/Method;

    move-result-object p0

    return-object p0
.end method

.method public getSuperclass()Ljava/lang/String;
    .locals 0

    .line 106
    const-string p0, "Ljava/lang/Object;"

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .line 75
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/ArrayProto;->elementType:Ljava/lang/String;

    iget p0, p0, Lorg/jf/dexlib2/analysis/ArrayProto;->dimensions:I

    invoke-static {v0, p0}, Lorg/jf/dexlib2/analysis/ArrayProto;->makeArrayType(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public implementsInterface(Ljava/lang/String;)Z
    .locals 0

    .line 100
    const-string p0, "Ljava/lang/Cloneable;"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const-string p0, "Ljava/io/Serializable;"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isInterface()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 69
    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ArrayProto;->getType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
