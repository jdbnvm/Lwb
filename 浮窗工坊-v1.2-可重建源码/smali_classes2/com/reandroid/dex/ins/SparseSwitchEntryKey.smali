.class public Lcom/reandroid/dex/ins/SparseSwitchEntryKey;
.super Lcom/reandroid/arsc/item/IntegerItem;
.source "SparseSwitchEntryKey.java"


# static fields
.field public static final CREATOR:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/dex/ins/SparseSwitchEntryKey;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private targetInstruction:Lcom/reandroid/dex/program/Instruction;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    new-instance v0, Lcom/reandroid/dex/ins/SparseSwitchEntryKey$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/ins/SparseSwitchEntryKey$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/dex/ins/SparseSwitchEntryKey;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    return-void
.end method


# virtual methods
.method public getTargetInstruction()Lcom/reandroid/dex/program/Instruction;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/reandroid/dex/ins/SparseSwitchEntryKey;->targetInstruction:Lcom/reandroid/dex/program/Instruction;

    return-object p0
.end method

.method public setTargetInstruction(Lcom/reandroid/dex/program/Instruction;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/reandroid/dex/ins/SparseSwitchEntryKey;->targetInstruction:Lcom/reandroid/dex/program/Instruction;

    return-void
.end method
