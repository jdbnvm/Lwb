.class Lorg/jf/dexlib2/immutable/ImmutableClassDef$2;
.super Ljava/util/AbstractCollection;
.source "ImmutableClassDef.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/immutable/ImmutableClassDef;->getMethods()Ljava/util/Collection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractCollection<",
        "Lorg/jf/dexlib2/immutable/ImmutableMethod;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/dexlib2/immutable/ImmutableClassDef;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/immutable/ImmutableClassDef;)V
    .locals 0

    .line 208
    iput-object p1, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef$2;->this$0:Lorg/jf/dexlib2/immutable/ImmutableClassDef;

    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/jf/dexlib2/immutable/ImmutableMethod;",
            ">;"
        }
    .end annotation

    .line 212
    iget-object v0, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef$2;->this$0:Lorg/jf/dexlib2/immutable/ImmutableClassDef;

    iget-object v0, v0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->directMethods:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef$2;->this$0:Lorg/jf/dexlib2/immutable/ImmutableClassDef;

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->virtualMethods:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {v0, p0}, Lorg/jf/util/collection/Iterables;->concat(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .locals 1

    .line 216
    iget-object v0, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef$2;->this$0:Lorg/jf/dexlib2/immutable/ImmutableClassDef;

    iget-object v0, v0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->directMethods:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef$2;->this$0:Lorg/jf/dexlib2/immutable/ImmutableClassDef;

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->virtualMethods:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method
