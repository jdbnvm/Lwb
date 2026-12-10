.class Lcom/reandroid/dex/data/InstructionList$1;
.super Ljava/lang/Object;
.source "InstructionList.java"

# interfaces
.implements Lcom/reandroid/common/ArraySupplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/data/InstructionList;->getLocalFreeRegisters(I)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/reandroid/common/ArraySupplier<",
        "Lcom/reandroid/dex/common/Register;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/data/InstructionList;

.field final synthetic val$count:I

.field final synthetic val$registersTable:Lcom/reandroid/dex/common/RegistersTable;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/data/InstructionList;Lcom/reandroid/dex/common/RegistersTable;I)V
    .locals 0

    .line 167
    iput-object p1, p0, Lcom/reandroid/dex/data/InstructionList$1;->this$0:Lcom/reandroid/dex/data/InstructionList;

    iput-object p2, p0, Lcom/reandroid/dex/data/InstructionList$1;->val$registersTable:Lcom/reandroid/dex/common/RegistersTable;

    iput p3, p0, Lcom/reandroid/dex/data/InstructionList$1;->val$count:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(I)Lcom/reandroid/dex/common/Register;
    .locals 2

    .line 170
    new-instance v0, Lcom/reandroid/dex/common/Register;

    const/4 v1, 0x0

    iget-object p0, p0, Lcom/reandroid/dex/data/InstructionList$1;->val$registersTable:Lcom/reandroid/dex/common/RegistersTable;

    invoke-direct {v0, p1, v1, p0}, Lcom/reandroid/dex/common/Register;-><init>(IZLcom/reandroid/dex/common/RegistersTable;)V

    return-object v0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 167
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/InstructionList$1;->get(I)Lcom/reandroid/dex/common/Register;

    move-result-object p0

    return-object p0
.end method

.method public getCount()I
    .locals 0

    .line 174
    iget p0, p0, Lcom/reandroid/dex/data/InstructionList$1;->val$count:I

    return p0
.end method
