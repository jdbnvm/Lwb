.class Lorg/jf/dexlib2/writer/builder/BuilderTypePool$1;
.super Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection;
.source "BuilderTypePool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/writer/builder/BuilderTypePool;->getItems()Ljava/util/Collection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection<",
        "Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/dexlib2/writer/builder/BuilderTypePool;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/writer/builder/BuilderTypePool;Ljava/util/Collection;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lorg/jf/dexlib2/writer/builder/BuilderTypePool$1;->this$0:Lorg/jf/dexlib2/writer/builder/BuilderTypePool;

    invoke-direct {p0, p2}, Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection;-><init>(Ljava/util/Collection;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic getValue(Ljava/lang/Object;)I
    .locals 0

    .line 91
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderTypePool$1;->getValue(Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;)I

    move-result p0

    return p0
.end method

.method protected getValue(Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;)I
    .locals 0

    .line 93
    iget p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;->index:I

    return p0
.end method

.method protected bridge synthetic setValue(Ljava/lang/Object;I)I
    .locals 0

    .line 91
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    invoke-virtual {p0, p1, p2}, Lorg/jf/dexlib2/writer/builder/BuilderTypePool$1;->setValue(Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;I)I

    move-result p0

    return p0
.end method

.method protected setValue(Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;I)I
    .locals 0

    .line 97
    iget p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;->index:I

    .line 98
    iput p2, p1, Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;->index:I

    return p0
.end method
