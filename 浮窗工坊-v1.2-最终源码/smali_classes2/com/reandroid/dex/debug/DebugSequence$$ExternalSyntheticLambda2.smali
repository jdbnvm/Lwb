.class public final synthetic Lcom/reandroid/dex/debug/DebugSequence$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/debug/DebugElementType;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/debug/DebugElementType;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/debug/DebugSequence$$ExternalSyntheticLambda2;->f$0:Lcom/reandroid/dex/debug/DebugElementType;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugSequence$$ExternalSyntheticLambda2;->f$0:Lcom/reandroid/dex/debug/DebugElementType;

    check-cast p1, Lcom/reandroid/dex/debug/DebugElementBlock;

    invoke-static {p0, p1}, Lcom/reandroid/dex/debug/DebugSequence;->lambda$iterator$2(Lcom/reandroid/dex/debug/DebugElementType;Lcom/reandroid/dex/debug/DebugElementBlock;)Lcom/reandroid/dex/debug/DebugElementBlock;

    move-result-object p0

    return-object p0
.end method
