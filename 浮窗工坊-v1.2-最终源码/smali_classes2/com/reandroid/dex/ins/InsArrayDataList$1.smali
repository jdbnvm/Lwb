.class final Lcom/reandroid/dex/ins/InsArrayDataList$1;
.super Ljava/lang/Object;
.source "InsArrayDataList.java"

# interfaces
.implements Lcom/reandroid/arsc/item/IntegerReference;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/ins/InsArrayDataList;->widthCheckingReference(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)Lcom/reandroid/arsc/item/IntegerReference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$reference:Lcom/reandroid/arsc/item/IntegerReference;

.field final synthetic val$width:Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 0

    .line 179
    iput-object p1, p0, Lcom/reandroid/dex/ins/InsArrayDataList$1;->val$width:Lcom/reandroid/arsc/item/IntegerReference;

    iput-object p2, p0, Lcom/reandroid/dex/ins/InsArrayDataList$1;->val$reference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()I
    .locals 1

    .line 182
    iget-object v0, p0, Lcom/reandroid/dex/ins/InsArrayDataList$1;->val$width:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 185
    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/ins/InsArrayDataList$1;->val$reference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    return p0
.end method

.method public set(I)V
    .locals 0

    .line 189
    iget-object p0, p0, Lcom/reandroid/dex/ins/InsArrayDataList$1;->val$reference:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 193
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsArrayDataList$1;->get()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
