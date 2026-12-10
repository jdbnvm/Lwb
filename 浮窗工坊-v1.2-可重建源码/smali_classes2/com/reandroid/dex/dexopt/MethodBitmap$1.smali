.class Lcom/reandroid/dex/dexopt/MethodBitmap$1;
.super Ljava/lang/Object;
.source "MethodBitmap.java"

# interfaces
.implements Lcom/reandroid/common/ArraySupplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/dexopt/MethodBitmap;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/reandroid/common/ArraySupplier<",
        "Lcom/reandroid/dex/dexopt/MethodBitmapElement;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/dexopt/MethodBitmap;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/dexopt/MethodBitmap;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/reandroid/dex/dexopt/MethodBitmap$1;->this$0:Lcom/reandroid/dex/dexopt/MethodBitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(I)Lcom/reandroid/dex/dexopt/MethodBitmapElement;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/MethodBitmap$1;->this$0:Lcom/reandroid/dex/dexopt/MethodBitmap;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/MethodBitmap;->get(I)Lcom/reandroid/dex/dexopt/MethodBitmapElement;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 77
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/MethodBitmap$1;->get(I)Lcom/reandroid/dex/dexopt/MethodBitmapElement;

    move-result-object p0

    return-object p0
.end method

.method public getCount()I
    .locals 0

    .line 84
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/MethodBitmap$1;->this$0:Lcom/reandroid/dex/dexopt/MethodBitmap;

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/MethodBitmap;->size()I

    move-result p0

    return p0
.end method
