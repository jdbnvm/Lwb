.class public Lcom/reandroid/dex/key/CallSiteKey;
.super Ljava/lang/Object;
.source "CallSiteKey.java"

# interfaces
.implements Lcom/reandroid/dex/key/Key;


# instance fields
.field private final bootstrap:Lcom/reandroid/dex/key/BootstrapMethodKey;

.field private final nameAndType:Lcom/reandroid/dex/key/NamedTypeKey;


# direct methods
.method private constructor <init>(Lcom/reandroid/dex/key/NamedTypeKey;Lcom/reandroid/dex/key/BootstrapMethodKey;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/reandroid/dex/key/CallSiteKey;->nameAndType:Lcom/reandroid/dex/key/NamedTypeKey;

    .line 37
    iput-object p2, p0, Lcom/reandroid/dex/key/CallSiteKey;->bootstrap:Lcom/reandroid/dex/key/BootstrapMethodKey;

    return-void
.end method

.method public static create(Lcom/reandroid/dex/key/NamedTypeKey;Lcom/reandroid/dex/key/ArrayKey;Lcom/reandroid/dex/key/MethodHandleKey;)Lcom/reandroid/dex/key/CallSiteKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/NamedTypeKey;",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "*>;",
            "Lcom/reandroid/dex/key/MethodHandleKey;",
            ")",
            "Lcom/reandroid/dex/key/CallSiteKey;"
        }
    .end annotation

    if-eqz p0, :cond_0

    if-eqz p2, :cond_0

    .line 198
    invoke-static {p1, p2}, Lcom/reandroid/dex/key/BootstrapMethodKey;->create(Lcom/reandroid/dex/key/ArrayKey;Lcom/reandroid/dex/key/MethodHandleKey;)Lcom/reandroid/dex/key/BootstrapMethodKey;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/dex/key/CallSiteKey;->create(Lcom/reandroid/dex/key/NamedTypeKey;Lcom/reandroid/dex/key/BootstrapMethodKey;)Lcom/reandroid/dex/key/CallSiteKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static create(Lcom/reandroid/dex/key/NamedTypeKey;Lcom/reandroid/dex/key/BootstrapMethodKey;)Lcom/reandroid/dex/key/CallSiteKey;
    .locals 1

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    .line 186
    new-instance v0, Lcom/reandroid/dex/key/CallSiteKey;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/key/CallSiteKey;-><init>(Lcom/reandroid/dex/key/NamedTypeKey;Lcom/reandroid/dex/key/BootstrapMethodKey;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static create(Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;Lcom/reandroid/dex/key/ArrayKey;Lcom/reandroid/dex/key/MethodHandleKey;)Lcom/reandroid/dex/key/CallSiteKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/StringKey;",
            "Lcom/reandroid/dex/key/TypeDescriptorKey;",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "*>;",
            "Lcom/reandroid/dex/key/MethodHandleKey;",
            ")",
            "Lcom/reandroid/dex/key/CallSiteKey;"
        }
    .end annotation

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    if-eqz p3, :cond_0

    .line 204
    invoke-static {p2, p3}, Lcom/reandroid/dex/key/BootstrapMethodKey;->create(Lcom/reandroid/dex/key/ArrayKey;Lcom/reandroid/dex/key/MethodHandleKey;)Lcom/reandroid/dex/key/BootstrapMethodKey;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lcom/reandroid/dex/key/CallSiteKey;->create(Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;Lcom/reandroid/dex/key/BootstrapMethodKey;)Lcom/reandroid/dex/key/CallSiteKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static create(Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;Lcom/reandroid/dex/key/BootstrapMethodKey;)Lcom/reandroid/dex/key/CallSiteKey;
    .locals 0

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 192
    invoke-static {p0, p1}, Lcom/reandroid/dex/key/NamedTypeKey;->create(Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    invoke-static {p0, p2}, Lcom/reandroid/dex/key/CallSiteKey;->create(Lcom/reandroid/dex/key/NamedTypeKey;Lcom/reandroid/dex/key/BootstrapMethodKey;)Lcom/reandroid/dex/key/CallSiteKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parse(Ljava/lang/String;)Lcom/reandroid/dex/key/CallSiteKey;
    .locals 1

    .line 228
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "CallSiteKey.parse not implemented"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/CallSiteKey;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 207
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    .line 208
    invoke-static {p0}, Lcom/reandroid/dex/key/CallSiteKey;->readCallSiteLabel(Lcom/reandroid/dex/smali/SmaliReader;)Ljava/lang/String;

    const/16 v0, 0x28

    .line 209
    invoke-static {p0, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 210
    invoke-static {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->readCall(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object v0

    .line 211
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/16 v1, 0x2c

    .line 212
    invoke-static {p0, v1}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    const/16 v1, 0x29

    .line 213
    invoke-static {p0, v1}, Lcom/reandroid/dex/key/ArrayKey;->read(Lcom/reandroid/dex/smali/SmaliReader;C)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object v1

    .line 214
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/16 v2, 0x40

    .line 215
    invoke-static {p0, v2}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 217
    invoke-virtual {v0}, Lcom/reandroid/dex/key/NamedTypeKey;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object v2

    instance-of v2, v2, Lcom/reandroid/dex/key/TypeKey;

    if-eqz v2, :cond_0

    .line 218
    sget-object v2, Lcom/reandroid/dex/common/MethodHandleType;->STATIC_GET:Lcom/reandroid/dex/common/MethodHandleType;

    goto :goto_0

    .line 220
    :cond_0
    sget-object v2, Lcom/reandroid/dex/common/MethodHandleType;->INVOKE_STATIC:Lcom/reandroid/dex/common/MethodHandleType;

    .line 222
    :goto_0
    invoke-static {v2, p0}, Lcom/reandroid/dex/key/MethodHandleKey;->read(Lcom/reandroid/dex/common/MethodHandleType;Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object p0

    .line 223
    invoke-static {v0, v1, p0}, Lcom/reandroid/dex/key/CallSiteKey;->create(Lcom/reandroid/dex/key/NamedTypeKey;Lcom/reandroid/dex/key/ArrayKey;Lcom/reandroid/dex/key/MethodHandleKey;)Lcom/reandroid/dex/key/CallSiteKey;

    move-result-object p0

    return-object p0
.end method

.method private static readCallSiteLabel(Lcom/reandroid/dex/smali/SmaliReader;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 231
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 232
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->getASCII(I)C

    move-result v1

    const/16 v2, 0x28

    if-ne v1, v2, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 235
    :cond_0
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/smali/SmaliReader;->indexOfBeforeLineEnd(C)I

    move-result v1

    if-ltz v1, :cond_1

    sub-int/2addr v1, v0

    .line 239
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/SmaliReader;->readString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 237
    :cond_1
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v1, "Expecting call site"

    invoke-direct {v0, v1, p0}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x28

    .line 98
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 99
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getNameAndType()Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/key/NamedTypeKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/StringKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 100
    const-string v0, ", "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getType()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    invoke-interface {v1, p1}, Lcom/reandroid/dex/key/Key;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getArguments()Lcom/reandroid/dex/key/ArrayKey;

    move-result-object v1

    .line 103
    invoke-virtual {v1}, Lcom/reandroid/dex/key/ArrayKey;->size()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    if-eqz v4, :cond_0

    .line 106
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 108
    :cond_0
    invoke-virtual {v1, v4}, Lcom/reandroid/dex/key/ArrayKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v5

    invoke-interface {v5, p1}, Lcom/reandroid/dex/key/Key;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    const/16 v0, 0x29

    .line 110
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 111
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getMethodHandle()Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object p0

    invoke-virtual {p0, p1, v3}, Lcom/reandroid/dex/key/MethodHandleKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;Z)V

    return-void
.end method

.method public changeArguments(Lcom/reandroid/dex/key/ArrayKey;)Lcom/reandroid/dex/key/CallSiteKey;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "*>;)",
            "Lcom/reandroid/dex/key/CallSiteKey;"
        }
    .end annotation

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getBootstrap()Lcom/reandroid/dex/key/BootstrapMethodKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/BootstrapMethodKey;->changeArguments(Lcom/reandroid/dex/key/ArrayKey;)Lcom/reandroid/dex/key/BootstrapMethodKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/CallSiteKey;->changeBootstrap(Lcom/reandroid/dex/key/BootstrapMethodKey;)Lcom/reandroid/dex/key/CallSiteKey;

    move-result-object p0

    return-object p0
.end method

.method public changeBootstrap(Lcom/reandroid/dex/key/BootstrapMethodKey;)Lcom/reandroid/dex/key/CallSiteKey;
    .locals 1

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getBootstrap()Lcom/reandroid/dex/key/BootstrapMethodKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/key/BootstrapMethodKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 81
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getNameAndType()Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/dex/key/CallSiteKey;->create(Lcom/reandroid/dex/key/NamedTypeKey;Lcom/reandroid/dex/key/BootstrapMethodKey;)Lcom/reandroid/dex/key/CallSiteKey;

    move-result-object p0

    return-object p0
.end method

.method public changeMethodHandle(Lcom/reandroid/dex/key/MethodHandleKey;)Lcom/reandroid/dex/key/CallSiteKey;
    .locals 1

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getBootstrap()Lcom/reandroid/dex/key/BootstrapMethodKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/BootstrapMethodKey;->changeMethodHandle(Lcom/reandroid/dex/key/MethodHandleKey;)Lcom/reandroid/dex/key/BootstrapMethodKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/CallSiteKey;->changeBootstrap(Lcom/reandroid/dex/key/BootstrapMethodKey;)Lcom/reandroid/dex/key/CallSiteKey;

    move-result-object p0

    return-object p0
.end method

.method public changeName(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/CallSiteKey;
    .locals 1

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getNameAndType()Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/NamedTypeKey;->changeName(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/CallSiteKey;->changeNamedKey(Lcom/reandroid/dex/key/NamedTypeKey;)Lcom/reandroid/dex/key/CallSiteKey;

    move-result-object p0

    return-object p0
.end method

.method public changeNamedKey(Lcom/reandroid/dex/key/NamedTypeKey;)Lcom/reandroid/dex/key/CallSiteKey;
    .locals 1

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getNameAndType()Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/key/NamedTypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 75
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getBootstrap()Lcom/reandroid/dex/key/BootstrapMethodKey;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/reandroid/dex/key/CallSiteKey;->create(Lcom/reandroid/dex/key/NamedTypeKey;Lcom/reandroid/dex/key/BootstrapMethodKey;)Lcom/reandroid/dex/key/CallSiteKey;

    move-result-object p0

    return-object p0
.end method

.method public changeType(Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/CallSiteKey;
    .locals 1

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getNameAndType()Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/NamedTypeKey;->changeType(Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/CallSiteKey;->changeNamedKey(Lcom/reandroid/dex/key/NamedTypeKey;)Lcom/reandroid/dex/key/CallSiteKey;

    move-result-object p0

    return-object p0
.end method

.method public compareTo(Ljava/lang/Object;)I
    .locals 2

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 126
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/CallSiteKey;

    if-nez v0, :cond_1

    .line 127
    invoke-static {p0, p1}, Lcom/reandroid/utils/StringsUtil;->compareToString(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 129
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/CallSiteKey;

    .line 130
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getBootstrap()Lcom/reandroid/dex/key/BootstrapMethodKey;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/CallSiteKey;->getBootstrap()Lcom/reandroid/dex/key/BootstrapMethodKey;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v0

    if-nez v0, :cond_2

    .line 132
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getNameAndType()Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/CallSiteKey;->getNameAndType()Lcom/reandroid/dex/key/NamedTypeKey;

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

    .line 117
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getNameAndType()Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/key/NamedTypeKey;->contents()Ljava/util/Iterator;

    move-result-object v0

    .line 118
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getBootstrap()Lcom/reandroid/dex/key/BootstrapMethodKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/key/BootstrapMethodKey;->contents()Ljava/util/Iterator;

    move-result-object v1

    .line 116
    invoke-static {p0, v0, v1}, Lcom/reandroid/utils/collection/CombiningIterator;->singleTwo(Ljava/lang/Object;Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public equals(Lcom/reandroid/dex/key/NamedTypeKey;Lcom/reandroid/dex/key/BootstrapMethodKey;)Z
    .locals 1

    .line 138
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getNameAndType()Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/NamedTypeKey;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 139
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getBootstrap()Lcom/reandroid/dex/key/BootstrapMethodKey;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/key/BootstrapMethodKey;->equals(Ljava/lang/Object;)Z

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

    .line 146
    :cond_0
    instance-of v1, p1, Lcom/reandroid/dex/key/CallSiteKey;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 149
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/CallSiteKey;

    .line 150
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getBootstrap()Lcom/reandroid/dex/key/BootstrapMethodKey;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/CallSiteKey;->getBootstrap()Lcom/reandroid/dex/key/BootstrapMethodKey;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 151
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getNameAndType()Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/CallSiteKey;->getNameAndType()Lcom/reandroid/dex/key/NamedTypeKey;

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

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getBootstrap()Lcom/reandroid/dex/key/BootstrapMethodKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/BootstrapMethodKey;->getArguments()Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    return-object p0
.end method

.method public getBootstrap()Lcom/reandroid/dex/key/BootstrapMethodKey;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/reandroid/dex/key/CallSiteKey;->bootstrap:Lcom/reandroid/dex/key/BootstrapMethodKey;

    return-object p0
.end method

.method public getMethodHandle()Lcom/reandroid/dex/key/MethodHandleKey;
    .locals 0

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getBootstrap()Lcom/reandroid/dex/key/BootstrapMethodKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/BootstrapMethodKey;->getMethodHandle()Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getNameAndType()Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getNameAndType()Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/reandroid/dex/key/CallSiteKey;->nameAndType:Lcom/reandroid/dex/key/NamedTypeKey;

    return-object p0
.end method

.method public getType()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getNameAndType()Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    .line 156
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getBootstrap()Lcom/reandroid/dex/key/BootstrapMethodKey;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getNameAndType()Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toArrayKey()Lcom/reandroid/dex/key/ArrayKey;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "*>;"
        }
    .end annotation

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getArguments()Lcom/reandroid/dex/key/ArrayKey;

    move-result-object v0

    .line 60
    invoke-virtual {v0}, Lcom/reandroid/dex/key/ArrayKey;->size()I

    move-result v1

    add-int/lit8 v2, v1, 0x3

    .line 61
    new-array v2, v2, [Lcom/reandroid/dex/key/Key;

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getMethodHandle()Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getNameAndType()Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    const/4 v3, 0x1

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v5

    aput-object v5, v2, v3

    const/4 v3, 0x2

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object p0

    aput-object p0, v2, v3

    :goto_0
    if-ge v4, v1, :cond_0

    add-int/lit8 p0, v4, 0x3

    .line 67
    invoke-virtual {v0, v4}, Lcom/reandroid/dex/key/ArrayKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    aput-object v3, v2, p0

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 69
    :cond_0
    invoke-static {v2}, Lcom/reandroid/dex/key/ArrayKey;->create([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 161
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 163
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getNameAndType()Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/key/NamedTypeKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 164
    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 165
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getType()Lcom/reandroid/dex/key/Key;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 166
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getArguments()Lcom/reandroid/dex/key/ArrayKey;

    move-result-object v2

    .line 167
    invoke-virtual {v2}, Lcom/reandroid/dex/key/ArrayKey;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 168
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 169
    invoke-virtual {v2, v1}, Lcom/reandroid/dex/key/ArrayKey;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 171
    :cond_0
    const-string v1, ")@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 173
    invoke-virtual {p0}, Lcom/reandroid/dex/key/CallSiteKey;->getMethodHandle()Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 175
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodHandleKey;->getMember()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 177
    :cond_1
    const-string p0, "null"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 179
    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
