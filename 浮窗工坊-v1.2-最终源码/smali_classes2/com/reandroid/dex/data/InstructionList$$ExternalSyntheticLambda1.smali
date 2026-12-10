.class public final synthetic Lcom/reandroid/dex/data/InstructionList$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/data/InstructionList;

.field public final synthetic f$1:I

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/data/InstructionList;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/data/InstructionList$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/dex/data/InstructionList;

    iput p2, p0, Lcom/reandroid/dex/data/InstructionList$$ExternalSyntheticLambda1;->f$1:I

    iput p3, p0, Lcom/reandroid/dex/data/InstructionList$$ExternalSyntheticLambda1;->f$2:I

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/reandroid/dex/data/InstructionList$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/dex/data/InstructionList;

    iget v1, p0, Lcom/reandroid/dex/data/InstructionList$$ExternalSyntheticLambda1;->f$1:I

    iget p0, p0, Lcom/reandroid/dex/data/InstructionList$$ExternalSyntheticLambda1;->f$2:I

    check-cast p1, Lcom/reandroid/dex/common/Register;

    invoke-virtual {v0, v1, p0, p1}, Lcom/reandroid/dex/data/InstructionList;->lambda$getLocalFreeRegisters$0$com-reandroid-dex-data-InstructionList(IILcom/reandroid/dex/common/Register;)Z

    move-result p0

    return p0
.end method
