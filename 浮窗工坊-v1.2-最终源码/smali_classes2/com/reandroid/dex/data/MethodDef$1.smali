.class Lcom/reandroid/dex/data/MethodDef$1;
.super Ljava/lang/Object;
.source "MethodDef.java"

# interfaces
.implements Lcom/reandroid/common/ArraySupplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/data/MethodDef;->getParameters()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/reandroid/common/ArraySupplier<",
        "Lcom/reandroid/dex/data/MethodParameterDef;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/data/MethodDef;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/data/MethodDef;)V
    .locals 0

    .line 113
    iput-object p1, p0, Lcom/reandroid/dex/data/MethodDef$1;->this$0:Lcom/reandroid/dex/data/MethodDef;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(I)Lcom/reandroid/dex/data/MethodParameterDef;
    .locals 0

    .line 116
    iget-object p0, p0, Lcom/reandroid/dex/data/MethodDef$1;->this$0:Lcom/reandroid/dex/data/MethodDef;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/MethodDef;->getParameter(I)Lcom/reandroid/dex/data/MethodParameterDef;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 113
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/MethodDef$1;->get(I)Lcom/reandroid/dex/data/MethodParameterDef;

    move-result-object p0

    return-object p0
.end method

.method public getCount()I
    .locals 0

    .line 120
    iget-object p0, p0, Lcom/reandroid/dex/data/MethodDef$1;->this$0:Lcom/reandroid/dex/data/MethodDef;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDef;->getParametersCount()I

    move-result p0

    return p0
.end method
