.class final Lcom/reandroid/common/IntegerArray$1;
.super Ljava/lang/Object;
.source "IntegerArray.java"

# interfaces
.implements Lcom/reandroid/common/IntegerArray;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/common/IntegerArray;->subArray(Lcom/reandroid/common/IntegerArray;II)Lcom/reandroid/common/IntegerArray;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$integerArray:Lcom/reandroid/common/IntegerArray;

.field final synthetic val$offset:I

.field final synthetic val$size:I


# direct methods
.method constructor <init>(Lcom/reandroid/common/IntegerArray;II)V
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/reandroid/common/IntegerArray$1;->val$integerArray:Lcom/reandroid/common/IntegerArray;

    iput p2, p0, Lcom/reandroid/common/IntegerArray$1;->val$offset:I

    iput p3, p0, Lcom/reandroid/common/IntegerArray$1;->val$size:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(I)I
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/reandroid/common/IntegerArray$1;->val$integerArray:Lcom/reandroid/common/IntegerArray;

    iget p0, p0, Lcom/reandroid/common/IntegerArray$1;->val$offset:I

    add-int/2addr p0, p1

    invoke-interface {v0, p0}, Lcom/reandroid/common/IntegerArray;->get(I)I

    move-result p0

    return p0
.end method

.method public put(II)V
    .locals 0

    return-void
.end method

.method public setSize(I)V
    .locals 0

    return-void
.end method

.method public size()I
    .locals 0

    .line 135
    iget p0, p0, Lcom/reandroid/common/IntegerArray$1;->val$size:I

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 145
    invoke-static {p0}, Lcom/reandroid/common/IntegerArray;->toString(Lcom/reandroid/common/IntegerArray;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
