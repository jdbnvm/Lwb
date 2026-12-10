.class public Lcom/reandroid/dex/smali/model/SmaliSet;
.super Lcom/reandroid/dex/smali/model/Smali;
.source "SmaliSet.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/smali/model/SmaliSet$SmaliSetMonitor;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/smali/model/Smali;",
        ">",
        "Lcom/reandroid/dex/smali/model/Smali;"
    }
.end annotation


# instance fields
.field private final body:Lcom/reandroid/utils/collection/ArrayCollection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$LY5NLqMtBZCh0pS0_LQltk99MPQ(Ljava/lang/Class;Ljava/lang/Object;)Z
    .locals 0

    invoke-virtual {p0, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>()V
    .locals 2

    .line 32
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/Smali;-><init>()V

    .line 33
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliSet;->body:Lcom/reandroid/utils/collection/ArrayCollection;

    .line 34
    new-instance v1, Lcom/reandroid/dex/smali/model/SmaliSet$SmaliSetMonitor;

    invoke-direct {v1, p0}, Lcom/reandroid/dex/smali/model/SmaliSet$SmaliSetMonitor;-><init>(Lcom/reandroid/dex/smali/model/SmaliSet;)V

    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->setMonitor(Lcom/reandroid/utils/collection/ArrayCollection$Monitor;)V

    return-void
.end method


# virtual methods
.method public add(ILcom/reandroid/dex/smali/model/Smali;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)V"
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 84
    invoke-virtual {p2}, Lcom/reandroid/dex/smali/model/Smali;->getParent()Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v0

    if-nez v0, :cond_0

    .line 85
    invoke-virtual {p2, p0}, Lcom/reandroid/dex/smali/model/Smali;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    .line 87
    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSet;->body:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/utils/collection/ArrayCollection;->add(ILjava/lang/Object;)V

    return-void
.end method

.method public add(Lcom/reandroid/dex/smali/model/Smali;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 78
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/Smali;->getParent()Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v0

    if-nez v0, :cond_0

    .line 79
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/model/Smali;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    .line 81
    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSet;->body:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public addAll(Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+TT;>;)V"
        }
    .end annotation

    .line 90
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 91
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/model/Smali;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliSet;->add(Lcom/reandroid/dex/smali/model/Smali;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 127
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendAllWithDoubleNewLine(Ljava/util/Iterator;)V

    return-void
.end method

.method public clear()V
    .locals 3

    .line 110
    iget-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliSet;->body:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/smali/model/Smali;

    const/4 v2, 0x0

    .line 111
    invoke-virtual {v1, v2}, Lcom/reandroid/dex/smali/model/Smali;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    goto :goto_0

    .line 113
    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSet;->body:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->clear()V

    return-void
.end method

.method public contains(Lcom/reandroid/dex/smali/model/Smali;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    .line 95
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSet;->body:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method createNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/Smali;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/smali/SmaliReader;",
            ")TT;"
        }
    .end annotation

    .line 148
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Method not implemented"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public get(I)Lcom/reandroid/dex/smali/model/Smali;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 75
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSet;->body:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/smali/model/Smali;

    return-object p0
.end method

.method public indexOf(Lcom/reandroid/dex/smali/model/Smali;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)I"
        }
    .end annotation

    .line 69
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSet;->body:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOf(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public indexOfIdentity(Lcom/reandroid/dex/smali/model/Smali;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)I"
        }
    .end annotation

    .line 72
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSet;->body:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->indexOfExact(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isEmpty()Z
    .locals 0

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSet;->size()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 38
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSet;->body:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(I)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 41
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSet;->body:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator(I)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(ILjava/lang/Class;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T2:",
            "Ljava/lang/Object;",
            ">(I",
            "Ljava/lang/Class<",
            "TT2;>;)",
            "Ljava/util/Iterator<",
            "TT2;>;"
        }
    .end annotation

    .line 47
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSet;->body:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator(I)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0, p2}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(Ljava/lang/Class;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T2:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT2;>;)",
            "Ljava/util/Iterator<",
            "TT2;>;"
        }
    .end annotation

    .line 44
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSet;->body:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method onAdded(Lcom/reandroid/dex/smali/model/Smali;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 122
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/model/Smali;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    :cond_0
    return-void
.end method

.method onRemoved(Lcom/reandroid/dex/smali/model/Smali;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    const/4 p0, 0x0

    .line 117
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/model/Smali;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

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

    .line 132
    :goto_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliSet;->parseNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 133
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method public parseNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/Smali;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/smali/SmaliReader;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 137
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 140
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliSet;->createNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 142
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliSet;->add(Lcom/reandroid/dex/smali/model/Smali;)Z

    .line 143
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/Smali;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    :cond_1
    return-object v0
.end method

.method public remove(I)Lcom/reandroid/dex/smali/model/Smali;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 101
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSet;->body:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->remove(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/smali/model/Smali;

    return-object p0
.end method

.method public remove(Lcom/reandroid/dex/smali/model/Smali;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    .line 98
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSet;->body:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->remove(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public removeIf(Ljava/util/function/Predicate;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-TT;>;)Z"
        }
    .end annotation

    .line 104
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSet;->body:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->removeIf(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public removeInstances(Ljava/lang/Class;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)Z"
        }
    .end annotation

    .line 107
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSet;->body:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliSet$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliSet$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->removeIf(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public reversedIterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 50
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSet;->body:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->reversedIterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public reversedIterator(I)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 53
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSet;->body:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->reversedIterator(I)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public reversedIterator(ILjava/lang/Class;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T2:",
            "Ljava/lang/Object;",
            ">(I",
            "Ljava/lang/Class<",
            "TT2;>;)",
            "Ljava/util/Iterator<",
            "TT2;>;"
        }
    .end annotation

    .line 59
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSet;->body:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;->reversedIterator(I)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0, p2}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public reversedIterator(Ljava/lang/Class;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T2:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT2;>;)",
            "Ljava/util/Iterator<",
            "TT2;>;"
        }
    .end annotation

    .line 56
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSet;->body:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->reversedIterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSet;->body:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p0

    return p0
.end method
