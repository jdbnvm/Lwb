.class Lorg/jf/util/ImmutableConverter$3;
.super Ljava/lang/Object;
.source "ImmutableConverter.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/util/ImmutableConverter;->toSortedSet(Ljava/lang/Iterable;)Lorg/jf/util/collection/ArraySet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TImmutableItem;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/util/ImmutableConverter;

.field final synthetic val$iter:Ljava/util/Iterator;


# direct methods
.method constructor <init>(Lorg/jf/util/ImmutableConverter;Ljava/util/Iterator;)V
    .locals 0

    .line 138
    iput-object p1, p0, Lorg/jf/util/ImmutableConverter$3;->this$0:Lorg/jf/util/ImmutableConverter;

    iput-object p2, p0, Lorg/jf/util/ImmutableConverter$3;->val$iter:Ljava/util/Iterator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 0

    .line 139
    iget-object p0, p0, Lorg/jf/util/ImmutableConverter$3;->val$iter:Ljava/util/Iterator;

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0
.end method

.method public next()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TImmutableItem;"
        }
    .end annotation

    .line 140
    iget-object v0, p0, Lorg/jf/util/ImmutableConverter$3;->this$0:Lorg/jf/util/ImmutableConverter;

    iget-object p0, p0, Lorg/jf/util/ImmutableConverter$3;->val$iter:Ljava/util/Iterator;

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Lorg/jf/util/ImmutableConverter;->makeImmutable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public remove()V
    .locals 0

    .line 141
    iget-object p0, p0, Lorg/jf/util/ImmutableConverter$3;->val$iter:Ljava/util/Iterator;

    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    return-void
.end method
