.class Lcom/reandroid/dex/common/RegistersTable$1;
.super Ljava/lang/Object;
.source "RegistersTable.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/common/RegistersTable;->getRegisters(Lcom/reandroid/dex/ins/RegistersSet;)Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lcom/reandroid/dex/common/Register;",
        ">;"
    }
.end annotation


# instance fields
.field private mIndex:I

.field final synthetic this$0:Lcom/reandroid/dex/common/RegistersTable;

.field final synthetic val$registersSet:Lcom/reandroid/dex/ins/RegistersSet;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/common/RegistersTable;Lcom/reandroid/dex/ins/RegistersSet;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/reandroid/dex/common/RegistersTable$1;->this$0:Lcom/reandroid/dex/common/RegistersTable;

    iput-object p2, p0, Lcom/reandroid/dex/common/RegistersTable$1;->val$registersSet:Lcom/reandroid/dex/ins/RegistersSet;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 54
    iget v0, p0, Lcom/reandroid/dex/common/RegistersTable$1;->mIndex:I

    iget-object p0, p0, Lcom/reandroid/dex/common/RegistersTable$1;->val$registersSet:Lcom/reandroid/dex/ins/RegistersSet;

    invoke-interface {p0}, Lcom/reandroid/dex/ins/RegistersSet;->getRegistersCount()I

    move-result p0

    if-ge v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public next()Lcom/reandroid/dex/common/Register;
    .locals 4

    .line 58
    iget-object v0, p0, Lcom/reandroid/dex/common/RegistersTable$1;->this$0:Lcom/reandroid/dex/common/RegistersTable;

    iget-object v1, p0, Lcom/reandroid/dex/common/RegistersTable$1;->val$registersSet:Lcom/reandroid/dex/ins/RegistersSet;

    iget v2, p0, Lcom/reandroid/dex/common/RegistersTable$1;->mIndex:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/reandroid/dex/common/RegistersTable$1;->mIndex:I

    invoke-interface {v1, v2}, Lcom/reandroid/dex/ins/RegistersSet;->getRegister(I)I

    move-result p0

    invoke-interface {v0, p0}, Lcom/reandroid/dex/common/RegistersTable;->getRegisterFor(I)Lcom/reandroid/dex/common/Register;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 0

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/common/RegistersTable$1;->next()Lcom/reandroid/dex/common/Register;

    move-result-object p0

    return-object p0
.end method
