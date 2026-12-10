.class Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSetPool$1;
.super Ljava/lang/Object;
.source "BuilderAnnotationSetPool.java"

# interfaces
.implements Ljava/util/function/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSetPool;->internAnnotationSet(Ljava/util/Set;)Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Function<",
        "Lorg/jf/dexlib2/iface/Annotation;",
        "Lorg/jf/dexlib2/writer/builder/BuilderAnnotation;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSetPool;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSetPool;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSetPool$1;->this$0:Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSetPool;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 72
    check-cast p1, Lorg/jf/dexlib2/iface/Annotation;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSetPool$1;->apply(Lorg/jf/dexlib2/iface/Annotation;)Lorg/jf/dexlib2/writer/builder/BuilderAnnotation;

    move-result-object p0

    return-object p0
.end method

.method public apply(Lorg/jf/dexlib2/iface/Annotation;)Lorg/jf/dexlib2/writer/builder/BuilderAnnotation;
    .locals 0

    .line 76
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSetPool$1;->this$0:Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSetPool;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderAnnotationSetPool;->dexBuilder:Lorg/jf/dexlib2/writer/builder/DexBuilder;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/DexBuilder;->annotationSection:Lorg/jf/dexlib2/writer/AnnotationSection;

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderAnnotationPool;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderAnnotationPool;->internAnnotation(Lorg/jf/dexlib2/iface/Annotation;)Lorg/jf/dexlib2/writer/builder/BuilderAnnotation;

    move-result-object p0

    return-object p0
.end method
