.class public Lorg/jf/dexlib2/rewriter/AnnotationElementRewriter$RewrittenAnnotationElement;
.super Lorg/jf/dexlib2/base/BaseAnnotationElement;
.source "AnnotationElementRewriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/rewriter/AnnotationElementRewriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "RewrittenAnnotationElement"
.end annotation


# instance fields
.field protected annotationElement:Lorg/jf/dexlib2/iface/AnnotationElement;

.field final synthetic this$0:Lorg/jf/dexlib2/rewriter/AnnotationElementRewriter;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/rewriter/AnnotationElementRewriter;Lorg/jf/dexlib2/iface/AnnotationElement;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lorg/jf/dexlib2/rewriter/AnnotationElementRewriter$RewrittenAnnotationElement;->this$0:Lorg/jf/dexlib2/rewriter/AnnotationElementRewriter;

    invoke-direct {p0}, Lorg/jf/dexlib2/base/BaseAnnotationElement;-><init>()V

    .line 58
    iput-object p2, p0, Lorg/jf/dexlib2/rewriter/AnnotationElementRewriter$RewrittenAnnotationElement;->annotationElement:Lorg/jf/dexlib2/iface/AnnotationElement;

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 0

    .line 62
    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/AnnotationElementRewriter$RewrittenAnnotationElement;->annotationElement:Lorg/jf/dexlib2/iface/AnnotationElement;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/AnnotationElement;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getValue()Lorg/jf/dexlib2/iface/value/EncodedValue;
    .locals 1

    .line 66
    iget-object v0, p0, Lorg/jf/dexlib2/rewriter/AnnotationElementRewriter$RewrittenAnnotationElement;->this$0:Lorg/jf/dexlib2/rewriter/AnnotationElementRewriter;

    iget-object v0, v0, Lorg/jf/dexlib2/rewriter/AnnotationElementRewriter;->rewriters:Lorg/jf/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lorg/jf/dexlib2/rewriter/Rewriters;->getEncodedValueRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/AnnotationElementRewriter$RewrittenAnnotationElement;->annotationElement:Lorg/jf/dexlib2/iface/AnnotationElement;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/AnnotationElement;->getValue()Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object p0

    invoke-interface {v0, p0}, Lorg/jf/dexlib2/rewriter/Rewriter;->rewrite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/iface/value/EncodedValue;

    return-object p0
.end method
