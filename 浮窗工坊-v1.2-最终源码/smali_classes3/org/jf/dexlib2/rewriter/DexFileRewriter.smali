.class public Lorg/jf/dexlib2/rewriter/DexFileRewriter;
.super Ljava/lang/Object;
.source "DexFileRewriter.java"

# interfaces
.implements Lorg/jf/dexlib2/rewriter/Rewriter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jf/dexlib2/rewriter/DexFileRewriter$RewrittenDexFile;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/jf/dexlib2/rewriter/Rewriter<",
        "Lorg/jf/dexlib2/iface/DexFile;",
        ">;"
    }
.end annotation


# instance fields
.field protected final rewriters:Lorg/jf/dexlib2/rewriter/Rewriters;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/rewriter/Rewriters;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Lorg/jf/dexlib2/rewriter/DexFileRewriter;->rewriters:Lorg/jf/dexlib2/rewriter/Rewriters;

    return-void
.end method


# virtual methods
.method public bridge synthetic rewrite(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 44
    check-cast p1, Lorg/jf/dexlib2/iface/DexFile;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/rewriter/DexFileRewriter;->rewrite(Lorg/jf/dexlib2/iface/DexFile;)Lorg/jf/dexlib2/iface/DexFile;

    move-result-object p0

    return-object p0
.end method

.method public rewrite(Lorg/jf/dexlib2/iface/DexFile;)Lorg/jf/dexlib2/iface/DexFile;
    .locals 1

    .line 55
    new-instance v0, Lorg/jf/dexlib2/rewriter/DexFileRewriter$RewrittenDexFile;

    invoke-direct {v0, p0, p1}, Lorg/jf/dexlib2/rewriter/DexFileRewriter$RewrittenDexFile;-><init>(Lorg/jf/dexlib2/rewriter/DexFileRewriter;Lorg/jf/dexlib2/iface/DexFile;)V

    return-object v0
.end method
