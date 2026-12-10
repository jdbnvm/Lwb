.class public Lcom/reandroid/apk/DecodeFilter;
.super Ljava/lang/Object;
.source "DecodeFilter.java"


# instance fields
.field private final mExcludePaths:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/reandroid/apk/DecodeFilter;->mExcludePaths:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public addExclude(Ljava/lang/String;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 28
    iget-object p0, p0, Lcom/reandroid/apk/DecodeFilter;->mExcludePaths:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public isExcluded(Ljava/lang/String;)Z
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/reandroid/apk/DecodeFilter;->mExcludePaths:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method
