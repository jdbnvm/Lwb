.class public Lcom/reandroid/dex/key/KeyPair;
.super Ljava/lang/Object;
.source "KeyPair.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliFormat;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/key/KeyPair$DualChecking;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T1::",
        "Lcom/reandroid/dex/key/Key;",
        "T2::",
        "Lcom/reandroid/dex/key/Key;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/reandroid/dex/smali/SmaliFormat;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/key/KeyPair<",
        "Lcom/reandroid/dex/key/Key;",
        "Lcom/reandroid/dex/key/Key;",
        ">;>;"
    }
.end annotation


# instance fields
.field private first:Lcom/reandroid/dex/key/Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT1;"
        }
    .end annotation
.end field

.field private second:Lcom/reandroid/dex/key/Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT2;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 48
    invoke-direct {p0, v0, v0}, Lcom/reandroid/dex/key/KeyPair;-><init>(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/dex/key/Key;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT1;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 45
    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/key/KeyPair;-><init>(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT1;TT2;)V"
        }
    .end annotation

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/reandroid/dex/key/KeyPair;->first:Lcom/reandroid/dex/key/Key;

    .line 42
    iput-object p2, p0, Lcom/reandroid/dex/key/KeyPair;->second:Lcom/reandroid/dex/key/Key;

    return-void
.end method

