.class public Lcom/reandroid/dex/key/MethodKey;
.super Lcom/reandroid/dex/key/NamedTypeKey;
.source "MethodKey.java"

# interfaces
.implements Lcom/reandroid/dex/key/MemberKey;


# static fields
.field public static final CLONE:Lcom/reandroid/dex/key/MethodKey;

.field public static final CONSTRUCTOR:Lcom/reandroid/dex/key/MethodKey;

.field public static final CONSTRUCTOR_STATIC:Lcom/reandroid/dex/key/MethodKey;

.field public static final EQUALS:Lcom/reandroid/dex/key/MethodKey;

.field public static final FINALIZE:Lcom/reandroid/dex/key/MethodKey;

.field public static final GET_CLASS:Lcom/reandroid/dex/key/MethodKey;

.field public static final HASHCODE:Lcom/reandroid/dex/key/MethodKey;

.field public static final NOTIFY:Lcom/reandroid/dex/key/MethodKey;

.field public static final NOTIFY_ALL:Lcom/reandroid/dex/key/MethodKey;

.field public static final TO_STRING:Lcom/reandroid/dex/key/MethodKey;

.field public static final WAIT:Lcom/reandroid/dex/key/MethodKey;

.field public static final WAIT_J:Lcom/reandroid/dex/key/MethodKey;

