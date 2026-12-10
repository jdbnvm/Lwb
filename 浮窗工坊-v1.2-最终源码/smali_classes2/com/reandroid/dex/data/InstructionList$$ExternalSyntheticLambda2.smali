.class public final synthetic Lcom/reandroid/dex/data/InstructionList$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/ins/Opcode;

.field public final synthetic f$1:Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/ins/Opcode;Ljava/util/function/Predicate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/data/InstructionList$$ExternalSyntheticLambda2;->f$0:Lcom/reandroid/dex/ins/Opcode;

    iput-object p2, p0, Lcom/reandroid/dex/data/InstructionList$$ExternalSyntheticLambda2;->f$1:Ljava/util/function/Predicate;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/reandroid/dex/data/InstructionList$$ExternalSyntheticLambda2;->f$0:Lcom/reandroid/dex/ins/Opcode;

    iget-object p0, p0, Lcom/reandroid/dex/data/InstructionList$$ExternalSyntheticLambda2;->f$1:Ljava/util/function/Predicate;

    check-cast p1, Lcom/reandroid/dex/ins/Ins;

    invoke-static {v0, p0, p1}, Lcom/reandroid/dex/data/InstructionList;->lambda$iterator$2(Lcom/reandroid/dex/ins/Opcode;Ljava/util/function/Predicate;Lcom/reandroid/dex/ins/Ins;)Lcom/reandroid/dex/ins/Ins;

    move-result-object p0

    return-object p0
.end method