.method public static flip(Ljava/util/Iterator;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E1::",
            "Lcom/reandroid/dex/key/Key;",
            "E2::",
            "Lcom/reandroid/dex/key/Key;",
            ">(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TE1;TE2;>;>;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TE2;TE1;>;>;"
        }
    .end annotation

    .line 278
    new-instance v0, Lcom/reandroid/dex/key/KeyPair$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/dex/key/KeyPair$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public static flip(Ljava/util/Collection;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E1::",
            "Lcom/reandroid/dex/key/Key;",
            "E2::",
            "Lcom/reandroid/dex/key/Key;",
            ">(",
            "Ljava/util/Collection<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TE1;TE2;>;>;)",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TE2;TE1;>;>;"
        }
    .end annotation

    .line 281
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-direct {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(I)V

    .line 282
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/KeyPair;->flip(Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/utils/collection/ArrayCollection;->addAll(Ljava/util/Iterator;)V

    return-object v0
.end method

.method public static instancesOf(Ljava/lang/Class;Ljava/util/Iterator;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E::",
            "Lcom/reandroid/dex/key/Key;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "**>;>;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TE;TE;>;>;"
        }
    .end annotation

    .line 275
    new-instance v0, Lcom/reandroid/dex/key/KeyPair$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/KeyPair$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Class;)V

    invoke-static {p1, v0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    return-object p0
.end method

.method static synthetic lambda$instancesOf$0(Ljava/lang/Class;Lcom/reandroid/dex/key/KeyPair;)Z
    .locals 0

    .line 275
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/key/KeyPair;->isInstance(Ljava/lang/Class;)Z

    move-result p0

    return p0
.end method

.method public static parse(Ljava/lang/String;)Lcom/reandroid/dex/key/KeyPair;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcom/reandroid/dex/key/KeyPair<",
            "**>;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 172
    :cond_0
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliReader;->of(Ljava/lang/String;)Lcom/reandroid/dex/smali/SmaliReader;

    move-result-object p0

    .line 173
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    .line 174
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    .line 177
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v1

    const/16 v2, 0x23

    if-eq v1, v2, :cond_3

    const/16 v2, 0x2f

    if-eq v1, v2, :cond_3

    const/16 v1, 0x3d

    .line 181
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/SmaliReader;->indexOfBeforeLineEnd(C)I

    move-result v1

    if-gez v1, :cond_2

    return-object v0

    .line 185
    :cond_2
    :try_start_0
    invoke-static {p0}, Lcom/reandroid/dex/key/KeyPair;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/KeyPair;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_3
    return-object v0
.end method

.method public static read(Lcom/reandroid/dex/smali/SmaliDirective;Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/KeyPair;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/reandroid/dex/key/Key;",
            "R::",
            "Lcom/reandroid/dex/key/Key;",
            ">(",
            "Lcom/reandroid/dex/smali/SmaliDirective;",
            "Lcom/reandroid/dex/smali/SmaliReader;",
            ")",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TR;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 220
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 221
    invoke-static {p0, p1}, Lcom/reandroid/dex/key/KeyPair;->readKey(Lcom/reandroid/dex/smali/SmaliDirective;Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/Key;

    move-result-object v0

    .line 222
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/16 v1, 0x3d

    .line 223
    invoke-static {p1, v1}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 224
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    .line 225
    invoke-static {v0, p0, p1}, Lcom/reandroid/dex/key/KeyPair;->readSecondKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/smali/SmaliDirective;Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    .line 226
    sget-object p1, Lcom/reandroid/dex/key/NullValueKey;->INSTANCE:Lcom/reandroid/dex/key/NullValueKey;

    const/4 v1, 0x0

    if-ne v0, p1, :cond_0

    move-object v0, v1

    .line 229
    :cond_0
    sget-object p1, Lcom/reandroid/dex/key/NullValueKey;->INSTANCE:Lcom/reandroid/dex/key/NullValueKey;

    if-ne p0, p1, :cond_1

    move-object p0, v1

    .line 232
    :cond_1
    new-instance p1, Lcom/reandroid/dex/key/KeyPair;

    invoke-direct {p1, v0, p0}, Lcom/reandroid/dex/key/KeyPair;-><init>(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    .line 233
    instance-of v0, v0, Lcom/reandroid/dex/key/PackageKey;

    if-nez v0, :cond_2

    instance-of p0, p0, Lcom/reandroid/dex/key/PackageKey;

    if-eqz p0, :cond_3

    .line 234
    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyPair;->dualChecking()Lcom/reandroid/dex/key/KeyPair;

    move-result-object p1

    .line 236
    :cond_3
    invoke-static {p1}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/KeyPair;

    return-object p0
.end method

.method public static read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/KeyPair;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/smali/SmaliReader;",
            ")",
            "Lcom/reandroid/dex/key/KeyPair<",
            "**>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 191
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 192
    invoke-static {p0}, Lcom/reandroid/dex/key/PackageKey;->readOrNull(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/PackageKey;

    move-result-object v0

    if-nez v0, :cond_0

    .line 194
    invoke-static {p0}, Lcom/reandroid/dex/key/KeyUtil;->readKey(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/Key;

    move-result-object v0

    .line 196
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    const/16 v1, 0x3d

    .line 197
    invoke-static {p0, v1}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 198
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 199
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v1

    if-nez v1, :cond_5

    .line 203
    invoke-static {p0}, Lcom/reandroid/dex/key/PackageKey;->readOrNull(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/PackageKey;

    move-result-object v1

    if-nez v1, :cond_1

    .line 205
    invoke-static {p0}, Lcom/reandroid/dex/key/KeyUtil;->readKey(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/Key;

    move-result-object v1

    .line 207
    :cond_1
    sget-object p0, Lcom/reandroid/dex/key/NullValueKey;->INSTANCE:Lcom/reandroid/dex/key/NullValueKey;

    const/4 v2, 0x0

    if-ne v0, p0, :cond_2

    move-object v0, v2

    .line 210
    :cond_2
    sget-object p0, Lcom/reandroid/dex/key/NullValueKey;->INSTANCE:Lcom/reandroid/dex/key/NullValueKey;

    if-ne v1, p0, :cond_3

    move-object v1, v2

    .line 213
    :cond_3
    new-instance p0, Lcom/reandroid/dex/key/KeyPair;

    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/key/KeyPair;-><init>(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    .line 214
    instance-of v0, v0, Lcom/reandroid/dex/key/PackageKey;

    if-nez v0, :cond_4

    instance-of v0, v1, Lcom/reandroid/dex/key/PackageKey;

    if-nez v0, :cond_4

    return-object p0

    .line 215
    :cond_4
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->dualChecking()Lcom/reandroid/dex/key/KeyPair;

    move-result-object p0

    return-object p0

    .line 200
    :cond_5
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v1, "Finished reading but expecting second key"

    invoke-direct {v0, v1, p0}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0
.end method

.method private static readKey(Lcom/reandroid/dex/smali/SmaliDirective;Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/Key;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 251
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v0

    if-nez v0, :cond_5

    .line 255
    invoke-static {p1}, Lcom/reandroid/dex/key/PackageKey;->readOrNull(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/PackageKey;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 259
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v0

    const/16 v1, 0x6e

    if-ne v0, v1, :cond_1

    .line 260
    invoke-static {p1}, Lcom/reandroid/dex/key/NullValueKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/NullValueKey;

    move-result-object p0

    return-object p0

    .line 262
    :cond_1
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->CLASS:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne p0, v0, :cond_2

    .line 263
    invoke-static {p1}, Lcom/reandroid/dex/key/TypeKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    .line 265
    :cond_2
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->FIELD:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne p0, v0, :cond_3

    .line 266
    invoke-static {p1}, Lcom/reandroid/dex/key/FieldKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0

    .line 268
    :cond_3
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->METHOD:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne p0, v0, :cond_4

    .line 269
    invoke-static {p1}, Lcom/reandroid/dex/key/MethodKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0

    .line 271
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unimplemented directive: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 252
    :cond_5
    new-instance p0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v0, "Finished reading"

    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw p0
.end method

.method private static readSecondKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/smali/SmaliDirective;Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/Key;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 239
    invoke-virtual {p2}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v0

    if-nez v0, :cond_1

    .line 243
    instance-of v0, p0, Lcom/reandroid/dex/key/NamedTypeKey;

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v0

    const/16 v1, 0x22

    if-ne v0, v1, :cond_0

    .line 244
    invoke-static {p2}, Lcom/reandroid/dex/key/StringKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    .line 245
    check-cast p0, Lcom/reandroid/dex/key/NamedTypeKey;

    .line 246
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/NamedTypeKey;->changeName(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    return-object p0

    .line 248
    :cond_0
    invoke-static {p1, p2}, Lcom/reandroid/dex/key/KeyPair;->readKey(Lcom/reandroid/dex/smali/SmaliDirective;Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    .line 240
    :cond_1
    new-instance p0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string p1, "Finished reading"

    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw p0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    if-nez v0, :cond_0

    .line 108
    sget-object v0, Lcom/reandroid/dex/key/NullValueKey;->INSTANCE:Lcom/reandroid/dex/key/NullValueKey;

    .line 110
    :cond_0
    invoke-interface {v0, p1}, Lcom/reandroid/dex/key/Key;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    const/16 v0, 0x20

    .line 111
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    const/16 v1, 0x3d

    .line 112
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 113
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 114
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    if-nez p0, :cond_1

    .line 116
    sget-object p0, Lcom/reandroid/dex/key/NullValueKey;->INSTANCE:Lcom/reandroid/dex/key/NullValueKey;

    .line 118
    :cond_1
    invoke-interface {p0, p1}, Lcom/reandroid/dex/key/Key;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public compareTo(Lcom/reandroid/dex/key/KeyPair;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/KeyPair<",
            "Lcom/reandroid/dex/key/Key;",
            "Lcom/reandroid/dex/key/Key;",
            ">;)I"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 133
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v0

    if-nez v0, :cond_2

    .line 135
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0

    :cond_2
    return v0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 34
    check-cast p1, Lcom/reandroid/dex/key/KeyPair;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/KeyPair;->compareTo(Lcom/reandroid/dex/key/KeyPair;)I

    move-result p0

    return p0
.end method

.method public dualChecking()Lcom/reandroid/dex/key/KeyPair;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT1;TT2;>;"
        }
    .end annotation

    .line 122
    new-instance v0, Lcom/reandroid/dex/key/KeyPair$DualChecking;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/KeyPair$DualChecking;-><init>(Lcom/reandroid/dex/key/KeyPair;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 152
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/KeyPair;

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 155
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/KeyPair;

    .line 156
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public equalsBoth(Lcom/reandroid/dex/key/KeyPair;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/KeyPair<",
            "**>;)Z"
        }
    .end annotation

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 144
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 145
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public flip()Lcom/reandroid/dex/key/KeyPair;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT2;TT1;>;"
        }
    .end annotation

    .line 65
    new-instance v0, Lcom/reandroid/dex/key/KeyPair;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/reandroid/dex/key/KeyPair;-><init>(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    return-object v0
.end method

.method public getDeclaring()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 99
    invoke-interface {p0}, Lcom/reandroid/dex/key/Key;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDeclaringInnerDepth()I
    .locals 0

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getInnerDepth()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public getFirst()Lcom/reandroid/dex/key/Key;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT1;"
        }
    .end annotation

    .line 52
    iget-object p0, p0, Lcom/reandroid/dex/key/KeyPair;->first:Lcom/reandroid/dex/key/Key;

    return-object p0
.end method

.method public getSecond()Lcom/reandroid/dex/key/Key;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT2;"
        }
    .end annotation

    .line 58
    iget-object p0, p0, Lcom/reandroid/dex/key/KeyPair;->second:Lcom/reandroid/dex/key/Key;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 161
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isInstance(Ljava/lang/Class;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)Z"
        }
    .end annotation

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 80
    invoke-virtual {p1, v0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    return v1

    .line 83
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 84
    invoke-virtual {p1, p0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    return v1

    :cond_1
    if-eqz v0, :cond_2

    if-eqz p0, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    return v1
.end method

.method public isValid()Z
    .locals 2

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 72
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    if-nez p0, :cond_1

    return v1

    .line 76
    :cond_1
    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public setFirst(Lcom/reandroid/dex/key/Key;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT1;)V"
        }
    .end annotation

    .line 55
    iput-object p1, p0, Lcom/reandroid/dex/key/KeyPair;->first:Lcom/reandroid/dex/key/Key;

    return-void
.end method

.method public setSecond(Lcom/reandroid/dex/key/Key;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT2;)V"
        }
    .end annotation

    .line 61
    iput-object p1, p0, Lcom/reandroid/dex/key/KeyPair;->second:Lcom/reandroid/dex/key/Key;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 165
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
