.class public Lcom/reandroid/dex/refactor/RenameBatch;
.super Ljava/lang/Object;
.source "RenameBatch.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliFormat;
.implements Lcom/reandroid/dex/smali/SmaliParser;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/reandroid/dex/smali/SmaliFormat;",
        "Lcom/reandroid/dex/smali/SmaliParser;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/refactor/Rename<",
        "*>;>;"
    }
.end annotation


# instance fields
.field private final renameList:Lcom/reandroid/utils/collection/ArrayCollection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "Lcom/reandroid/dex/refactor/Rename<",
            "*>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/refactor/RenameBatch;->renameList:Lcom/reandroid/utils/collection/ArrayCollection;

    return-void
.end method

.method private getMerged(Lcom/reandroid/dex/smali/SmaliDirective;Lcom/reandroid/dex/key/KeyPair;)Lcom/reandroid/dex/key/KeyPair;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/smali/SmaliDirective;",
            "Lcom/reandroid/dex/key/KeyPair<",
            "**>;)",
            "Lcom/reandroid/dex/key/KeyPair<",
            "**>;"
        }
    .end annotation

    .line 155
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/RenameBatch;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/refactor/Rename;

    .line 156
    invoke-virtual {v0}, Lcom/reandroid/dex/refactor/Rename;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v1

    .line 157
    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->CLASS:Lcom/reandroid/dex/smali/SmaliDirective;

    if-eq p1, v2, :cond_1

    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->CLASS:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne v1, v2, :cond_1

    .line 158
    invoke-virtual {v0, p2}, Lcom/reandroid/dex/refactor/Rename;->apply(Lcom/reandroid/dex/key/KeyPair;)Lcom/reandroid/dex/key/KeyPair;

    move-result-object p2

    :cond_1
    if-ne v1, p1, :cond_0

    .line 161
    invoke-static {p2}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/reandroid/dex/key/KeyPair;

    invoke-virtual {v0, p2}, Lcom/reandroid/dex/refactor/Rename;->mergeRename(Lcom/reandroid/dex/key/KeyPair;)Lcom/reandroid/dex/key/KeyPair;

    move-result-object p2

    goto :goto_0

    :cond_2
    return-object p2
.end method

