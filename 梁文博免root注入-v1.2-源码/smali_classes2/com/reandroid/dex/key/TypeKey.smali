.class public Lcom/reandroid/dex/key/TypeKey;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/reandroid/dex/key/TypeDescriptorKey;
.implements Lcom/reandroid/dex/key/ProgramKey;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/key/TypeKey$PrimitiveTypeKey;
    }
.end annotation


# static fields
.field public static final CLASS:Lcom/reandroid/dex/key/TypeKey;

.field public static final DALVIK_AnnotationDefault:Lcom/reandroid/dex/key/TypeKey;

.field public static final DALVIK_EnclosingClass:Lcom/reandroid/dex/key/TypeKey;

.field public static final DALVIK_EnclosingMethod:Lcom/reandroid/dex/key/TypeKey;

.field public static final DALVIK_InnerClass:Lcom/reandroid/dex/key/TypeKey;

.field public static final DALVIK_MemberClass:Lcom/reandroid/dex/key/TypeKey;

.field public static final DALVIK_MethodParameters:Lcom/reandroid/dex/key/TypeKey;

.field public static final DALVIK_Signature:Lcom/reandroid/dex/key/TypeKey;

.field public static final DALVIK_Throws:Lcom/reandroid/dex/key/TypeKey;

.field public static final EXCEPTION:Lcom/reandroid/dex/key/TypeKey;

.field public static final OBJECT:Lcom/reandroid/dex/key/TypeKey;

.field public static final STRING:Lcom/reandroid/dex/key/TypeKey;

.field public static final TYPE_B:Lcom/reandroid/dex/key/TypeKey;

.field public static final TYPE_C:Lcom/reandroid/dex/key/TypeKey;

.field public static final TYPE_D:Lcom/reandroid/dex/key/TypeKey;

.field public static final TYPE_F:Lcom/reandroid/dex/key/TypeKey;

.field public static final TYPE_I:Lcom/reandroid/dex/key/TypeKey;

.field public static final TYPE_J:Lcom/reandroid/dex/key/TypeKey;

.field public static final TYPE_S:Lcom/reandroid/dex/key/TypeKey;

.field public static final TYPE_V:Lcom/reandroid/dex/key/TypeKey;

.field public static final TYPE_Z:Lcom/reandroid/dex/key/TypeKey;


# instance fields
.field private packageKey:Lcom/reandroid/dex/key/PackageKey;

.field private simpleName:Ljava/lang/String;

