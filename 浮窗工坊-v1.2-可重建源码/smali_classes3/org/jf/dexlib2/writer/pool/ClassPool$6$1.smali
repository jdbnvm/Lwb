.class Lorg/jf/dexlib2/writer/pool/ClassPool$6$1;
.super Ljava/lang/Object;
.source "ClassPool.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/writer/pool/ClassPool$6;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/util/Map$Entry<",
        "Lorg/jf/dexlib2/writer/pool/PoolClassDef;",
        "Ljava/lang/Integer;",
        ">;>;"
    }
.end annotation


# instance fields
.field iter:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Lorg/jf/dexlib2/writer/pool/PoolClassDef;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$1:Lorg/jf/dexlib2/writer/pool/ClassPool$6;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/writer/pool/ClassPool$6;)V
    .locals 0

    .line 578
    iput-object p1, p0, Lorg/jf/dexlib2/writer/pool/ClassPool$6$1;->this$1:Lorg/jf/dexlib2/writer/pool/ClassPool$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 579
    iget-object p1, p1, Lorg/jf/dexlib2/writer/pool/ClassPool$6;->this$0:Lorg/jf/dexlib2/writer/pool/ClassPool;

    iget-object p1, p1, Lorg/jf/dexlib2/writer/pool/ClassPool;->internedItems:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/writer/pool/ClassPool$6$1;->iter:Ljava/util/Iterator;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 0

    .line 582
    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/ClassPool$6$1;->iter:Ljava/util/Iterator;

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 0

    .line 578
    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/pool/ClassPool$6$1;->next()Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method public next()Ljava/util/Map$Entry;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map$Entry<",
            "Lorg/jf/dexlib2/writer/pool/PoolClassDef;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 586
    new-instance v0, Lorg/jf/dexlib2/writer/pool/ClassPool$1MapEntry;

    iget-object v1, p0, Lorg/jf/dexlib2/writer/pool/ClassPool$6$1;->this$1:Lorg/jf/dexlib2/writer/pool/ClassPool$6;

    iget-object v1, v1, Lorg/jf/dexlib2/writer/pool/ClassPool$6;->this$0:Lorg/jf/dexlib2/writer/pool/ClassPool;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/pool/ClassPool$6$1;->iter:Ljava/util/Iterator;

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/writer/pool/PoolClassDef;

    invoke-direct {v0, v1, p0}, Lorg/jf/dexlib2/writer/pool/ClassPool$1MapEntry;-><init>(Lorg/jf/dexlib2/writer/pool/ClassPool;Lorg/jf/dexlib2/writer/pool/PoolClassDef;)V

    return-object v0
.end method

.method public remove()V
    .locals 0

    .line 590
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method
