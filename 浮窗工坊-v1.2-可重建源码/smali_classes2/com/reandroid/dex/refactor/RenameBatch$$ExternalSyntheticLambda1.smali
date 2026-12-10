.class public final synthetic Lcom/reandroid/dex/refactor/RenameBatch$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/smali/SmaliDirective;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/smali/SmaliDirective;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/refactor/RenameBatch$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/dex/smali/SmaliDirective;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/dex/refactor/RenameBatch$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/dex/smali/SmaliDirective;

    check-cast p1, Lcom/reandroid/dex/refactor/Rename;

    invoke-static {p0, p1}, Lcom/reandroid/dex/refactor/RenameBatch;->lambda$iterator$0(Lcom/reandroid/dex/smali/SmaliDirective;Lcom/reandroid/dex/refactor/Rename;)Z

    move-result p0

    return p0
.end method