.field private final typeName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/reandroid/dex/key/TypeKey$PrimitiveTypeKey;

    const-string v1, "B"

    const-string v2, "byte"

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/key/TypeKey$PrimitiveTypeKey;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_B:Lcom/reandroid/dex/key/TypeKey;

    new-instance v0, Lcom/reandroid/dex/key/TypeKey$PrimitiveTypeKey;

    const-string v1, "C"

    const-string v2, "char"

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/key/TypeKey$PrimitiveTypeKey;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_C:Lcom/reandroid/dex/key/TypeKey;

    new-instance v0, Lcom/reandroid/dex/key/TypeKey$2;

    const-string v1, "D"

    const-string v2, "double"

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/key/TypeKey$2;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_D:Lcom/reandroid/dex/key/TypeKey;

    new-instance v0, Lcom/reandroid/dex/key/TypeKey$PrimitiveTypeKey;

    const-string v1, "F"

    const-string v2, "float"

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/key/TypeKey$PrimitiveTypeKey;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_F:Lcom/reandroid/dex/key/TypeKey;

    new-instance v0, Lcom/reandroid/dex/key/TypeKey$PrimitiveTypeKey;

    const-string v1, "I"

    const-string v2, "int"

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/key/TypeKey$PrimitiveTypeKey;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_I:Lcom/reandroid/dex/key/TypeKey;

    new-instance v0, Lcom/reandroid/dex/key/TypeKey$3;

    const-string v1, "J"

    const-string v2, "long"

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/key/TypeKey$3;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_J:Lcom/reandroid/dex/key/TypeKey;

    new-instance v0, Lcom/reandroid/dex/key/TypeKey$PrimitiveTypeKey;

    const-string v1, "S"

    const-string v2, "short"

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/key/TypeKey$PrimitiveTypeKey;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_S:Lcom/reandroid/dex/key/TypeKey;

    new-instance v0, Lcom/reandroid/dex/key/TypeKey$PrimitiveTypeKey;

    const-string v1, "V"

    const-string v2, "void"

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/key/TypeKey$PrimitiveTypeKey;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_V:Lcom/reandroid/dex/key/TypeKey;

    new-instance v0, Lcom/reandroid/dex/key/TypeKey$PrimitiveTypeKey;

    const-string v1, "Z"

    const-string v2, "boolean"

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/key/TypeKey$PrimitiveTypeKey;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_Z:Lcom/reandroid/dex/key/TypeKey;

    new-instance v0, Lcom/reandroid/dex/key/TypeKey;

    const-string v1, "Ljava/lang/Class;"

    invoke-direct {v0, v1}, Lcom/reandroid/dex/key/TypeKey;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/key/TypeKey;->CLASS:Lcom/reandroid/dex/key/TypeKey;

    new-instance v0, Lcom/reandroid/dex/key/TypeKey;

    const-string v1, "Ljava/lang/Object;"

    invoke-direct {v0, v1}, Lcom/reandroid/dex/key/TypeKey;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/key/TypeKey;->OBJECT:Lcom/reandroid/dex/key/TypeKey;

    new-instance v0, Lcom/reandroid/dex/key/TypeKey;

    const-string v1, "Ljava/lang/String;"

    invoke-direct {v0, v1}, Lcom/reandroid/dex/key/TypeKey;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/key/TypeKey;->STRING:Lcom/reandroid/dex/key/TypeKey;

    new-instance v0, Lcom/reandroid/dex/key/TypeKey;

    const-string v1, "Ljava/lang/Exception;"

    invoke-direct {v0, v1}, Lcom/reandroid/dex/key/TypeKey;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/key/TypeKey;->EXCEPTION:Lcom/reandroid/dex/key/TypeKey;

    new-instance v0, Lcom/reandroid/dex/key/TypeKey;

    const-string v1, "Ldalvik/annotation/AnnotationDefault;"

    invoke-direct {v0, v1}, Lcom/reandroid/dex/key/TypeKey;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_AnnotationDefault:Lcom/reandroid/dex/key/TypeKey;

    new-instance v0, Lcom/reandroid/dex/key/TypeKey;

    const-string v1, "Ldalvik/annotation/EnclosingClass;"

    invoke-direct {v0, v1}, Lcom/reandroid/dex/key/TypeKey;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_EnclosingClass:Lcom/reandroid/dex/key/TypeKey;

    new-instance v0, Lcom/reandroid/dex/key/TypeKey;

    const-string v1, "Ldalvik/annotation/EnclosingMethod;"

    invoke-direct {v0, v1}, Lcom/reandroid/dex/key/TypeKey;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_EnclosingMethod:Lcom/reandroid/dex/key/TypeKey;

    new-instance v0, Lcom/reandroid/dex/key/TypeKey;

    const-string v1, "Ldalvik/annotation/InnerClass;"

    invoke-direct {v0, v1}, Lcom/reandroid/dex/key/TypeKey;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_InnerClass:Lcom/reandroid/dex/key/TypeKey;

    new-instance v0, Lcom/reandroid/dex/key/TypeKey;

    const-string v1, "Ldalvik/annotation/MemberClasses;"

    invoke-direct {v0, v1}, Lcom/reandroid/dex/key/TypeKey;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_MemberClass:Lcom/reandroid/dex/key/TypeKey;

    new-instance v0, Lcom/reandroid/dex/key/TypeKey;

    const-string v1, "Ldalvik/annotation/MethodParameters;"

    invoke-direct {v0, v1}, Lcom/reandroid/dex/key/TypeKey;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_MethodParameters:Lcom/reandroid/dex/key/TypeKey;

    new-instance v0, Lcom/reandroid/dex/key/TypeKey;

    const-string v1, "Ldalvik/annotation/Signature;"

    invoke-direct {v0, v1}, Lcom/reandroid/dex/key/TypeKey;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_Signature:Lcom/reandroid/dex/key/TypeKey;

    new-instance v0, Lcom/reandroid/dex/key/TypeKey;

    const-string v1, "Ldalvik/annotation/Throws;"

    invoke-direct {v0, v1}, Lcom/reandroid/dex/key/TypeKey;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_Throws:Lcom/reandroid/dex/key/TypeKey;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/key/TypeKey;->typeName:Ljava/lang/String;

    return-void
