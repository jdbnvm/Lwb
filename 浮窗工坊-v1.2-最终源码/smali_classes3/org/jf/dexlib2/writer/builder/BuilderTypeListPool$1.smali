.class Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool$1;
.super Ljava/lang/Object;
.source "BuilderTypeListPool.java"

# interfaces
.implements Ljava/util/function/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool;->internTypeList(Ljava/util/List;)Lorg/jf/dexlib2/writer/builder/BuilderTypeList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Function<",
        "Ljava/lang/CharSequence;",
        "Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool$1;->this$0:Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 69
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool$1;->apply(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object p0

    return-object p0
.end method

.method public apply(Ljava/lang/CharSequence;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;
    .locals 0

    .line 73
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool$1;->this$0:Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderTypeListPool;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderTypePool;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderTypePool;->internType(Ljava/lang/String;)Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object p0

    return-object p0
.end method
