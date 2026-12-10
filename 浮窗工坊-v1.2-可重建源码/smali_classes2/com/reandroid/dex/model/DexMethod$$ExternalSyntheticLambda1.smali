.class public final synthetic Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/ins/Opcode;

.field public final synthetic f$1:Lcom/reandroid/dex/ins/Opcode;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/ins/Opcode;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/dex/ins/Opcode;

    iput-object p2, p0, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda1;->f$1:Lcom/reandroid/dex/ins/Opcode;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/dex/ins/Opcode;

    iget-object p0, p0, Lcom/reandroid/dex/model/DexMethod$$ExternalSyntheticLambda1;->f$1:Lcom/reandroid/dex/ins/Opcode;

    check-cast p1, Lcom/reandroid/dex/ins/Opcode;

    invoke-static {v0, p0, p1}, Lcom/reandroid/dex/model/DexMethod;->lambda$getInstructionsWithOpcode$12(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/ins/Opcode;)Z

    move-result p0

    return p0
.end method
