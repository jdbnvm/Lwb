.class Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence$1;
.super Ljava/lang/Object;
.source "RDeclareStyleable.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lcom/reandroid/arsc/item/IntegerReference;",
        ">;"
    }
.end annotation


# instance fields
.field private index:I

.field final synthetic this$0:Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;)V
    .locals 0

    .line 225
    iput-object p1, p0, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence$1;->this$0:Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 229
    iget v0, p0, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence$1;->index:I

    iget-object p0, p0, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence$1;->this$0:Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;

    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;->size()I

    move-result p0

    if-ge v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public next()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 2

    .line 233
    iget-object v0, p0, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence$1;->this$0:Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;

    iget v1, p0, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence$1;->index:I

    invoke-static {v0, v1}, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;->access$000(Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence;I)Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    .line 234
    iget v1, p0, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence$1;->index:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence$1;->index:I

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 0

    .line 225
    invoke-virtual {p0}, Lcom/reandroid/dex/resource/RDeclareStyleable$PrimitiveArrayFillSequence$1;->next()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    return-object p0
.end method