.end method

.method public static convert(Ljava/lang/Class;)Lcom/reandroid/dex/key/TypeKey;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Lcom/reandroid/dex/key/TypeKey;"
        }
    .end annotation

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Class;->isArray()Z

    move-result v1

    const/16 v2, 0x2f

    const/16 v3, 0x2e

    if-eqz v1, :cond_0

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Class;->isPrimitive()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {v0}, Lcom/reandroid/dex/key/TypeKey;->primitiveSourceType(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "L"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0x3b

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public static convert(Ljava/lang/reflect/Type;)Lcom/reandroid/dex/key/TypeKey;
    .locals 5

    instance-of v0, p0, Ljava/lang/Class;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/Class;

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->convert(Ljava/lang/Class;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-interface {p0}, Ljava/lang/reflect/Type;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->dropSourceSignatures(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2f

    const/16 v3, 0x2e

    const/16 v4, 0x5b

    if-ne v1, v4, :cond_1

    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-virtual {p0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-lez v1, :cond_2

    invoke-static {p0, v4}, Lcom/reandroid/utils/StringsUtil;->countChar(Ljava/lang/String;C)I

    move-result v4

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    move v0, v4

    :cond_2
    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->primitiveSourceType(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    if-nez v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "L"

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v1, 0x3b

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    :cond_3
    if-eqz v0, :cond_4

    if-eqz v1, :cond_4

    invoke-virtual {v1, v0}, Lcom/reandroid/dex/key/TypeKey;->setArrayDimension(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_4
    return-object v1
.end method

.method public static create(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    return-object v0

    :cond_1
    const/4 v0, 0x1

    if-eq v1, v0, :cond_2

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_2
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->primitiveType(C)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method private static dropSourceSignatures(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    const/16 v0, 0x3c

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v3, v1, :cond_4

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-ne v5, v0, :cond_1

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    const/16 v6, 0x3e

    if-ne v5, v6, :cond_2

    add-int/lit8 v4, v4, -0x1

    goto :goto_1

    :cond_2
    if-nez v4, :cond_3

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static fromClassPath(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const-string v2, ".class"

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-le v1, v3, :cond_0

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v4, 0x5b

    if-eq v2, v4, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "L"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x1

    sub-int/2addr v1, v3

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0x3b

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method private static getOrCreate(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;
    .locals 3

    const-string v0, "Ljava/lang/Object;"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xc

    if-le v1, v2, :cond_2

    const/16 v2, 0x16

    if-ge v1, v2, :cond_2

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x6a

    if-ne v1, v2, :cond_2

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->OBJECT:Lcom/reandroid/dex/key/TypeKey;

    return-object p0

    :cond_0
    const-string v0, "Ljava/lang/String;"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->STRING:Lcom/reandroid/dex/key/TypeKey;

    return-object p0

    :cond_1
    const-string v0, "Ljava/lang/Exception;"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->EXCEPTION:Lcom/reandroid/dex/key/TypeKey;

    return-object p0

    :cond_2
    new-instance v0, Lcom/reandroid/dex/key/TypeKey;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/TypeKey;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static isPrimitive(C)Z
    .locals 0

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->primitiveType(C)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static of(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    return-object v0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x5b

    if-ne v3, v4, :cond_2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    if-ne v2, v1, :cond_3

    return-object v0

    :cond_3
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/4 v4, 0x1

    add-int/2addr v2, v4

    const/16 v5, 0x4c

    if-eq v3, v5, :cond_6

    if-eq v2, v1, :cond_4

    return-object v0

    :cond_4
    invoke-static {v3}, Lcom/reandroid/dex/key/TypeKey;->primitiveType(C)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    if-eq v2, v4, :cond_5

    if-eqz v0, :cond_5

    new-instance v0, Lcom/reandroid/dex/key/TypeKey;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/TypeKey;-><init>(Ljava/lang/String;)V

    :cond_5
    return-object v0

    :cond_6
    sub-int/2addr v1, v4

    if-ge v2, v1, :cond_7

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x3b

    if-ne v1, v2, :cond_7

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_7
    return-object v0
.end method

.method public static parse(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x3e

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gtz v1, :cond_1

    const/16 v1, 0x28

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gtz v1, :cond_1

    const/16 v1, 0x40

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gtz v1, :cond_1

    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gtz v1, :cond_0

    const/16 v1, 0x3b

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gtz v1, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x5b

    if-eq v1, v2, :cond_0

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->parseSourceName(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/16 v1, 0x2e

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method static parseBinaryType(Ljava/lang/String;II)Lcom/reandroid/dex/key/TypeKey;
    .locals 7

    const/4 v0, 0x0

    move v2, p1

    move v1, v0

    :goto_0
    const/4 v3, 0x0

    if-ge v2, p2, :cond_7

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x5b

    if-ne v4, v5, :cond_1

    if-eqz v0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    const/16 v5, 0x3b

    const/4 v6, 0x1

    if-ne v4, v5, :cond_3

    if-eqz v0, :cond_2

    add-int/2addr v2, v6

    invoke-virtual {p0, p1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v3

    :cond_3
    if-nez v0, :cond_6

    const/16 v0, 0x4c

    if-eq v4, v0, :cond_5

    invoke-static {v4}, Lcom/reandroid/dex/key/TypeKey;->primitiveType(C)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/key/TypeKey;->setArrayDimension(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    :cond_4
    return-object p0

    :cond_5
    move v0, v6

    :cond_6
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_7
    return-object v3
.end method

.method private static parseSourceName(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;
    .locals 8

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x5b

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/4 v5, 0x0

    if-lez v2, :cond_1

    if-ge v2, v0, :cond_1

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ne v6, v1, :cond_1

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v6, v2, 0x1

    if-eq v6, v0, :cond_0

    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x5d

    if-ne v6, v7, :cond_0

    add-int/lit8 v2, v2, 0x2

    goto :goto_0

    :cond_0
    return-object v5

    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    shl-int/lit8 v1, v4, 0x1

    sub-int/2addr v0, v1

    if-nez v0, :cond_2

    return-object v5

    :cond_2
    if-eqz v4, :cond_3

    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_3
    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->primitiveSourceType(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    if-nez v0, :cond_4

    const/16 v0, 0x2e

    const/16 v1, 0x2f

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "L"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0x3b

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    :cond_4
    invoke-virtual {v0, v4}, Lcom/reandroid/dex/key/TypeKey;->setArrayDimension(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method private static primitiveSourceType(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;
    .locals 3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-lt v0, v1, :cond_7

    const/4 v1, 0x7

    if-gt v0, v1, :cond_7

    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_B:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getSourceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_D:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getSourceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    :cond_1
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_F:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getSourceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    return-object v0

    :cond_2
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_I:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getSourceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    return-object v0

    :cond_3
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_J:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getSourceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    return-object v0

    :cond_4
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_S:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getSourceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    return-object v0

    :cond_5
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_V:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getSourceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    return-object v0

    :cond_6
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_Z:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getSourceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    return-object v0

    :cond_7
    return-object v2
.end method

.method public static primitiveType(C)Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    const/16 v0, 0x46

    if-eq p0, v0, :cond_5

    const/16 v0, 0x53

    if-eq p0, v0, :cond_4

    const/16 v0, 0x56

    if-eq p0, v0, :cond_3

    const/16 v0, 0x5a

    if-eq p0, v0, :cond_2

    const/16 v0, 0x49

    if-eq p0, v0, :cond_1

    const/16 v0, 0x4a

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    return-object p0

    :pswitch_0
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_D:Lcom/reandroid/dex/key/TypeKey;

    return-object p0

    :pswitch_1
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_C:Lcom/reandroid/dex/key/TypeKey;

    return-object p0

    :pswitch_2
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_B:Lcom/reandroid/dex/key/TypeKey;

    return-object p0

    :cond_0
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_J:Lcom/reandroid/dex/key/TypeKey;

    return-object p0

    :cond_1
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_I:Lcom/reandroid/dex/key/TypeKey;

    return-object p0

    :cond_2
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_Z:Lcom/reandroid/dex/key/TypeKey;

    return-object p0

    :cond_3
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_V:Lcom/reandroid/dex/key/TypeKey;

    return-object p0

    :cond_4
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_S:Lcom/reandroid/dex/key/TypeKey;

    return-object p0

    :cond_5
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_F:Lcom/reandroid/dex/key/TypeKey;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x42
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/TypeKey;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v1

    const/16 v2, 0x5b

    const/16 v3, 0x4c

    if-eq v1, v3, :cond_1

    if-eq v1, v2, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->readASCII()C

    move-result v1

    invoke-static {v1}, Lcom/reandroid/dex/key/TypeKey;->primitiveType(C)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v1, "Invalid type"

    invoke-direct {v0, v1, p0}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result v4

    if-ne v4, v2, :cond_2

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->get(I)B

    move-result v0

    if-eq v0, v3, :cond_5

    int-to-char v0, v0

    invoke-static {v0}, Lcom/reandroid/dex/key/TypeKey;->primitiveType(C)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    if-eqz v0, :cond_4

    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    if-eqz v1, :cond_3

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/key/TypeKey;->setArrayDimension(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_3
    return-object v0

    :cond_4
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v1, "Invalid type name"

    invoke-direct {v0, v1, p0}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0

    :cond_5
    const/16 v0, 0x3b

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->indexOfBeforeLineEnd(C)I

    move-result v0

    if-ltz v0, :cond_7

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v2

    sub-int/2addr v0, v2

    add-int/lit8 v0, v0, 0x1

    sub-int v1, v0, v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_6

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->readString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_6
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v1, "Invalid type nameXX"

    invoke-direct {v0, v1, p0}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0

    :cond_7
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v1, "Invalid type name, missing \';\'"

    invoke-direct {v0, v1, p0}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0
.end method

.method private setPackage(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-object p0

    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-lez v0, :cond_1

    invoke-virtual {p2, v0}, Ljava/lang/String;->charAt(I)C

    move-result p2

    const/16 v0, 0x2f

    if-eq p2, v0, :cond_1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p2, v0}, Ljava/lang/String;->charAt(I)C

    move-result p2

    const/16 v0, 0x3b

    if-eq p2, v0, :cond_2

    const/16 v0, 0x3c

    if-ne p2, v0, :cond_3

    :cond_2
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/dex/key/TypeKey;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getArrayDimension()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/key/TypeKey;->setArrayDimension(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public appendDetailedShorty(Ljava/lang/StringBuilder;Ljava/util/function/Predicate;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/StringBuilder;",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_6

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void

    :cond_0
    :goto_0
    if-ge v2, v1, :cond_1

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x5b

    if-ne v4, v5, :cond_1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x4c

    if-eq v4, v5, :cond_2

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void

    :cond_2
    if-eqz p2, :cond_4

    if-eqz v2, :cond_3

    new-instance p0, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/reandroid/dex/key/TypeKey;-><init>(Ljava/lang/String;)V

    :cond_3
    invoke-interface {p2, p0}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    :cond_4
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 p0, 0x2f

    invoke-virtual {v0, p0, v2}, Ljava/lang/String;->lastIndexOf(II)I

    move-result p0

    if-le p0, v2, :cond_5

    move v2, p0

    :cond_5
    add-int/2addr v2, v3

    const/16 p0, 0x24

    invoke-virtual {v0, p0, v2}, Ljava/lang/String;->indexOf(II)I

    move-result p2

    if-le p2, v2, :cond_6

    add-int/lit8 p2, p2, 0x2

    if-le v1, p2, :cond_6

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_6
    return-void
.end method

.method public changeTypeName(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getArrayDimension()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/key/TypeKey;->setArrayDimension(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public changeTypeName(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    invoke-static {p1}, Lcom/reandroid/dex/key/TypeKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->changeTypeName(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public compareTo(Ljava/lang/Object;)I
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/TypeKey;

    if-nez v0, :cond_1

    invoke-static {p0, p1}, Lcom/reandroid/utils/StringsUtil;->compareToString(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0

    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0
.end method

.method public contents()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/Key;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->types()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getPackage()Lcom/reandroid/dex/key/PackageKey;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public createInnerClass(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/reandroid/dex/common/DexUtils;->createChildClass(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    new-instance p0, Lcom/reandroid/dex/key/TypeKey;

    invoke-direct {p0, p1}, Lcom/reandroid/dex/key/TypeKey;-><init>(Ljava/lang/String;)V

    return-object p0
.end method

.method public detailedShorty()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/TypeKey;->detailedShorty(Ljava/util/function/Predicate;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public detailedShorty(Ljava/util/function/Predicate;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/key/TypeKey;->appendDetailedShorty(Ljava/lang/StringBuilder;Ljava/util/function/Predicate;)V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/TypeKey;

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public equalsName(Ljava/lang/String;)Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public equalsPackage(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    const/16 v2, 0x5b

    invoke-static {p0, v2}, Lcom/reandroid/utils/StringsUtil;->trimStart(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v2}, Lcom/reandroid/utils/StringsUtil;->trimStart(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x4c

    if-ne v2, v3, :cond_4

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, v3, :cond_4

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    return v0

    :cond_2
    invoke-static {p0, p1}, Lcom/reandroid/utils/StringsUtil;->diffStart(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_3

    return v1

    :cond_3
    const/16 v3, 0x2f

    invoke-static {p0, v2, v3}, Lcom/reandroid/utils/StringsUtil;->indexOfFrom(Ljava/lang/String;IC)I

    move-result p0

    if-gez p0, :cond_4

    invoke-static {p1, v2, v3}, Lcom/reandroid/utils/StringsUtil;->indexOfFrom(Ljava/lang/String;IC)I

    move-result p0

    if-gez p0, :cond_4

    return v0

    :cond_4
    return v1
.end method

.method public getArrayDimension()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/common/DexUtils;->countArrayPrefix(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public getArrayType(I)Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/dex/common/DexUtils;->makeArrayType(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getBinaryName()Ljava/lang/String;
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, 0x2

    if-lt v0, v2, :cond_0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x3b

    if-ne v2, v3, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x4c

    if-ne v2, v3, :cond_0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public getDeclaring()Lcom/reandroid/dex/key/TypeKey;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getDeclaringName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object p0

    :cond_0
    invoke-static {v0}, Lcom/reandroid/dex/key/TypeKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getDeclaringName()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/common/DexUtils;->toDeclaringType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getElementType()Ljava/lang/annotation/ElementType;
    .locals 0

    sget-object p0, Ljava/lang/annotation/ElementType;->TYPE:Ljava/lang/annotation/ElementType;

    return-object p0
.end method

.method public getEnclosingClass()Lcom/reandroid/dex/key/TypeKey;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/dex/common/DexUtils;->getParentClassName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    invoke-static {v1}, Lcom/reandroid/dex/key/TypeKey;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getInnerDepth()I
    .locals 2

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getEnclosingClass()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    move-object p0, v1

    goto :goto_0
.end method

.method public getJarClassPath()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->isTypeArray()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getJarClassPath()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getBinaryName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ".class"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getPackage()Lcom/reandroid/dex/key/PackageKey;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/key/TypeKey;->packageKey:Lcom/reandroid/dex/key/PackageKey;

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/reandroid/dex/key/PackageKey;->of(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/PackageKey;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/dex/key/TypeKey;->packageKey:Lcom/reandroid/dex/key/PackageKey;

    :cond_0
    return-object v0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/common/DexUtils;->getPackageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getPackageSourceName()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    if-ge v0, v1, :cond_0

    sget-object p0, Lcom/reandroid/utils/StringsUtil;->EMPTY:Ljava/lang/String;

    return-object p0

    :cond_0
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2f

    const/16 v1, 0x2e

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSignatureTypeName()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/common/DexUtils;->toSignatureType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSimpleInnerName()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x24

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSimpleName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/key/TypeKey;->simpleName:Ljava/lang/String;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/dex/common/DexUtils;->getSimpleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/dex/key/TypeKey;->simpleName:Ljava/lang/String;

    :cond_0
    return-object v0
.end method

.method public getSourceName()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->isTypeArray()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lcom/reandroid/dex/key/TypeKey$PrimitiveTypeKey;->primitiveType(C)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getSourceName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {p0}, Lcom/reandroid/dex/common/DexUtils;->toSourceName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2f

    const/16 v1, 0x2e

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTopEnclosing()Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getEnclosingClass()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    if-ne v0, p0, :cond_0

    return-object p0

    :cond_0
    move-object p0, v0

    goto :goto_0
.end method

.method public getTypeName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/key/TypeKey;->typeName:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    return p0
.end method

.method public isClassDefinition()Z
    .locals 5

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-lt v0, v2, :cond_0

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v4, 0x4c

    if-ne v2, v4, :cond_0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v0, 0x3b

    if-ne p0, v0, :cond_0

    return v1

    :cond_0
    return v3
.end method

.method public isInnerName()Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getSimpleInnerName()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isOuterOf(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/key/TypeKey;->isOuterOf(Lcom/reandroid/dex/key/TypeKey;Z)Z

    move-result p0

    return p0
.end method

.method public isOuterOf(Lcom/reandroid/dex/key/TypeKey;Z)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v1, v2, :cond_1

    return v0

    :cond_1
    invoke-static {p0, p1}, Lcom/reandroid/utils/StringsUtil;->diffStart(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_5

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x3b

    if-ne v2, v3, :cond_5

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x24

    if-ne v2, v3, :cond_5

    const/4 v2, 0x1

    add-int/2addr v1, v2

    const/16 v4, 0x2f

    invoke-virtual {p0, v4, v1}, Ljava/lang/String;->indexOf(II)I

    move-result p0

    if-gtz p0, :cond_5

    invoke-virtual {p1, v4, v1}, Ljava/lang/String;->indexOf(II)I

    move-result p0

    if-gtz p0, :cond_5

    if-eqz p2, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    :goto_0
    if-ge v1, p0, :cond_2

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result p2

    if-ne p2, v3, :cond_2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    if-eq v1, p0, :cond_3

    invoke-virtual {p1, v3, v1}, Ljava/lang/String;->indexOf(II)I

    move-result p0

    if-gez p0, :cond_3

    return v2

    :cond_3
    return v0

    :cond_4
    return v2

    :cond_5
    return v0
.end method

.method public isPackage(Lcom/reandroid/dex/key/PackageKey;Z)Z
    .locals 1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getPackage()Lcom/reandroid/dex/key/PackageKey;

    move-result-object p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    if-eqz p2, :cond_2

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/PackageKey;->contains(Lcom/reandroid/dex/key/PackageKey;)Z

    move-result p0

    return p0

    :cond_2
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/PackageKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public isPackage(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "L"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/key/TypeKey;->isPackage(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public isPackage(Ljava/lang/String;Z)Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->isPrimitive()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getPackageName()Ljava/lang/String;

    move-result-object p0

    if-eqz p2, :cond_1

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_1
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public isPrimitive()Z
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    :cond_0
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->isPrimitive(C)Z

    move-result p0

    return p0
.end method

.method public isPrimitiveArray()Z
    .locals 6

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-lt v0, v1, :cond_1

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x5b

    if-ne v1, v3, :cond_1

    const/4 v1, 0x1

    move v4, v1

    :goto_0
    if-ge v4, v0, :cond_1

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-ne v5, v3, :cond_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    add-int/2addr v4, v1

    if-ne v4, v0, :cond_1

    invoke-static {v5}, Lcom/reandroid/dex/key/TypeKey;->isPrimitive(C)Z

    move-result p0

    if-eqz p0, :cond_1

    return v1

    :cond_1
    return v2
.end method

.method public isPrimitiveComponent()Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->isPrimitive()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->isPrimitiveArray()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public isTypeArray()Z
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-le v0, v2, :cond_0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v0, 0x5b

    if-ne p0, v0, :cond_0

    return v2

    :cond_0
    return v1
.end method

.method public isTypeObject()Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/common/DexUtils;->isTypeObject(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isWide()Z
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_0

    return v1

    :cond_0
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_D:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_J:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    return v1

    :cond_1
    return v2
.end method

.method public iteratePackageNames()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_0

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getPackageName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/reandroid/dex/key/TypeKey$1;

    invoke-direct {v1, p0, v0}, Lcom/reandroid/dex/key/TypeKey$1;-><init>(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)V

    return-object v1
.end method

.method public renamePackage(Lcom/reandroid/dex/key/PackageKey;Lcom/reandroid/dex/key/PackageKey;)Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getPackage()Lcom/reandroid/dex/key/PackageKey;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/key/PackageKey;->replace(Lcom/reandroid/dex/key/PackageKey;Lcom/reandroid/dex/key/PackageKey;)Lcom/reandroid/dex/key/PackageKey;

    move-result-object p1

    if-ne v0, p1, :cond_0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/key/PackageKey;->type(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getArrayDimension()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/key/TypeKey;->setArrayDimension(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public renamePackage(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-direct {p0, v0, p2}, Lcom/reandroid/dex/key/TypeKey;->setPackage(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v2, v1, :cond_1

    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0, p1, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/key/TypeKey;->setPackage(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/TypeKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeKey;
    .locals 3

    instance-of v0, p1, Lcom/reandroid/dex/key/TypeKey;

    if-eqz v0, :cond_1

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    check-cast p2, Lcom/reandroid/dex/key/TypeKey;

    return-object p2

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getArrayDimension()I

    move-result v0

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/key/TypeKey;->setArrayDimension(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/key/TypeKey;->isPrimitive()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v1, p1, p2}, Lcom/reandroid/dex/key/TypeKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    if-eq v1, p1, :cond_2

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/key/TypeKey;->setArrayDimension(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_1
    instance-of v0, p1, Lcom/reandroid/dex/key/PackageKey;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getPackage()Lcom/reandroid/dex/key/PackageKey;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/key/PackageKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/PackageKey;

    move-result-object p1

    if-eq v0, p1, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/key/PackageKey;->type(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getArrayDimension()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/key/TypeKey;->setArrayDimension(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    :cond_2
    return-object p0
.end method

.method public setArrayDimension(I)Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getArrayDimension()I

    move-result v0

    if-ne p1, v0, :cond_0

    return-object p0

    :cond_0
    new-instance v0, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->getArrayType(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/TypeKey;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public setPackage(Lcom/reandroid/dex/key/PackageKey;)Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getPackage()Lcom/reandroid/dex/key/PackageKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/key/PackageKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/key/PackageKey;->type(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getArrayDimension()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/key/TypeKey;->setArrayDimension(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public setPackage(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/key/TypeKey;->setPackage(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public shorty()C
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    return p0

    :cond_0
    const/16 p0, 0x4c

    return p0
.end method

.method public startsWith(Ljava/lang/String;)Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public types()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation

    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->isTypeArray()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/CombiningIterator;->singleOne(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method