.field public static final WAIT_J_I:Lcom/reandroid/dex/key/MethodKey;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 448
    new-instance v0, Lcom/reandroid/dex/key/MethodKey;

    sget-object v1, Lcom/reandroid/dex/key/TypeKey;->OBJECT:Lcom/reandroid/dex/key/TypeKey;

    sget-object v2, Lcom/reandroid/dex/key/TypeKey;->OBJECT:Lcom/reandroid/dex/key/TypeKey;

    .line 450
    invoke-static {v2}, Lcom/reandroid/dex/key/ProtoKey;->emptyParameters(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v2

    const-string v3, "clone"

    invoke-direct {v0, v1, v3, v2}, Lcom/reandroid/dex/key/MethodKey;-><init>(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/ProtoKey;)V

    sput-object v0, Lcom/reandroid/dex/key/MethodKey;->CLONE:Lcom/reandroid/dex/key/MethodKey;

    .line 452
    new-instance v0, Lcom/reandroid/dex/key/MethodKey;

    sget-object v1, Lcom/reandroid/dex/key/TypeKey;->OBJECT:Lcom/reandroid/dex/key/TypeKey;

    sget-object v2, Lcom/reandroid/dex/key/TypeKey;->TYPE_V:Lcom/reandroid/dex/key/TypeKey;

    .line 454
    invoke-static {v2}, Lcom/reandroid/dex/key/ProtoKey;->emptyParameters(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v2

    const-string v3, "<init>"

    invoke-direct {v0, v1, v3, v2}, Lcom/reandroid/dex/key/MethodKey;-><init>(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/ProtoKey;)V

    sput-object v0, Lcom/reandroid/dex/key/MethodKey;->CONSTRUCTOR:Lcom/reandroid/dex/key/MethodKey;

    .line 456
    new-instance v0, Lcom/reandroid/dex/key/MethodKey;

    sget-object v1, Lcom/reandroid/dex/key/TypeKey;->OBJECT:Lcom/reandroid/dex/key/TypeKey;

    sget-object v2, Lcom/reandroid/dex/key/TypeKey;->TYPE_V:Lcom/reandroid/dex/key/TypeKey;

    .line 458
    invoke-static {v2}, Lcom/reandroid/dex/key/ProtoKey;->emptyParameters(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v2

    const-string v3, "<clinit>"

    invoke-direct {v0, v1, v3, v2}, Lcom/reandroid/dex/key/MethodKey;-><init>(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/ProtoKey;)V

    sput-object v0, Lcom/reandroid/dex/key/MethodKey;->CONSTRUCTOR_STATIC:Lcom/reandroid/dex/key/MethodKey;

    .line 460
    new-instance v0, Lcom/reandroid/dex/key/MethodKey;

    sget-object v1, Lcom/reandroid/dex/key/TypeKey;->OBJECT:Lcom/reandroid/dex/key/TypeKey;

    sget-object v2, Lcom/reandroid/dex/key/TypeKey;->TYPE_Z:Lcom/reandroid/dex/key/TypeKey;

    const/4 v3, 0x1

    new-array v4, v3, [Lcom/reandroid/dex/key/TypeKey;

    sget-object v5, Lcom/reandroid/dex/key/TypeKey;->OBJECT:Lcom/reandroid/dex/key/TypeKey;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    .line 462
    invoke-static {v2, v4}, Lcom/reandroid/dex/key/ProtoKey;->create(Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v2

    const-string v4, "equals"

    invoke-direct {v0, v1, v4, v2}, Lcom/reandroid/dex/key/MethodKey;-><init>(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/ProtoKey;)V

    sput-object v0, Lcom/reandroid/dex/key/MethodKey;->EQUALS:Lcom/reandroid/dex/key/MethodKey;

    .line 464
    new-instance v0, Lcom/reandroid/dex/key/MethodKey;

    sget-object v1, Lcom/reandroid/dex/key/TypeKey;->OBJECT:Lcom/reandroid/dex/key/TypeKey;

    sget-object v2, Lcom/reandroid/dex/key/TypeKey;->TYPE_V:Lcom/reandroid/dex/key/TypeKey;

    .line 466
    invoke-static {v2}, Lcom/reandroid/dex/key/ProtoKey;->emptyParameters(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v2

    const-string v4, "finalize"

    invoke-direct {v0, v1, v4, v2}, Lcom/reandroid/dex/key/MethodKey;-><init>(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/ProtoKey;)V

    sput-object v0, Lcom/reandroid/dex/key/MethodKey;->FINALIZE:Lcom/reandroid/dex/key/MethodKey;

    .line 468
    new-instance v0, Lcom/reandroid/dex/key/MethodKey;

    sget-object v1, Lcom/reandroid/dex/key/TypeKey;->OBJECT:Lcom/reandroid/dex/key/TypeKey;

    sget-object v2, Lcom/reandroid/dex/key/TypeKey;->CLASS:Lcom/reandroid/dex/key/TypeKey;

    .line 470
    invoke-static {v2}, Lcom/reandroid/dex/key/ProtoKey;->emptyParameters(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v2

    const-string v4, "getClass"

    invoke-direct {v0, v1, v4, v2}, Lcom/reandroid/dex/key/MethodKey;-><init>(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/ProtoKey;)V

    sput-object v0, Lcom/reandroid/dex/key/MethodKey;->GET_CLASS:Lcom/reandroid/dex/key/MethodKey;

    .line 472
    new-instance v0, Lcom/reandroid/dex/key/MethodKey;

    sget-object v1, Lcom/reandroid/dex/key/TypeKey;->OBJECT:Lcom/reandroid/dex/key/TypeKey;

    sget-object v2, Lcom/reandroid/dex/key/TypeKey;->TYPE_I:Lcom/reandroid/dex/key/TypeKey;

    .line 474
    invoke-static {v2}, Lcom/reandroid/dex/key/ProtoKey;->emptyParameters(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v2

    const-string v4, "hashCode"

    invoke-direct {v0, v1, v4, v2}, Lcom/reandroid/dex/key/MethodKey;-><init>(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/ProtoKey;)V

    sput-object v0, Lcom/reandroid/dex/key/MethodKey;->HASHCODE:Lcom/reandroid/dex/key/MethodKey;

    .line 476
    new-instance v0, Lcom/reandroid/dex/key/MethodKey;

    sget-object v1, Lcom/reandroid/dex/key/TypeKey;->OBJECT:Lcom/reandroid/dex/key/TypeKey;

    sget-object v2, Lcom/reandroid/dex/key/TypeKey;->TYPE_V:Lcom/reandroid/dex/key/TypeKey;

    .line 478
    invoke-static {v2}, Lcom/reandroid/dex/key/ProtoKey;->emptyParameters(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v2

    const-string v4, "notify"

    invoke-direct {v0, v1, v4, v2}, Lcom/reandroid/dex/key/MethodKey;-><init>(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/ProtoKey;)V

    sput-object v0, Lcom/reandroid/dex/key/MethodKey;->NOTIFY:Lcom/reandroid/dex/key/MethodKey;

    .line 480
    new-instance v0, Lcom/reandroid/dex/key/MethodKey;

    sget-object v1, Lcom/reandroid/dex/key/TypeKey;->OBJECT:Lcom/reandroid/dex/key/TypeKey;

    sget-object v2, Lcom/reandroid/dex/key/TypeKey;->TYPE_V:Lcom/reandroid/dex/key/TypeKey;

    .line 482
    invoke-static {v2}, Lcom/reandroid/dex/key/ProtoKey;->emptyParameters(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v2

    const-string v4, "notifyAll"

    invoke-direct {v0, v1, v4, v2}, Lcom/reandroid/dex/key/MethodKey;-><init>(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/ProtoKey;)V

    sput-object v0, Lcom/reandroid/dex/key/MethodKey;->NOTIFY_ALL:Lcom/reandroid/dex/key/MethodKey;

    .line 484
    new-instance v0, Lcom/reandroid/dex/key/MethodKey;

    sget-object v1, Lcom/reandroid/dex/key/TypeKey;->OBJECT:Lcom/reandroid/dex/key/TypeKey;

    sget-object v2, Lcom/reandroid/dex/key/TypeKey;->STRING:Lcom/reandroid/dex/key/TypeKey;

    .line 486
    invoke-static {v2}, Lcom/reandroid/dex/key/ProtoKey;->emptyParameters(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v2

    const-string v4, "toString"

    invoke-direct {v0, v1, v4, v2}, Lcom/reandroid/dex/key/MethodKey;-><init>(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/ProtoKey;)V

    sput-object v0, Lcom/reandroid/dex/key/MethodKey;->TO_STRING:Lcom/reandroid/dex/key/MethodKey;

    .line 488
    new-instance v0, Lcom/reandroid/dex/key/MethodKey;

    sget-object v1, Lcom/reandroid/dex/key/TypeKey;->OBJECT:Lcom/reandroid/dex/key/TypeKey;

    sget-object v2, Lcom/reandroid/dex/key/TypeKey;->TYPE_V:Lcom/reandroid/dex/key/TypeKey;

    .line 490
    invoke-static {v2}, Lcom/reandroid/dex/key/ProtoKey;->emptyParameters(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v2

    const-string v4, "wait"

    invoke-direct {v0, v1, v4, v2}, Lcom/reandroid/dex/key/MethodKey;-><init>(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/ProtoKey;)V

    sput-object v0, Lcom/reandroid/dex/key/MethodKey;->WAIT:Lcom/reandroid/dex/key/MethodKey;

    .line 492
    new-instance v0, Lcom/reandroid/dex/key/MethodKey;

    sget-object v1, Lcom/reandroid/dex/key/TypeKey;->OBJECT:Lcom/reandroid/dex/key/TypeKey;

    sget-object v2, Lcom/reandroid/dex/key/TypeKey;->TYPE_V:Lcom/reandroid/dex/key/TypeKey;

    new-array v5, v3, [Lcom/reandroid/dex/key/TypeKey;

    sget-object v7, Lcom/reandroid/dex/key/TypeKey;->TYPE_J:Lcom/reandroid/dex/key/TypeKey;

    aput-object v7, v5, v6

    .line 494
    invoke-static {v2, v5}, Lcom/reandroid/dex/key/ProtoKey;->create(Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v2

    invoke-direct {v0, v1, v4, v2}, Lcom/reandroid/dex/key/MethodKey;-><init>(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/ProtoKey;)V

    sput-object v0, Lcom/reandroid/dex/key/MethodKey;->WAIT_J:Lcom/reandroid/dex/key/MethodKey;

    .line 496
    new-instance v0, Lcom/reandroid/dex/key/MethodKey;

    sget-object v1, Lcom/reandroid/dex/key/TypeKey;->OBJECT:Lcom/reandroid/dex/key/TypeKey;

    sget-object v2, Lcom/reandroid/dex/key/TypeKey;->TYPE_V:Lcom/reandroid/dex/key/TypeKey;

    const/4 v5, 0x2

    new-array v5, v5, [Lcom/reandroid/dex/key/TypeKey;

    sget-object v7, Lcom/reandroid/dex/key/TypeKey;->TYPE_J:Lcom/reandroid/dex/key/TypeKey;

    aput-object v7, v5, v6

    sget-object v6, Lcom/reandroid/dex/key/TypeKey;->TYPE_I:Lcom/reandroid/dex/key/TypeKey;

    aput-object v6, v5, v3

    .line 498
    invoke-static {v2, v5}, Lcom/reandroid/dex/key/ProtoKey;->create(Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v2

    invoke-direct {v0, v1, v4, v2}, Lcom/reandroid/dex/key/MethodKey;-><init>(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/ProtoKey;)V

    sput-object v0, Lcom/reandroid/dex/key/MethodKey;->WAIT_J_I:Lcom/reandroid/dex/key/MethodKey;

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/ProtoKey;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2, p3}, Lcom/reandroid/dex/key/NamedTypeKey;-><init>(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;)V

    return-void
.end method

.method private constructor <init>(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/ProtoKey;)V
    .locals 0

    .line 39
    invoke-static {p2}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p2

    invoke-direct {p0, p1, p2, p3}, Lcom/reandroid/dex/key/MethodKey;-><init>(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/ProtoKey;)V

    return-void
.end method

.method public static convert(Ljava/lang/reflect/Method;)Lcom/reandroid/dex/key/MethodKey;
    .locals 7

    .line 380
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/dex/key/TypeKey;->convert(Ljava/lang/Class;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    .line 381
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getGenericReturnType()Ljava/lang/reflect/Type;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/dex/key/TypeKey;->convert(Ljava/lang/reflect/Type;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    .line 382
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getGenericParameterTypes()[Ljava/lang/reflect/Type;

    move-result-object v2

    .line 383
    array-length v3, v2

    .line 384
    new-array v4, v3, [Lcom/reandroid/dex/key/TypeKey;

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v3, :cond_0

    .line 386
    aget-object v6, v2, v5

    invoke-static {v6}, Lcom/reandroid/dex/key/TypeKey;->convert(Ljava/lang/reflect/Type;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v6

    aput-object v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 388
    :cond_0
    invoke-static {v1, v4}, Lcom/reandroid/dex/key/ProtoKey;->create(Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v1

    .line 389
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    invoke-static {v0, p0, v1}, Lcom/reandroid/dex/key/MethodKey;->create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/ProtoKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public static create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/MethodKey;
    .locals 0

    .line 393
    check-cast p2, Lcom/reandroid/dex/key/ProtoKey;

    invoke-static {p0, p1, p2}, Lcom/reandroid/dex/key/MethodKey;->create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/ProtoKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public static create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/ProtoKey;)Lcom/reandroid/dex/key/MethodKey;
    .locals 1

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 399
    new-instance v0, Lcom/reandroid/dex/key/MethodKey;

    invoke-direct {v0, p0, p1, p2}, Lcom/reandroid/dex/key/MethodKey;-><init>(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/ProtoKey;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static create(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/MethodKey;
    .locals 0

    .line 402
    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    check-cast p2, Lcom/reandroid/dex/key/ProtoKey;

    invoke-static {p0, p1, p2}, Lcom/reandroid/dex/key/MethodKey;->create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/ProtoKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public static create(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/ProtoKey;)Lcom/reandroid/dex/key/MethodKey;
    .locals 0

    .line 405
    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-static {p0, p1, p2}, Lcom/reandroid/dex/key/MethodKey;->create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/ProtoKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public static isObjectMethod(Lcom/reandroid/dex/key/MethodKey;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 423
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getParametersCount()I

    move-result v1

    const/4 v2, 0x2

    if-le v1, v2, :cond_1

    return v0

    :cond_1
    if-ne v1, v2, :cond_2

    .line 428
    sget-object v0, Lcom/reandroid/dex/key/MethodKey;->WAIT_J_I:Lcom/reandroid/dex/key/MethodKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/MethodKey;->equalsNameAndParameters(Lcom/reandroid/dex/key/MethodKey;)Z

    move-result p0

    return p0

    :cond_2
    const/4 v2, 0x1

    if-ne v1, v2, :cond_4

    .line 431
    sget-object v1, Lcom/reandroid/dex/key/MethodKey;->EQUALS:Lcom/reandroid/dex/key/MethodKey;

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/key/MethodKey;->equalsNameAndParameters(Lcom/reandroid/dex/key/MethodKey;)Z

    move-result v1

    if-nez v1, :cond_3

    sget-object v1, Lcom/reandroid/dex/key/MethodKey;->WAIT_J:Lcom/reandroid/dex/key/MethodKey;

    .line 432
    invoke-virtual {v1, p0}, Lcom/reandroid/dex/key/MethodKey;->equalsNameAndParameters(Lcom/reandroid/dex/key/MethodKey;)Z

    move-result p0

    if-nez p0, :cond_3

    return v0

    :cond_3
    return v2

    .line 434
    :cond_4
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getName()Ljava/lang/String;

    move-result-object p0

    .line 435
    sget-object v1, Lcom/reandroid/dex/key/MethodKey;->TO_STRING:Lcom/reandroid/dex/key/MethodKey;

    invoke-virtual {v1, p0}, Lcom/reandroid/dex/key/MethodKey;->equalsName(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    sget-object v1, Lcom/reandroid/dex/key/MethodKey;->HASHCODE:Lcom/reandroid/dex/key/MethodKey;

    .line 436
    invoke-virtual {v1, p0}, Lcom/reandroid/dex/key/MethodKey;->equalsName(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    sget-object v1, Lcom/reandroid/dex/key/MethodKey;->GET_CLASS:Lcom/reandroid/dex/key/MethodKey;

    .line 437
    invoke-virtual {v1, p0}, Lcom/reandroid/dex/key/MethodKey;->equalsName(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    sget-object v1, Lcom/reandroid/dex/key/MethodKey;->CLONE:Lcom/reandroid/dex/key/MethodKey;

    .line 438
    invoke-virtual {v1, p0}, Lcom/reandroid/dex/key/MethodKey;->equalsName(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    sget-object v1, Lcom/reandroid/dex/key/MethodKey;->CONSTRUCTOR:Lcom/reandroid/dex/key/MethodKey;

    .line 439
    invoke-virtual {v1, p0}, Lcom/reandroid/dex/key/MethodKey;->equalsName(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    sget-object v1, Lcom/reandroid/dex/key/MethodKey;->CONSTRUCTOR_STATIC:Lcom/reandroid/dex/key/MethodKey;

    .line 440
    invoke-virtual {v1, p0}, Lcom/reandroid/dex/key/MethodKey;->equalsName(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    sget-object v1, Lcom/reandroid/dex/key/MethodKey;->FINALIZE:Lcom/reandroid/dex/key/MethodKey;

    .line 441
    invoke-virtual {v1, p0}, Lcom/reandroid/dex/key/MethodKey;->equalsName(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    sget-object v1, Lcom/reandroid/dex/key/MethodKey;->WAIT:Lcom/reandroid/dex/key/MethodKey;

    .line 442
    invoke-virtual {v1, p0}, Lcom/reandroid/dex/key/MethodKey;->equalsName(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    sget-object v1, Lcom/reandroid/dex/key/MethodKey;->NOTIFY:Lcom/reandroid/dex/key/MethodKey;

    .line 443
    invoke-virtual {v1, p0}, Lcom/reandroid/dex/key/MethodKey;->equalsName(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    sget-object v1, Lcom/reandroid/dex/key/MethodKey;->NOTIFY_ALL:Lcom/reandroid/dex/key/MethodKey;

    .line 444
    invoke-virtual {v1, p0}, Lcom/reandroid/dex/key/MethodKey;->equalsName(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_5

    return v0

    :cond_5
    return v2
.end method

.method public static parse(Ljava/lang/String;)Lcom/reandroid/dex/key/MethodKey;
    .locals 1

    const/4 v0, 0x0

    .line 347
    invoke-static {p0, v0}, Lcom/reandroid/dex/key/MethodKey;->parse(Ljava/lang/String;I)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Ljava/lang/String;I)Lcom/reandroid/dex/key/MethodKey;
    .locals 4

    .line 351
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, p1

    const/4 v1, 0x6

    const/4 v2, 0x0

    if-lt v0, v1, :cond_6

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x4c

    if-eq v0, v1, :cond_0

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x5b

    if-ne v0, v1, :cond_6

    .line 354
    :cond_0
    const-string v0, "->"

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    if-gez v0, :cond_1

    return-object v2

    .line 358
    :cond_1
    invoke-static {p0, p1, v0}, Lcom/reandroid/dex/key/TypeKey;->parseBinaryType(Ljava/lang/String;II)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    if-nez v0, :cond_2

    return-object v2

    .line 362
    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr p1, v1

    add-int/lit8 p1, p1, 0x2

    const/16 v1, 0x28

    .line 363
    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    if-gez v1, :cond_3

    return-object v2

    .line 367
    :cond_3
    invoke-virtual {p0, p1, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    const/16 v3, 0x29

    .line 369
    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    if-gez v3, :cond_4

    return-object v2

    .line 373
    :cond_4
    invoke-static {p0, v1}, Lcom/reandroid/dex/key/ProtoKey;->parse(Ljava/lang/String;I)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    if-nez p0, :cond_5

    return-object v2

    .line 377
    :cond_5
    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-static {v0, p1, p0}, Lcom/reandroid/dex/key/MethodKey;->create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/ProtoKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0

    :cond_6
    return-object v2
.end method

.method public static read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/MethodKey;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 409
    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    .line 410
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/16 v1, 0x2d

    .line 411
    invoke-static {p0, v1}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    const/16 v1, 0x3e

    .line 412
    invoke-static {p0, v1}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 413
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/16 v1, 0x28

    .line 414
    invoke-static {p0, v1}, Lcom/reandroid/dex/key/StringKey;->readSimpleName(Lcom/reandroid/dex/smali/SmaliReader;C)Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    .line 415
    invoke-static {p0}, Lcom/reandroid/dex/key/ProtoKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    .line 416
    invoke-static {v0, v1, p0}, Lcom/reandroid/dex/key/MethodKey;->create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/ProtoKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 151
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/TypeKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 152
    const-string v0, "->"

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 153
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/MethodKey;->appendDefinition(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public appendDefinition(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 156
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/StringKey;->appendSimpleName(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 157
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ProtoKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public changeDeclaring(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/MethodKey;
    .locals 0

    .line 56
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/NamedTypeKey;->changeDeclaring(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/MethodKey;

    return-object p0
.end method

.method public bridge synthetic changeDeclaring(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 0

    .line 33
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/MethodKey;->changeDeclaring(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/MemberKey;
    .locals 0

    .line 33
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/MethodKey;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public changeName(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/MethodKey;
    .locals 0

    .line 64
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/NamedTypeKey;->changeName(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/MethodKey;

    return-object p0
.end method

.method public changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/MethodKey;
    .locals 0

    .line 60
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/NamedTypeKey;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/MethodKey;

    return-object p0
.end method

.method public bridge synthetic changeName(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 0

    .line 33
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/MethodKey;->changeName(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 0

    .line 33
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/MethodKey;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public changeParameter(ILcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/MethodKey;
    .locals 1

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/key/ProtoKey;->changeParameter(ILcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/MethodKey;->changeType(Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public changeParameters(Lcom/reandroid/dex/key/TypeListKey;)Lcom/reandroid/dex/key/MethodKey;
    .locals 1

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/ProtoKey;->changeParameters(Lcom/reandroid/dex/key/TypeListKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/MethodKey;->changeType(Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public changeProto(Lcom/reandroid/dex/key/ProtoKey;)Lcom/reandroid/dex/key/MethodKey;
    .locals 0

    .line 74
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/MethodKey;->changeType(Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public changeReturnType(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/MethodKey;
    .locals 1

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/ProtoKey;->changeReturnType(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/MethodKey;->changeType(Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public changeType(Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/MethodKey;
    .locals 0

    .line 78
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/NamedTypeKey;->changeType(Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/MethodKey;

    return-object p0
.end method

.method public bridge synthetic changeType(Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 0

    .line 33
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/MethodKey;->changeType(Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public compareTo(Ljava/lang/Object;)I
    .locals 2

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 165
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/MethodKey;

    if-nez v0, :cond_1

    .line 166
    invoke-static {p0, p1}, Lcom/reandroid/utils/StringsUtil;->compareToString(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 168
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/MethodKey;

    .line 169
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v0

    if-eqz v0, :cond_2

    return v0

    .line 173
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v0

    if-eqz v0, :cond_3

    return v0

    .line 177
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0
.end method

.method public compareTo(Ljava/lang/Object;Z)I
    .locals 1

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 186
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/MethodKey;

    if-eqz p2, :cond_2

    .line 189
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p2

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p2

    if-eqz p2, :cond_2

    return p2

    .line 194
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object p2

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p2

    if-eqz p2, :cond_3

    return p2

    .line 198
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0
.end method

.method public contents()Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/Key;",
            ">;"
        }
    .end annotation

    .line 130
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v0

    .line 131
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v1

    .line 132
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/dex/key/ProtoKey;->contents()Ljava/util/Iterator;

    move-result-object v2

    .line 128
    invoke-static {p0, v0, v1, v2}, Lcom/reandroid/utils/collection/CombiningIterator;->singleThree(Ljava/lang/Object;Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public equals(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/ProtoKey;)Z
    .locals 1

    .line 320
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 321
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/key/StringKey;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 322
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    invoke-virtual {p0, p3}, Lcom/reandroid/dex/key/ProtoKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 329
    :cond_0
    instance-of v1, p1, Lcom/reandroid/dex/key/MethodKey;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 332
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/MethodKey;

    .line 333
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 334
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 335
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public equals(Ljava/lang/Object;ZZ)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 299
    :cond_0
    instance-of v1, p1, Lcom/reandroid/dex/key/MethodKey;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 302
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/MethodKey;

    .line 303
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    .line 306
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/reandroid/dex/key/TypeListKey;->equalsIgnoreEmpty(Lcom/reandroid/dex/key/KeyList;Lcom/reandroid/dex/key/KeyList;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    if-eqz p2, :cond_4

    .line 310
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p2

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-static {p2, v1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4

    return v2

    :cond_4
    if-eqz p3, :cond_5

    .line 315
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_5
    return v0
.end method

.method public equalsDeclaring(Lcom/reandroid/dex/key/MethodKey;)Z
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 281
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public equalsDeclaring(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 272
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public equalsIgnoreDeclaring(Lcom/reandroid/dex/key/MethodKey;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    .line 208
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v2

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 209
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v1

    :cond_2
    return v0
.end method

.method public equalsIgnoreName(Lcom/reandroid/dex/key/MethodKey;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 245
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v0

    .line 248
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public equalsIgnoreReturnType(Lcom/reandroid/dex/key/MethodKey;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 218
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v0

    .line 221
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v0

    .line 224
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ProtoKey;->equalsParameters(Lcom/reandroid/dex/key/ProtoKey;)Z

    move-result p0

    return p0
.end method

.method public equalsName(Lcom/reandroid/dex/key/MethodKey;)Z
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 257
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/dex/key/KeyUtil;->matches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public equalsName(Ljava/lang/String;)Z
    .locals 0

    .line 260
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/dex/key/KeyUtil;->matches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public equalsNameAndParameters(Lcom/reandroid/dex/key/MethodKey;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 233
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/reandroid/dex/key/KeyUtil;->matches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    return v0

    .line 236
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/dex/key/TypeListKey;->equalsIgnoreEmpty(Lcom/reandroid/dex/key/KeyList;Lcom/reandroid/dex/key/KeyList;)Z

    move-result p0

    return p0
.end method

.method public equalsProto(Lcom/reandroid/dex/key/MethodKey;)Z
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 269
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public equalsReturnType(Lcom/reandroid/dex/key/MethodKey;)Z
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 293
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ProtoKey;->equalsReturnType(Lcom/reandroid/dex/key/ProtoKey;)Z

    move-result p0

    return p0
.end method

.method public equalsReturnType(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 284
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ProtoKey;->equalsReturnType(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result p0

    return p0
.end method

.method public getElementType()Ljava/lang/annotation/ElementType;
    .locals 0

    .line 44
    sget-object p0, Ljava/lang/annotation/ElementType;->METHOD:Ljava/lang/annotation/ElementType;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 109
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getParameter(I)Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 118
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeListKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public getParameterIndex(I)I
    .locals 0

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ProtoKey;->getParameterIndex(I)I

    move-result p0

    return p0
.end method

.method public getParameterRegistersCount()I
    .locals 0

    .line 121
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getParameterRegistersCount()I

    move-result p0

    return p0
.end method

.method public getParameters()Lcom/reandroid/dex/key/TypeListKey;
    .locals 0

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0
.end method

.method public getParametersCount()I
    .locals 0

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeListKey;->size()I

    move-result p0

    return p0
.end method

.method public getProto()Lcom/reandroid/dex/key/ProtoKey;
    .locals 0

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    return-object p0
.end method

.method public getRegister(I)I
    .locals 0

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ProtoKey;->getRegister(I)I

    move-result p0

    return p0
.end method

.method public getReturnType()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getType()Lcom/reandroid/dex/key/ProtoKey;
    .locals 0

    .line 98
    invoke-super {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ProtoKey;

    return-object p0
.end method

.method public bridge synthetic getType()Lcom/reandroid/dex/key/TypeDescriptorKey;
    .locals 0

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 2

    .line 339
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    invoke-static {v0, v1, p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isObjectMethod()Z
    .locals 0

    .line 124
    invoke-static {p0}, Lcom/reandroid/dex/key/MethodKey;->isObjectMethod(Lcom/reandroid/dex/key/MethodKey;)Z

    move-result p0

    return p0
.end method

.method protected newInstance(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 1

    if-eqz p1, :cond_0

    .line 82
    instance-of v0, p3, Lcom/reandroid/dex/key/ProtoKey;

    if-eqz v0, :cond_0

    .line 85
    check-cast p3, Lcom/reandroid/dex/key/ProtoKey;

    invoke-static {p1, p2, p3}, Lcom/reandroid/dex/key/MethodKey;->create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/ProtoKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0

    .line 83
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lcom/reandroid/dex/key/NamedTypeKey;->newInstance(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    return-object p0
.end method

.method public parameters()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation

    .line 112
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeListKey;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public removeParameter(I)Lcom/reandroid/dex/key/MethodKey;
    .locals 1

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/ProtoKey;->removeParameter(I)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/MethodKey;->changeType(Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 33
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/MethodKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/MethodKey;
    .locals 1

    .line 138
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 139
    check-cast p2, Lcom/reandroid/dex/key/MethodKey;

    return-object p2

    .line 141
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/key/TypeKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/MethodKey;->changeDeclaring(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    .line 142
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/ProtoKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/MethodKey;->changeType(Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    .line 143
    instance-of v0, p2, Lcom/reandroid/dex/key/StringKey;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 144
    check-cast p2, Lcom/reandroid/dex/key/StringKey;

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/key/MethodKey;->changeName(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 0

    .line 33
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/MethodKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 343
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "->"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/key/StringKey;->getAsSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
