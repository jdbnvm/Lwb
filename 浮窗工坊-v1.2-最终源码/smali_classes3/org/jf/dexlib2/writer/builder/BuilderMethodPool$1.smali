.class Lorg/jf/dexlib2/writer/builder/BuilderMethodPool$1;
.super Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection;
.source "BuilderMethodPool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/writer/builder/BuilderMethodPool;->getItems()Ljava/util/Collection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection<",
        "Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/dexlib2/writer/builder/BuilderMethodPool;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/writer/builder/BuilderMethodPool;Ljava/util/Collection;)V
    .locals 0

    .line 120
    iput-object p1, p0, Lorg/jf/dexlib2/writer/builder/BuilderMethodPool$1;->this$0:Lorg/jf/dexlib2/writer/builder/BuilderMethodPool;

    invoke-direct {p0, p2}, Lorg/jf/dexlib2/writer/builder/BuilderMapEntryCollection;-><init>(Ljava/util/Collection;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic getValue(Ljava/lang/Object;)I
    .locals 0

    .line 120
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderMethodPool$1;->getValue(Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;)I

    move-result p0

    return p0
.end method

.method protected getValue(Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;)I
    .locals 0

    .line 122
    iget p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;->index:I

    return p0
.end method

.method protected bridge synthetic setValue(Ljava/lang/Object;I)I
    .locals 0

    .line 120
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;

    invoke-virtual {p0, p1, p2}, Lorg/jf/dexlib2/writer/builder/BuilderMethodPool$1;->setValue(Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;I)I

    move-result p0

    return p0
.end method

.method protected setValue(Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;I)I
    .locals 0

    .line 126
    iget p0, p1, Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;->index:I

    .line 127
    iput p2, p1, Lorg/jf/dexlib2/writer/builder/BuilderMethodReference;->index:I

    return p0
.end method
