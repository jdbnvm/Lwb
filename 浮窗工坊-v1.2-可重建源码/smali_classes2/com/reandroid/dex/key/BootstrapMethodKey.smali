.class public Lcom/reandroid/dex/key/BootstrapMethodKey;
.super Ljava/lang/Object;
.source "BootstrapMethodKey.java"

# interfaces
.implements Lcom/reandroid/dex/key/Key;


# instance fields
.field private final arguments:Lcom/reandroid/dex/key/ArrayKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/key/ArrayKey<",
            "*>;"
        }
    .end annotation
.end field

.field private final methodHandle:Lcom/reandroid/dex/key/MethodHandleKey;


# direct methods
.method private constructor <init>(Lcom/reandroid/dex/key/ArrayKey;Lcom/reandroid/dex/key/MethodHandleKey;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "*>;",
            "Lcom/reandroid/dex/key/MethodHandleKey;",
            ")V"
        }
    .end annotation

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/reandroid/dex/key/BootstrapMethodKey;->arguments:Lcom/reandroid/dex/key/ArrayKey;

    .line 32
    iput-object p2, p0, Lcom/reandroid/dex/key/BootstrapMethodKey;->methodHandle:Lcom/reandroid/dex/key/MethodHandleKey;

    return-void
.end method

.method public static create(Lcom/reandroid/dex/key/ArrayKey;Lcom/reandroid/dex/key/MethodHandleKey;)Lcom/reandroid/dex/key/BootstrapMethodKey;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "*>;",
            "Lcom/reandroid/dex/key/MethodHandleKey;",
            ")",
            "Lcom/reandroid/dex/key/BootstrapMethodKey;"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    if-nez p0, :cond_1

    .line 118
    invoke-static {}, Lcom/reandroid/dex/key/ArrayKey;->empty()Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    .line 120
    :cond_1
    new-instance v0, Lcom/reandroid/dex/key/BootstrapMethodKey;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/key/BootstrapMethodKey;-><init>(Lcom/reandroid/dex/key/ArrayKey;Lcom/reandroid/dex/key/MethodHandleKey;)V

    return-object v0
.end method

.method public static varargs create(Lcom/reandroid/dex/key/MethodHandleKey;[Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/BootstrapMethodKey;
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 126
    :cond_0
    invoke-static {p1}, Lcom/reandroid/dex/key/ArrayKey;->create([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/reandroid/dex/key/BootstrapMethodKey;->create(Lcom/reandroid/dex/key/ArrayKey;Lcom/reandroid/dex/key/MethodHandleKey;)Lcom/reandroid/dex/key/BootstrapMethodKey;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public changeArguments(Lcom/reandroid/dex/key/ArrayKey;)Lcom/reandroid/dex/key/BootstrapMethodKey;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "*>;)",
            "Lcom/reandroid/dex/key/BootstrapMethodKey;"
        }
    .end annotation

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/dex/key/BootstrapMethodKey;->getArguments()Lcom/reandroid/dex/key/ArrayKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/key/ArrayKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 46
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/BootstrapMethodKey;->getMethodHandle()Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/reandroid/dex/key/BootstrapMethodKey;->create(Lcom/reandroid/dex/key/ArrayKey;Lcom/reandroid/dex/key/MethodHandleKey;)Lcom/reandroid/dex/key/BootstrapMethodKey;

    move-result-object p0

    return-object p0
.end method

.method public changeMethodHandle(Lcom/reandroid/dex/key/MethodHandleKey;)Lcom/reandroid/dex/key/BootstrapMethodKey;
    .locals 1

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/dex/key/BootstrapMethodKey;->getMethodHandle()Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/key/MethodHandleKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 52
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/BootstrapMethodKey;->getArguments()Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/dex/key/BootstrapMethodKey;->create(Lcom/reandroid/dex/key/ArrayKey;Lcom/reandroid/dex/key/MethodHandleKey;)Lcom/reandroid/dex/key/BootstrapMethodKey;

    move-result-object p0

    return-object p0
.end method

.method public compareTo(Ljava/lang/Object;)I
    .locals 2

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 78
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/BootstrapMethodKey;

    if-nez v0, :cond_1

    .line 79
    invoke-static {p0, p1}, Lcom/reandroid/utils/StringsUtil;->compareToString(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 81
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/BootstrapMethodKey;

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/dex/key/BootstrapMethodKey;->getMethodHandle()Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/BootstrapMethodKey;->getMethodHandle()Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v0

    if-nez v0, :cond_2

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/dex/key/BootstrapMethodKey;->getArguments()Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/BootstrapMethodKey;->getArguments()Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0

    :cond_2
    return v0
.end method

.method public contents()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/key/Key;",
            ">;"
        }
    .end annotation

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/dex/key/BootstrapMethodKey;->getArguments()Lcom/reandroid/dex/key/ArrayKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/key/ArrayKey;->contents()Ljava/util/Iterator;

    move-result-object v0

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/dex/key/BootstrapMethodKey;->getMethodHandle()Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/key/MethodHandleKey;->contents()Ljava/util/Iterator;

    move-result-object v1

    .line 57
    invoke-static {p0, v0, v1}, Lcom/reandroid/utils/collection/CombiningIterator;->singleTwo(Ljava/lang/Object;Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 94
    :cond_0
    instance-of v1, p1, Lcom/reandroid/dex/key/BootstrapMethodKey;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 97
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/BootstrapMethodKey;

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/dex/key/BootstrapMethodKey;->getMethodHandle()Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/BootstrapMethodKey;->getMethodHandle()Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 99
    invoke-virtual {p0}, Lcom/reandroid/dex/key/BootstrapMethodKey;->getArguments()Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/BootstrapMethodKey;->getArguments()Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public getArguments()Lcom/reandroid/dex/key/ArrayKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "*>;"
        }
    .end annotation

    .line 36
    iget-object p0, p0, Lcom/reandroid/dex/key/BootstrapMethodKey;->arguments:Lcom/reandroid/dex/key/ArrayKey;

    return-object p0
.end method

.method public getMethodHandle()Lcom/reandroid/dex/key/MethodHandleKey;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/reandroid/dex/key/BootstrapMethodKey;->methodHandle:Lcom/reandroid/dex/key/MethodHandleKey;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    .line 104
    invoke-virtual {p0}, Lcom/reandroid/dex/key/BootstrapMethodKey;->getMethodHandle()Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/BootstrapMethodKey;->getArguments()Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/BootstrapMethodKey;
    .locals 1

    .line 65
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/BootstrapMethodKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 66
    check-cast p2, Lcom/reandroid/dex/key/BootstrapMethodKey;

    return-object p2

    .line 68
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/BootstrapMethodKey;->getArguments()Lcom/reandroid/dex/key/ArrayKey;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/key/ArrayKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/BootstrapMethodKey;->changeArguments(Lcom/reandroid/dex/key/ArrayKey;)Lcom/reandroid/dex/key/BootstrapMethodKey;

    move-result-object v0

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/dex/key/BootstrapMethodKey;->getMethodHandle()Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/MethodHandleKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/BootstrapMethodKey;->changeMethodHandle(Lcom/reandroid/dex/key/MethodHandleKey;)Lcom/reandroid/dex/key/BootstrapMethodKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 25
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/BootstrapMethodKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/BootstrapMethodKey;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/key/BootstrapMethodKey;->getArguments()Lcom/reandroid/dex/key/ArrayKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " @"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/BootstrapMethodKey;->getMethodHandle()Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
