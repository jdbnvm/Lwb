.class public Lorg/jf/dexlib2/analysis/PrimitiveProto;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/jf/dexlib2/analysis/TypeProto;


# instance fields
.field protected final classPath:Lorg/jf/dexlib2/analysis/ClassPath;

.field protected final type:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/analysis/ClassPath;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jf/dexlib2/analysis/PrimitiveProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    iput-object p2, p0, Lorg/jf/dexlib2/analysis/PrimitiveProto;->type:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public findMethodIndexInVtable(Lorg/jf/dexlib2/iface/reference/MethodReference;)I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public getClassPath()Lorg/jf/dexlib2/analysis/ClassPath;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/analysis/PrimitiveProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    return-object p0
.end method

.method public getCommonSuperclass(Lorg/jf/dexlib2/analysis/TypeProto;)Lorg/jf/dexlib2/analysis/TypeProto;
    .locals 1

    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "Cannot call getCommonSuperclass on PrimitiveProto"

    invoke-direct {p0, v0, p1}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method public getFieldByOffset(I)Lorg/jf/dexlib2/iface/reference/FieldReference;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getMethodByVtableIndex(I)Lorg/jf/dexlib2/iface/Method;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getSuperclass()Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/analysis/PrimitiveProto;->type:Ljava/lang/String;

    return-object p0
.end method

.method public implementsInterface(Ljava/lang/String;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isInterface()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/analysis/PrimitiveProto;->type:Ljava/lang/String;

    return-object p0
.end method
