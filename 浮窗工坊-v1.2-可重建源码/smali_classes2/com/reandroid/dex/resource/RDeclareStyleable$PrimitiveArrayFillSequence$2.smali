.class Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence$2;
.super Ljava/lang/Object;
.source "RDeclareStyleable.java"

# interfaces
.implements Lcom/reandroid/arsc/item/IntegerReference;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;->getValueReference(I)Lcom/reandroid/arsc/item/IntegerReference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;

.field final synthetic val$instruction:Lcom/reandroid/dex/model/DexInstruction;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;Lcom/reandroid/dex/model/DexInstruction;)V
    .locals 0

    .line 255
    iput-object p1, p0, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence$2;->this$0:Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;

    iput-object p2, p0, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence$2;->val$instruction:Lcom/reandroid/dex/model/DexInstruction;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()I
    .locals 0

    .line 258
    iget-object p0, p0, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence$2;->val$instruction:Lcom/reandroid/dex/model/DexInstruction;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexInstruction;->getAsInteger()Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public set(I)V
    .locals 0

    .line 262
    iget-object p0, p0, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence$2;->val$instruction:Lcom/reandroid/dex/model/DexInstruction;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexInstruction;->setAsInteger(I)V

    return-void
.end method