.method private getMerged(Lcom/reandroid/dex/smali/SmaliDirective;)Lcom/reandroid/dex/refactor/Rename;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/smali/SmaliDirective;",
            ")",
            "Lcom/reandroid/dex/refactor/Rename<",
            "*>;"
        }
    .end annotation

    .line 140
    sget-object v0, Lcom/reandroid/dex/refactor/RenameFactory;->DEFAULT_FACTORY:Lcom/reandroid/dex/refactor/RenameFactory;

    invoke-interface {v0, p1}, Lcom/reandroid/dex/refactor/RenameFactory;->createRename(Lcom/reandroid/dex/smali/SmaliDirective;)Lcom/reandroid/dex/refactor/Rename;

    move-result-object v0

    .line 141
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/refactor/RenameBatch;->iterator(Lcom/reandroid/dex/smali/SmaliDirective;)Ljava/util/Iterator;

    move-result-object v1

    .line 142
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 143
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/refactor/Rename;

    .line 144
    invoke-virtual {v2}, Lcom/reandroid/dex/refactor/Rename;->toList()Ljava/util/List;

    move-result-object v2

    .line 145
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/KeyPair;

    .line 146
    invoke-direct {p0, p1, v3}, Lcom/reandroid/dex/refactor/RenameBatch;->getMerged(Lcom/reandroid/dex/smali/SmaliDirective;Lcom/reandroid/dex/key/KeyPair;)Lcom/reandroid/dex/key/KeyPair;

    move-result-object v3

    .line 147
    invoke-virtual {v0, v3}, Lcom/reandroid/dex/refactor/Rename;->contains(Lcom/reandroid/dex/key/KeyPair;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 148
    invoke-static {v3}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/KeyPair;

    invoke-virtual {v0, v3}, Lcom/reandroid/dex/refactor/Rename;->add(Lcom/reandroid/dex/key/KeyPair;)V

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method static synthetic lambda$iterator$0(Lcom/reandroid/dex/smali/SmaliDirective;Lcom/reandroid/dex/refactor/Rename;)Z
    .locals 0

    .line 78
    invoke-virtual {p1}, Lcom/reandroid/dex/refactor/Rename;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p1

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public add(Lcom/reandroid/dex/refactor/Rename;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/refactor/Rename<",
            "*>;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 59
    iget-object v0, p0, Lcom/reandroid/dex/refactor/RenameBatch;->renameList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->containsExact(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 60
    iget-object p0, p0, Lcom/reandroid/dex/refactor/RenameBatch;->renameList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public addAll(Ljava/lang/Iterable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/reandroid/dex/refactor/Rename<",
            "*>;>;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    if-eq p1, p0, :cond_0

    .line 65
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/refactor/RenameBatch;->addAll(Ljava/util/Iterator;)V

    :cond_0
    return-void
.end method

.method public addAll(Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/refactor/Rename<",
            "*>;>;)V"
        }
    .end annotation

    .line 69
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 70
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/refactor/Rename;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/refactor/RenameBatch;->add(Lcom/reandroid/dex/refactor/Rename;)V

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

    .line 169
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/RenameBatch;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 172
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "types = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->CLASS:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/refactor/RenameBatch;->sizeOf(Lcom/reandroid/dex/smali/SmaliDirective;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->CLASS:Lcom/reandroid/dex/smali/SmaliDirective;

    .line 173
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/refactor/RenameBatch;->sizeOfLocked(Lcom/reandroid/dex/smali/SmaliDirective;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 172
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;)V

    .line 174
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "fields = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->FIELD:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/refactor/RenameBatch;->sizeOf(Lcom/reandroid/dex/smali/SmaliDirective;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->FIELD:Lcom/reandroid/dex/smali/SmaliDirective;

    .line 175
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/refactor/RenameBatch;->sizeOfLocked(Lcom/reandroid/dex/smali/SmaliDirective;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    .line 174
    invoke-virtual {p1, v0, v2}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;Z)V

    .line 176
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "methods = "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/reandroid/dex/smali/SmaliDirective;->METHOD:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-virtual {p0, v3}, Lcom/reandroid/dex/refactor/RenameBatch;->sizeOf(Lcom/reandroid/dex/smali/SmaliDirective;)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->METHOD:Lcom/reandroid/dex/smali/SmaliDirective;

    .line 177
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/refactor/RenameBatch;->sizeOfLocked(Lcom/reandroid/dex/smali/SmaliDirective;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 176
    invoke-virtual {p1, v0, v2}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;Z)V

    .line 178
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 179
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/RenameBatch;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/refactor/Rename;

    .line 180
    invoke-virtual {v0}, Lcom/reandroid/dex/refactor/Rename;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 181
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/refactor/Rename;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 182
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public apply(Lcom/reandroid/dex/model/DexClassRepository;)I
    .locals 2

    .line 189
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/RenameBatch;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/refactor/Rename;

    .line 190
    invoke-virtual {v1, p1}, Lcom/reandroid/dex/refactor/Rename;->apply(Lcom/reandroid/dex/model/DexClassRepository;)I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public apply(Lcom/reandroid/dex/refactor/Rename;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/refactor/Rename<",
            "*>;)I"
        }
    .end annotation

    .line 195
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/RenameBatch;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/dex/refactor/Rename;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 199
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/RenameBatch;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/refactor/Rename;

    .line 200
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/refactor/Rename;->apply(Lcom/reandroid/dex/refactor/Rename;)I

    move-result v0

    add-int/2addr v1, v0

    goto :goto_0

    :cond_0
    return v1
.end method

.method public apply(Lcom/reandroid/dex/key/KeyPair;)Lcom/reandroid/dex/key/KeyPair;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/KeyPair<",
            "**>;)",
            "Lcom/reandroid/dex/key/KeyPair<",
            "**>;"
        }
    .end annotation

    .line 205
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/RenameBatch;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/refactor/Rename;

    .line 206
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/refactor/Rename;->apply(Lcom/reandroid/dex/key/KeyPair;)Lcom/reandroid/dex/key/KeyPair;

    move-result-object p1

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method public flip()Lcom/reandroid/dex/refactor/RenameBatch;
    .locals 2

    .line 131
    new-instance v0, Lcom/reandroid/dex/refactor/RenameBatch;

    invoke-direct {v0}, Lcom/reandroid/dex/refactor/RenameBatch;-><init>()V

    .line 132
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/RenameBatch;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/refactor/Rename;

    .line 133
    invoke-virtual {v1}, Lcom/reandroid/dex/refactor/Rename;->flip()Lcom/reandroid/dex/refactor/Rename;

    move-result-object v1

    .line 134
    invoke-virtual {v0, v1}, Lcom/reandroid/dex/refactor/RenameBatch;->apply(Lcom/reandroid/dex/refactor/Rename;)I

    .line 135
    invoke-virtual {v0, v1}, Lcom/reandroid/dex/refactor/RenameBatch;->add(Lcom/reandroid/dex/refactor/Rename;)V

    goto :goto_0

    .line 137
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/refactor/RenameBatch;->merge()Lcom/reandroid/dex/refactor/RenameBatch;

    move-result-object p0

    return-object p0
.end method

.method public get(I)Lcom/reandroid/dex/refactor/Rename;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/reandroid/dex/refactor/Rename<",
            "*>;"
        }
    .end annotation

    .line 56
    iget-object p0, p0, Lcom/reandroid/dex/refactor/RenameBatch;->renameList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/refactor/Rename;

    return-object p0
.end method

.method public getFirst(Ljava/lang/Class;)Lcom/reandroid/dex/refactor/Rename;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/dex/refactor/Rename<",
            "*>;>(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 84
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/refactor/RenameBatch;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->getFirst(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/refactor/Rename;

    return-object p0
.end method

.method public isEmpty()Z
    .locals 1

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/RenameBatch;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/refactor/Rename;

    .line 46
    invoke-virtual {v0}, Lcom/reandroid/dex/refactor/Rename;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/refactor/Rename<",
            "*>;>;"
        }
    .end annotation

    .line 75
    iget-object p0, p0, Lcom/reandroid/dex/refactor/RenameBatch;->renameList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->clonedIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(Lcom/reandroid/dex/smali/SmaliDirective;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/smali/SmaliDirective;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/refactor/Rename<",
            "*>;>;"
        }
    .end annotation

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/RenameBatch;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/refactor/RenameBatch$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/refactor/RenameBatch$$ExternalSyntheticLambda1;-><init>(Lcom/reandroid/dex/smali/SmaliDirective;)V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(Ljava/lang/Class;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/dex/refactor/Rename<",
            "*>;>(",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/RenameBatch;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public merge()Lcom/reandroid/dex/refactor/RenameBatch;
    .locals 2

    .line 123
    new-instance v0, Lcom/reandroid/dex/refactor/RenameBatch;

    invoke-direct {v0}, Lcom/reandroid/dex/refactor/RenameBatch;-><init>()V

    .line 124
    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->CLASS:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-direct {p0, v1}, Lcom/reandroid/dex/refactor/RenameBatch;->getMerged(Lcom/reandroid/dex/smali/SmaliDirective;)Lcom/reandroid/dex/refactor/Rename;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/refactor/RenameBatch;->add(Lcom/reandroid/dex/refactor/Rename;)V

    .line 125
    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->FIELD:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-direct {p0, v1}, Lcom/reandroid/dex/refactor/RenameBatch;->getMerged(Lcom/reandroid/dex/smali/SmaliDirective;)Lcom/reandroid/dex/refactor/Rename;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/refactor/RenameBatch;->add(Lcom/reandroid/dex/refactor/Rename;)V

    .line 126
    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->METHOD:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-direct {p0, v1}, Lcom/reandroid/dex/refactor/RenameBatch;->getMerged(Lcom/reandroid/dex/smali/SmaliDirective;)Lcom/reandroid/dex/refactor/Rename;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/refactor/RenameBatch;->add(Lcom/reandroid/dex/refactor/Rename;)V

    .line 127
    invoke-virtual {v0}, Lcom/reandroid/dex/refactor/RenameBatch;->removeEmptyRenames()V

    return-object v0
.end method

.method public parse(Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 215
    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/dex/refactor/RenameBatch;->parse(Lcom/reandroid/dex/refactor/RenameFactory;Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/smali/SmaliReader;)V

    return-void
.end method

.method public parse(Lcom/reandroid/dex/refactor/RenameFactory;Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 220
    invoke-virtual {p3}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 221
    :goto_0
    invoke-virtual {p3}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 222
    invoke-static {p1, p2, p3}, Lcom/reandroid/dex/refactor/Rename;->read(Lcom/reandroid/dex/refactor/RenameFactory;Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/refactor/Rename;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/refactor/RenameBatch;->add(Lcom/reandroid/dex/refactor/Rename;)V

    .line 223
    invoke-virtual {p3}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    goto :goto_0

    :cond_0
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

    .line 212
    invoke-virtual {p0, v0, v0, p1}, Lcom/reandroid/dex/refactor/RenameBatch;->parse(Lcom/reandroid/dex/refactor/RenameFactory;Lcom/reandroid/dex/model/DexClassRepository;Lcom/reandroid/dex/smali/SmaliReader;)V

    return-void
.end method

.method public removeEmptyRenames()V
    .locals 1

    .line 90
    new-instance v0, Lcom/reandroid/dex/refactor/RenameBatch$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/refactor/RenameBatch$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/refactor/RenameBatch;->removeIf(Ljava/util/function/Predicate;)V

    return-void
.end method

.method public removeIf(Ljava/util/function/Predicate;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/refactor/Rename<",
            "*>;>;)V"
        }
    .end annotation

    .line 87
    iget-object p0, p0, Lcom/reandroid/dex/refactor/RenameBatch;->renameList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
.end method

.method public size()I
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/reandroid/dex/refactor/RenameBatch;->renameList:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p0

    return p0
.end method

.method public sizeOf(Lcom/reandroid/dex/smali/SmaliDirective;)I
    .locals 1

    .line 108
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/refactor/RenameBatch;->iterator(Lcom/reandroid/dex/smali/SmaliDirective;)Ljava/util/Iterator;

    move-result-object p0

    const/4 p1, 0x0

    .line 109
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 110
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/refactor/Rename;

    invoke-virtual {v0}, Lcom/reandroid/dex/refactor/Rename;->size()I

    move-result v0

    add-int/2addr p1, v0

    goto :goto_0

    :cond_0
    return p1
.end method

.method public sizeOfLocked(Lcom/reandroid/dex/smali/SmaliDirective;)I
    .locals 1

    .line 116
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/refactor/RenameBatch;->iterator(Lcom/reandroid/dex/smali/SmaliDirective;)Ljava/util/Iterator;

    move-result-object p0

    const/4 p1, 0x0

    .line 117
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 118
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/refactor/Rename;

    invoke-virtual {v0}, Lcom/reandroid/dex/refactor/Rename;->lockedSize()I

    move-result v0

    add-int/2addr p1, v0

    goto :goto_0

    :cond_0
    return p1
.end method

.method public toSmaliString()Ljava/lang/String;
    .locals 0

    .line 234
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->toStringSafe(Lcom/reandroid/dex/smali/SmaliFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 238
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "size="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/RenameBatch;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", types="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->CLASS:Lcom/reandroid/dex/smali/SmaliDirective;

    .line 239
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/refactor/RenameBatch;->sizeOf(Lcom/reandroid/dex/smali/SmaliDirective;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->CLASS:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/refactor/RenameBatch;->sizeOfLocked(Lcom/reandroid/dex/smali/SmaliDirective;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", fields="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->FIELD:Lcom/reandroid/dex/smali/SmaliDirective;

    .line 240
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/refactor/RenameBatch;->sizeOf(Lcom/reandroid/dex/smali/SmaliDirective;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->FIELD:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/refactor/RenameBatch;->sizeOfLocked(Lcom/reandroid/dex/smali/SmaliDirective;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", methods="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->METHOD:Lcom/reandroid/dex/smali/SmaliDirective;

    .line 241
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/refactor/RenameBatch;->sizeOf(Lcom/reandroid/dex/smali/SmaliDirective;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->METHOD:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/refactor/RenameBatch;->sizeOfLocked(Lcom/reandroid/dex/smali/SmaliDirective;)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public totalLockedSize()I
    .locals 2

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/RenameBatch;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/refactor/Rename;

    .line 102
    invoke-virtual {v1}, Lcom/reandroid/dex/refactor/Rename;->lockedSize()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public totalSize()I
    .locals 2

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/dex/refactor/RenameBatch;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/refactor/Rename;

    .line 95
    invoke-virtual {v1}, Lcom/reandroid/dex/refactor/Rename;->size()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public writeSmali(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 227
    new-instance v0, Lcom/reandroid/dex/smali/SmaliWriter;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/SmaliWriter;-><init>()V

    .line 228
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliWriter;->setWriter(Ljava/io/File;)V

    .line 229
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/refactor/RenameBatch;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 230
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/SmaliWriter;->close()V

    return-void
.end method
