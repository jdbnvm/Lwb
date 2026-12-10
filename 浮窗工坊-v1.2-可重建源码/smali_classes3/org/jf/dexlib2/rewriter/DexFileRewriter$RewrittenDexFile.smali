.class public Lorg/jf/dexlib2/rewriter/DexFileRewriter$RewrittenDexFile;
.super Ljava/lang/Object;
.source "DexFileRewriter.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/DexFile;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/rewriter/DexFileRewriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "RewrittenDexFile"
.end annotation


# instance fields
.field protected final dexFile:Lorg/jf/dexlib2/iface/DexFile;

.field private final markerList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/extra/DexMarker;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/jf/dexlib2/rewriter/DexFileRewriter;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/rewriter/DexFileRewriter;Lorg/jf/dexlib2/iface/DexFile;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lorg/jf/dexlib2/rewriter/DexFileRewriter$RewrittenDexFile;->this$0:Lorg/jf/dexlib2/rewriter/DexFileRewriter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput-object p2, p0, Lorg/jf/dexlib2/rewriter/DexFileRewriter$RewrittenDexFile;->dexFile:Lorg/jf/dexlib2/iface/DexFile;

    .line 65
    new-instance p1, Ljava/util/ArrayList;

    invoke-interface {p2}, Lorg/jf/dexlib2/iface/DexFile;->getMarkers()Ljava/util/List;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lorg/jf/dexlib2/rewriter/DexFileRewriter$RewrittenDexFile;->markerList:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getClasses()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/iface/ClassDef;",
            ">;"
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lorg/jf/dexlib2/rewriter/DexFileRewriter$RewrittenDexFile;->this$0:Lorg/jf/dexlib2/rewriter/DexFileRewriter;

    iget-object v0, v0, Lorg/jf/dexlib2/rewriter/DexFileRewriter;->rewriters:Lorg/jf/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lorg/jf/dexlib2/rewriter/Rewriters;->getClassDefRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/DexFileRewriter$RewrittenDexFile;->dexFile:Lorg/jf/dexlib2/iface/DexFile;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/DexFile;->getClasses()Ljava/util/Set;

    move-result-object p0

    invoke-static {v0, p0}, Lorg/jf/dexlib2/rewriter/RewriterUtils;->rewriteSet(Lorg/jf/dexlib2/rewriter/Rewriter;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getMarkers()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/extra/DexMarker;",
            ">;"
        }
    .end annotation

    .line 70
    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/DexFileRewriter$RewrittenDexFile;->markerList:Ljava/util/List;

    return-object p0
.end method

.method public getOpcodes()Lorg/jf/dexlib2/Opcodes;
    .locals 0

    .line 81
    iget-object p0, p0, Lorg/jf/dexlib2/rewriter/DexFileRewriter$RewrittenDexFile;->dexFile:Lorg/jf/dexlib2/iface/DexFile;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/DexFile;->getOpcodes()Lorg/jf/dexlib2/Opcodes;

    move-result-object p0

    return-object p0
.end method
