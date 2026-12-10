.class public abstract Lcom/reandroid/dex/refactor/Rename;
.super Ljava/lang/Object;
.source "Rename.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliFormat;
.implements Lcom/reandroid/dex/smali/SmaliParser;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lcom/reandroid/dex/key/Key;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/reandroid/dex/smali/SmaliFormat;",
        "Lcom/reandroid/dex/smali/SmaliParser;"
    }
.end annotation


# instance fields
.field private final flippedKeyMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "**>;",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TT;>;>;"
        }
    .end annotation
.end field

.field private final keyPairMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "**>;",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TT;>;>;"
        }
    .end annotation
.end field

.field private final lockedFlippedKeys:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "**>;>;"
        }
    .end annotation
.end field

.field private final lockedKeys:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "**>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/refactor/Rename;->keyPairMap:Ljava/util/Map;

    .line 53
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/refactor/Rename;->flippedKeyMap:Ljava/util/Map;

    .line 54
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/refactor/Rename;->lockedKeys:Ljava/util/Set;

    .line 55
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/refactor/Rename;->lockedFlippedKeys:Ljava/util/Set;

    return-void
.end method

.method private addToSet(Lcom/reandroid/dex/key/KeyPair;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TT;>;)V"
        }
    .end annotation

    if-eqz p1, :cond_7

    .line 88
    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyPair;->isValid()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 92
    iget-object v0, p0, Lcom/reandroid/dex/refactor/Rename;->lockedKeys:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/dex/refactor/Rename;->lockedFlippedKeys:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    move v0, v1

    .line 95
    :goto_0
    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyPair;->flip()Lcom/reandroid/dex/key/KeyPair;

    move-result-object v2

    .line 96
    iget-object v3, p0, Lcom/reandroid/dex/refactor/Rename;->lockedFlippedKeys:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v3, p0, Lcom/reandroid/dex/refactor/Rename;->lockedKeys:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    :cond_1
    if-nez v0, :cond_7

    move v0, v1

    :cond_2
    if-nez v0, :cond_4

    .line 103
    iget-object v3, p0, Lcom/reandroid/dex/refactor/Rename;->keyPairMap:Ljava/util/Map;

    invoke-interface {v3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/KeyPair;

    if-nez v3, :cond_3

    .line 105
    iget-object v3, p0, Lcom/reandroid/dex/refactor/Rename;->flippedKeyMap:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/KeyPair;

    if-eqz v3, :cond_4

    goto :goto_1

    .line 110
    :cond_3
    invoke-virtual {p1, v3}, Lcom/reandroid/dex/key/KeyPair;->equalsBoth(Lcom/reandroid/dex/key/KeyPair;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_3

    :cond_4
    move v1, v0

    :cond_5
    :goto_1
    if-eqz v1, :cond_6

    .line 117
    invoke-direct {p0, p1, v2}, Lcom/reandroid/dex/refactor/Rename;->lockKey(Lcom/reandroid/dex/key/KeyPair;Lcom/reandroid/dex/key/KeyPair;)V

    goto :goto_2

    .line 119
    :cond_6
    iget-object v0, p0, Lcom/reandroid/dex/refactor/Rename;->keyPairMap:Ljava/util/Map;

    invoke-interface {v0, p1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    iget-object v0, p0, Lcom/reandroid/dex/refactor/Rename;->flippedKeyMap:Ljava/util/Map;

    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    :goto_2
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/Rename;->onChanged()V

    :cond_7
    :goto_3
    return-void
.end method

.method private lockKey(Lcom/reandroid/dex/key/KeyPair;Lcom/reandroid/dex/key/KeyPair;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TT;>;",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TT;>;)V"
        }
    .end annotation

    .line 125
    iget-object v0, p0, Lcom/reandroid/dex/refactor/Rename;->lockedKeys:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 126
    iget-object v0, p0, Lcom/reandroid/dex/refactor/Rename;->lockedFlippedKeys:Ljava/util/Set;

    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 127
    iget-object v0, p0, Lcom/reandroid/dex/refactor/Rename;->keyPairMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/KeyPair;

    if-nez v0, :cond_0

    .line 129
    iget-object v0, p0, Lcom/reandroid/dex/refactor/Rename;->keyPairMap:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/KeyPair;

    .line 131
    :cond_0
    iget-object v1, p0, Lcom/reandroid/dex/refactor/Rename;->flippedKeyMap:Ljava/util/Map;

    invoke-interface {v1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/reandroid/dex/key/KeyPair;

    if-nez p2, :cond_1

    .line 133
    iget-object p2, p0, Lcom/reandroid/dex/refactor/Rename;->flippedKeyMap:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/reandroid/dex/key/KeyPair;

    :cond_1
    if-eqz v0, :cond_2

    .line 135
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/KeyPair;->equalsBoth(Lcom/reandroid/dex/key/KeyPair;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 136
    invoke-virtual {v0}, Lcom/reandroid/dex/key/KeyPair;->flip()Lcom/reandroid/dex/key/KeyPair;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/refactor/Rename;->lockKey(Lcom/reandroid/dex/key/KeyPair;Lcom/reandroid/dex/key/KeyPair;)V

    :cond_2
    if-eqz p2, :cond_3

    .line 138
    invoke-virtual {p2, p1}, Lcom/reandroid/dex/key/KeyPair;->equalsBoth(Lcom/reandroid/dex/key/KeyPair;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 139
    invoke-virtual {p2}, Lcom/reandroid/dex/key/KeyPair;->flip()Lcom/reandroid/dex/key/KeyPair;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/reandroid/dex/refactor/Rename;->lockKey(Lcom/reandroid/dex/key/KeyPair;Lcom/reandroid/dex/key/KeyPair;)V

    :cond_3
    return-void
.end method

.method public static read(Lcom/reandroid/dex/refactor/RenameFactory;Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/refactor/Rename;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/refactor/RenameFactory;",
            "Lcom/reandroid/dex/model/DexClassRepository;",
            "Lcom/reandroid/dex/smali/SmaliReader;",
            ")",
            "Lcom/reandroid/dex/refactor/Rename<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p0, :cond_0

    .line 435
    sget-object p0, Lcom/reandroid/dex/refactor/RenameFactory;->DEFAULT_FACTORY:Lcom/reandroid/dex/refactor/RenameFactory;

    .line 437
    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/4 v0, 0x0

    .line 438
    invoke-static {p2, v0}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;Z)Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 443
    invoke-virtual {v0, p2}, Lcom/reandroid/dex/smali/SmaliDirective;->isEnd(Lcom/reandroid/dex/smali/SmaliReader;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 446
    invoke-interface {p0, v0}, Lcom/reandroid/dex/refactor/RenameFactory;->createRename(Lcom/reandroid/dex/smali/SmaliDirective;)Lcom/reandroid/dex/refactor/Rename;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 450
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/refactor/Rename;->parse(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/smali/SmaliReader;)V

    return-object p0

    .line 448
    :cond_1
    new-instance p0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string p1, "Unknown rename directive"

    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw p0

    .line 444
    :cond_2
    new-instance p0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string p1, "Unexpected end"

    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw p0

    .line 440
    :cond_3
    new-instance p0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string p1, "Expecting rename directives (.class, .field, .method ...)"

    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw p0
.end method

.method public static read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/refactor/Rename;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/smali/SmaliReader;",
            ")",
            "Lcom/reandroid/dex/refactor/Rename<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 431
    invoke-static {v0, v0, p0}, Lcom/reandroid/dex/refactor/Rename;->read(Lcom/reandroid/dex/refactor/RenameFactory;Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/refactor/Rename;

    move-result-object p0

    return-object p0
.end method

.method private replace(Lcom/reandroid/dex/key/KeyPair;Lcom/reandroid/dex/key/KeyPair;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/KeyPair<",
            "**>;",
            "Lcom/reandroid/dex/key/KeyPair<",
            "**>;)V"
        }
    .end annotation

    .line 325
    iget-object v0, p0, Lcom/reandroid/dex/refactor/Rename;->keyPairMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 326
    iget-object v0, p0, Lcom/reandroid/dex/refactor/Rename;->flippedKeyMap:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyPair;->flip()Lcom/reandroid/dex/key/KeyPair;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 327
    invoke-static {p2}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/key/KeyPair;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/refactor/Rename;->add(Lcom/reandroid/dex/key/KeyPair;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public add(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)V"
        }
    .end annotation

    .line 64
    new-instance v0, Lcom/reandroid/dex/key/KeyPair;

    invoke-direct {v0, p1, p2}, Lcom/reandroid/dex/key/KeyPair;-><init>(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/refactor/Rename;->add(Lcom/reandroid/dex/key/KeyPair;)V

    return-void
.end method

.method public add(Lcom/reandroid/dex/key/KeyPair;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TT;>;)V"
        }
    .end annotation

    .line 67
    invoke-direct {p0, p1}, Lcom/reandroid/dex/refactor/Rename;->addToSet(Lcom/reandroid/dex/key/KeyPair;)V

    return-void
.end method

.method public add(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexClassRepository;",
            "TT;TT;)V"
        }
    .end annotation

    .line 61
    new-instance v0, Lcom/reandroid/dex/key/KeyPair;

    invoke-direct {v0, p2, p3}, Lcom/reandroid/dex/key/KeyPair;-><init>(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/refactor/Rename;->add(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/KeyPair;)V

    return-void
.end method

.method public abstract add(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/KeyPair;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexClassRepository;",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TT;>;)V"
        }
    .end annotation
.end method

.method public addAll(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Collection;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexClassRepository;",
            "Ljava/util/Collection<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TT;>;>;)V"
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 79
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/refactor/Rename;->addAll(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;)V

    :cond_0
    return-void
.end method

.method public addAll(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexClassRepository;",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TT;>;>;)V"
        }
    .end annotation

    .line 83
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 84
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/KeyPair;

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/refactor/Rename;->add(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/KeyPair;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public addAll(Ljava/util/Collection;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TT;>;>;)V"
        }
    .end annotation

    .line 70
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/refactor/Rename;->addAll(Ljava/util/Iterator;)V

    return-void
.end method

.method public addAll(Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TT;>;>;)V"
        }
    .end annotation

    .line 73
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 74
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/KeyPair;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/refactor/Rename;->add(Lcom/reandroid/dex/key/KeyPair;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 357
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/Rename;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    .line 358
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 359
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "size = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/Rename;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;)V

    .line 360
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/Rename;->lockedSize()I

    move-result v1

    if-eqz v1, :cond_0

    .line 362
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "locked = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;Z)V

    .line 364
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentPlus()V

    .line 365
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/Rename;->toList()Ljava/util/List;

    move-result-object v1

    .line 366
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/key/KeyPair;

    .line 367
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 368
    invoke-virtual {v2, p1}, Lcom/reandroid/dex/key/KeyPair;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    goto :goto_0

    .line 370
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/Rename;->listLocked()Ljava/util/List;

    move-result-object p0

    .line 371
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/key/KeyPair;

    .line 372
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 373
    invoke-virtual {v1}, Lcom/reandroid/dex/key/KeyPair;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;)V

    goto :goto_1

    .line 375
    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentMinus()V

    .line 376
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->appendEnd(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 377
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    return-void
.end method

.method public abstract apply(Lcom/reandroid/dex/model/DexClassRepository;)I
.end method

.method public apply(Lcom/reandroid/dex/refactor/Rename;)I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/refactor/Rename<",
            "*>;)I"
        }
    .end annotation

    .line 300
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/Rename;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/dex/refactor/Rename;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 303
    invoke-virtual {p1}, Lcom/reandroid/dex/refactor/Rename;->toList()Ljava/util/List;

    move-result-object v0

    .line 305
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/key/KeyPair;

    .line 306
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/refactor/Rename;->apply(Lcom/reandroid/dex/key/KeyPair;)Lcom/reandroid/dex/key/KeyPair;

    move-result-object v3

    if-eq v3, v2, :cond_0

    .line 308
    invoke-direct {p1, v2, v3}, Lcom/reandroid/dex/refactor/Rename;->replace(Lcom/reandroid/dex/key/KeyPair;Lcom/reandroid/dex/key/KeyPair;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public apply(Lcom/reandroid/dex/key/KeyPair;)Lcom/reandroid/dex/key/KeyPair;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/KeyPair<",
            "**>;)",
            "Lcom/reandroid/dex/key/KeyPair<",
            "**>;"
        }
    .end annotation

    .line 315
    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    .line 316
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/refactor/Rename;->renameKey(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object v1

    .line 317
    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object v2

    .line 318
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/refactor/Rename;->renameKey(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    if-ne v0, v1, :cond_0

    if-ne v2, p0, :cond_0

    return-object p1

    .line 320
    :cond_0
    new-instance p1, Lcom/reandroid/dex/key/KeyPair;

    invoke-direct {p1, v1, p0}, Lcom/reandroid/dex/key/KeyPair;-><init>(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    return-object p1
.end method

.method public close()V
    .locals 1

    .line 176
    iget-object v0, p0, Lcom/reandroid/dex/refactor/Rename;->keyPairMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 177
    iget-object v0, p0, Lcom/reandroid/dex/refactor/Rename;->flippedKeyMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 178
    iget-object v0, p0, Lcom/reandroid/dex/refactor/Rename;->lockedKeys:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 179
    iget-object p0, p0, Lcom/reandroid/dex/refactor/Rename;->lockedFlippedKeys:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    return-void
.end method

.method public contains(Lcom/reandroid/dex/key/Key;)Z
    .locals 0

    .line 201
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/refactor/Rename;->find(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyPair;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public contains(Lcom/reandroid/dex/key/KeyPair;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/KeyPair<",
            "**>;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 194
    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/refactor/Rename;->contains(Lcom/reandroid/dex/key/Key;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 195
    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/refactor/Rename;->contains(Lcom/reandroid/dex/key/Key;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 196
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/refactor/Rename;->isLocked(Lcom/reandroid/dex/key/KeyPair;)Z

    move-result p0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method protected containsDeclaration(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/Key;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/model/DexClassRepository;",
            "TT;)Z"
        }
    .end annotation

    .line 295
    invoke-interface {p1, p2}, Lcom/reandroid/dex/model/DexClassRepository;->getDexDeclaration(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/model/DexDeclaration;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public find(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyPair;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TT;>;"
        }
    .end annotation

    .line 210
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/refactor/Rename;->get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyPair;

    move-result-object v0

    if-nez v0, :cond_0

    .line 212
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/refactor/Rename;->getFlipped(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyPair;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public flip()Lcom/reandroid/dex/refactor/Rename;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/refactor/Rename<",
            "TT;>;"
        }
    .end annotation

    .line 419
    sget-object v0, Lcom/reandroid/dex/refactor/RenameFactory;->DEFAULT_FACTORY:Lcom/reandroid/dex/refactor/RenameFactory;

    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/Rename;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/reandroid/dex/refactor/RenameFactory;->createRename(Lcom/reandroid/dex/smali/SmaliDirective;)Lcom/reandroid/dex/refactor/Rename;

    move-result-object v0

    .line 420
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/Rename;->getKeyPairSet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/key/KeyPair;

    .line 421
    invoke-virtual {v1}, Lcom/reandroid/dex/key/KeyPair;->flip()Lcom/reandroid/dex/key/KeyPair;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/refactor/Rename;->add(Lcom/reandroid/dex/key/KeyPair;)V

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyPair;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TT;>;"
        }
    .end annotation

    .line 204
    iget-object p0, p0, Lcom/reandroid/dex/refactor/Rename;->keyPairMap:Ljava/util/Map;

    new-instance v0, Lcom/reandroid/dex/key/KeyPair;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/reandroid/dex/key/KeyPair;-><init>(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/KeyPair;

    return-object p0
.end method

.method public getFlipped(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyPair;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TT;>;"
        }
    .end annotation

    .line 207
    iget-object p0, p0, Lcom/reandroid/dex/refactor/Rename;->flippedKeyMap:Ljava/util/Map;

    new-instance v0, Lcom/reandroid/dex/key/KeyPair;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/reandroid/dex/key/KeyPair;-><init>(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/KeyPair;

    return-object p0
.end method

.method public getKeyPairSet()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TT;>;>;"
        }
    .end annotation

    .line 350
    iget-object p0, p0, Lcom/reandroid/dex/refactor/Rename;->keyPairMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0
.end method

.method public getReplace(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            ")TT;"
        }
    .end annotation

    .line 244
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/refactor/Rename;->get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyPair;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 246
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public abstract getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
.end method

.method public isEmpty()Z
    .locals 1

    .line 183
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/Rename;->size()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/Rename;->lockedSize()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isLocked(Lcom/reandroid/dex/key/KeyPair;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/KeyPair<",
            "**>;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 144
    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyPair;->flip()Lcom/reandroid/dex/key/KeyPair;

    move-result-object v1

    .line 145
    iget-object v2, p0, Lcom/reandroid/dex/refactor/Rename;->lockedKeys:Ljava/util/Set;

    invoke-interface {v2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/reandroid/dex/refactor/Rename;->lockedFlippedKeys:Ljava/util/Set;

    .line 146
    invoke-interface {v2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/reandroid/dex/refactor/Rename;->lockedKeys:Ljava/util/Set;

    .line 147
    invoke-interface {p1, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p0, p0, Lcom/reandroid/dex/refactor/Rename;->lockedFlippedKeys:Ljava/util/Set;

    .line 148
    invoke-interface {p0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method public listLocked()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TT;>;>;"
        }
    .end annotation

    .line 283
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    iget-object p0, p0, Lcom/reandroid/dex/refactor/Rename;->lockedKeys:Ljava/util/Set;

    invoke-direct {v0, p0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public lock(Lcom/reandroid/dex/key/KeyPair;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TT;>;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 153
    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyPair;->isValid()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 154
    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyPair;->flip()Lcom/reandroid/dex/key/KeyPair;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/refactor/Rename;->lockKey(Lcom/reandroid/dex/key/KeyPair;Lcom/reandroid/dex/key/KeyPair;)V

    :cond_0
    return-void
.end method

.method public lockAll(Ljava/lang/Iterable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TT;>;>;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 159
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/KeyPair;

    .line 160
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/refactor/Rename;->lock(Lcom/reandroid/dex/key/KeyPair;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public lockedSize()I
    .locals 0

    .line 189
    iget-object p0, p0, Lcom/reandroid/dex/refactor/Rename;->lockedKeys:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    return p0
.end method

.method public mergeRename(Lcom/reandroid/dex/key/KeyPair;)Lcom/reandroid/dex/key/KeyPair;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TT;>;)",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TT;>;"
        }
    .end annotation

    .line 342
    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/refactor/Rename;->get(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyPair;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 343
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/KeyPair;->equalsBoth(Lcom/reandroid/dex/key/KeyPair;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 344
    new-instance v0, Lcom/reandroid/dex/key/KeyPair;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-direct {v0, p1, p0}, Lcom/reandroid/dex/key/KeyPair;-><init>(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)V

    return-object v0

    :cond_0
    return-object p1
.end method

.method protected onChanged()V
    .locals 0

    return-void
.end method

.method public parse(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 385
    invoke-virtual {p2}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 386
    invoke-virtual {p2}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 389
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/Rename;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    .line 390
    invoke-virtual {v0, p2}, Lcom/reandroid/dex/smali/SmaliDirective;->isEnd(Lcom/reandroid/dex/smali/SmaliReader;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 391
    invoke-virtual {v0, p2}, Lcom/reandroid/dex/smali/SmaliDirective;->skipEnd(Lcom/reandroid/dex/smali/SmaliReader;)Z

    return-void

    .line 394
    :cond_1
    invoke-static {p2, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;Lcom/reandroid/dex/smali/SmaliDirective;)V

    .line 395
    invoke-virtual {p2}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 396
    :goto_0
    invoke-virtual {v0, p2}, Lcom/reandroid/dex/smali/SmaliDirective;->isEnd(Lcom/reandroid/dex/smali/SmaliReader;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 397
    invoke-static {v0, p2}, Lcom/reandroid/dex/key/KeyPair;->read(Lcom/reandroid/dex/smali/SmaliDirective;Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/KeyPair;

    move-result-object v1

    if-nez p1, :cond_2

    .line 399
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/refactor/Rename;->add(Lcom/reandroid/dex/key/KeyPair;)V

    goto :goto_1

    .line 401
    :cond_2
    invoke-virtual {p0, p1, v1}, Lcom/reandroid/dex/refactor/Rename;->add(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/KeyPair;)V

    .line 403
    :goto_1
    invoke-virtual {p2}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    goto :goto_0

    :cond_3
    const/4 p0, 0x1

    .line 405
    invoke-static {p2, v0, p0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;Lcom/reandroid/dex/smali/SmaliDirective;Z)V

    return-void
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 382
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/refactor/Rename;->parse(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/smali/SmaliReader;)V

    return-void
.end method

.method public remove(Lcom/reandroid/dex/key/KeyPair;)Lcom/reandroid/dex/key/KeyPair;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TT;>;)",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TT;>;"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 223
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyPair;->flip()Lcom/reandroid/dex/key/KeyPair;

    move-result-object v0

    .line 224
    iget-object v1, p0, Lcom/reandroid/dex/refactor/Rename;->keyPairMap:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/key/KeyPair;

    .line 225
    iget-object v2, p0, Lcom/reandroid/dex/refactor/Rename;->keyPairMap:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/key/KeyPair;

    if-nez v1, :cond_1

    move-object v1, v2

    .line 229
    :cond_1
    iget-object v2, p0, Lcom/reandroid/dex/refactor/Rename;->flippedKeyMap:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/key/KeyPair;

    if-nez v1, :cond_2

    move-object v1, v2

    .line 233
    :cond_2
    iget-object v2, p0, Lcom/reandroid/dex/refactor/Rename;->flippedKeyMap:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/key/KeyPair;

    if-nez v1, :cond_3

    move-object v1, v2

    .line 237
    :cond_3
    iget-object v2, p0, Lcom/reandroid/dex/refactor/Rename;->lockedKeys:Ljava/util/Set;

    invoke-interface {v2, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 238
    iget-object v2, p0, Lcom/reandroid/dex/refactor/Rename;->lockedKeys:Ljava/util/Set;

    invoke-interface {v2, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 239
    iget-object v2, p0, Lcom/reandroid/dex/refactor/Rename;->lockedFlippedKeys:Ljava/util/Set;

    invoke-interface {v2, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 240
    iget-object p0, p0, Lcom/reandroid/dex/refactor/Rename;->lockedFlippedKeys:Ljava/util/Set;

    invoke-interface {p0, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-object v1
.end method

.method public removeKey(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyPair;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TT;>;"
        }
    .end annotation

    .line 217
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/refactor/Rename;->find(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyPair;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/refactor/Rename;->remove(Lcom/reandroid/dex/key/KeyPair;)Lcom/reandroid/dex/key/KeyPair;

    move-result-object p0

    return-object p0
.end method

.method protected renameKey(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 3

    .line 331
    invoke-interface {p1}, Lcom/reandroid/dex/key/Key;->contents()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->uniqueOf(Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object v0

    .line 332
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 333
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/key/Key;

    .line 334
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/refactor/Rename;->getReplace(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 336
    invoke-virtual {p0, p1, v1, v2}, Lcom/reandroid/dex/refactor/Rename;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p1

    goto :goto_0

    :cond_1
    return-object p1
.end method

.method public replaceInKey(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E::",
            "Lcom/reandroid/dex/key/Key;",
            ">(TE;)TE;"
        }
    .end annotation

    .line 251
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/refactor/Rename;->getReplace(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 253
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-ne p0, v1, :cond_0

    .line 254
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/Key;

    return-object p0

    :cond_0
    return-object p1

    .line 259
    :cond_1
    invoke-interface {p1}, Lcom/reandroid/dex/key/Key;->contents()Ljava/util/Iterator;

    move-result-object v0

    .line 260
    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 261
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/key/Key;

    .line 262
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/refactor/Rename;->getReplace(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 264
    invoke-virtual {p0, p1, v1, v2}, Lcom/reandroid/dex/refactor/Rename;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p1

    goto :goto_0

    .line 267
    :cond_3
    invoke-static {p1}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/Key;

    return-object p0
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 270
    invoke-interface {p1, p2, p3}, Lcom/reandroid/dex/key/Key;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .locals 0

    .line 186
    iget-object p0, p0, Lcom/reandroid/dex/refactor/Rename;->keyPairMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    return p0
.end method

.method public toList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TT;>;>;"
        }
    .end annotation

    .line 273
    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/refactor/Rename;->toList(Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public toList(Ljava/util/Comparator;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "-TT;-TT;>;>;)",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TT;>;>;"
        }
    .end annotation

    .line 276
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/Rename;->getKeyPairSet()Ljava/util/Set;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>(Ljava/util/Collection;)V

    if-eqz p1, :cond_0

    .line 278
    invoke-interface {v0, p1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    :cond_0
    return-object v0
.end method

.method public toSmaliString()Ljava/lang/String;
    .locals 0

    .line 416
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->toStringSafe(Lcom/reandroid/dex/smali/SmaliFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 427
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/Rename;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/Rename;->lockedSize()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public unlock(Lcom/reandroid/dex/key/KeyPair;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT;TT;>;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 166
    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyPair;->flip()Lcom/reandroid/dex/key/KeyPair;

    move-result-object v0

    .line 167
    iget-object v1, p0, Lcom/reandroid/dex/refactor/Rename;->lockedKeys:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 168
    iget-object v1, p0, Lcom/reandroid/dex/refactor/Rename;->lockedFlippedKeys:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 169
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/refactor/Rename;->add(Lcom/reandroid/dex/key/KeyPair;)V

    :cond_0
    return-void
.end method

.method public validate(Lcom/reandroid/dex/model/DexClassRepository;)V
    .locals 3

    .line 287
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/Rename;->toList()Ljava/util/List;

    move-result-object v0

    .line 288
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/key/KeyPair;

    .line 289
    invoke-virtual {v1}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object v2

    invoke-virtual {p0, p1, v2}, Lcom/reandroid/dex/refactor/Rename;->containsDeclaration(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/key/Key;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 290
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/refactor/Rename;->lock(Lcom/reandroid/dex/key/KeyPair;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public writeSmali(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 409
    new-instance v0, Lcom/reandroid/dex/smali/SmaliWriter;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/SmaliWriter;-><init>()V

    .line 410
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliWriter;->setWriter(Ljava/io/File;)V

    .line 411
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/refactor/Rename;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 412
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/SmaliWriter;->close()V

    return-void
.end method
