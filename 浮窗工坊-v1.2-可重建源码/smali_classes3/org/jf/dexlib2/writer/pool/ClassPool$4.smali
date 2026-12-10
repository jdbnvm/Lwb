.class Lorg/jf/dexlib2/writer/pool/ClassPool$4;
.super Lorg/jf/util/AbstractForwardSequentialList;
.source "ClassPool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/writer/pool/ClassPool;->getParameterAnnotations(Lorg/jf/dexlib2/writer/pool/PoolMethod;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/util/AbstractForwardSequentialList<",
        "Ljava/util/Set<",
        "+",
        "Lorg/jf/dexlib2/iface/Annotation;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/dexlib2/writer/pool/ClassPool;

.field final synthetic val$parameters:Ljava/util/List;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/writer/pool/ClassPool;Ljava/util/List;)V
    .locals 0

    .line 394
    iput-object p1, p0, Lorg/jf/dexlib2/writer/pool/ClassPool$4;->this$0:Lorg/jf/dexlib2/writer/pool/ClassPool;

    iput-object p2, p0, Lorg/jf/dexlib2/writer/pool/ClassPool$4;->val$parameters:Ljava/util/List;

    invoke-direct {p0}, Lorg/jf/util/AbstractForwardSequentialList;-><init>()V

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/iface/Annotation;",
            ">;>;"
        }
    .end annotation

    .line 398
    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/ClassPool$4;->val$parameters:Ljava/util/List;

    invoke-static {}, Lorg/jf/dexlib2/writer/pool/ClassPool;->access$000()Ljava/util/function/Function;

    move-result-object v0

    invoke-static {p0, v0}, Lorg/jf/util/collection/Iterables;->transform(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/lang/Iterable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .locals 0

    .line 402
    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/ClassPool$4;->val$parameters:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method
