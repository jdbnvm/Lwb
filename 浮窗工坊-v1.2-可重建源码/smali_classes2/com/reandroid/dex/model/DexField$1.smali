.class Lcom/reandroid/dex/model/DexField$1;
.super Ljava/lang/Object;
.source "DexField.java"

# interfaces
.implements Lcom/reandroid/arsc/item/IntegerReference;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/model/DexField;->getStaticValueIntegerReference()Lcom/reandroid/arsc/item/IntegerReference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/model/DexField;

.field final synthetic val$dexField:Lcom/reandroid/dex/model/DexField;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/model/DexField;Lcom/reandroid/dex/model/DexField;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/reandroid/dex/model/DexField$1;->this$0:Lcom/reandroid/dex/model/DexField;

    iput-object p2, p0, Lcom/reandroid/dex/model/DexField$1;->val$dexField:Lcom/reandroid/dex/model/DexField;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()I
    .locals 1

    .line 72
    iget-object p0, p0, Lcom/reandroid/dex/model/DexField$1;->val$dexField:Lcom/reandroid/dex/model/DexField;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getStaticValue()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    .line 73
    instance-of v0, p0, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;

    if-eqz v0, :cond_0

    .line 74
    check-cast p0, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->value()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public set(I)V
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/reandroid/dex/model/DexField$1;->val$dexField:Lcom/reandroid/dex/model/DexField;

    invoke-static {p1}, Lcom/reandroid/dex/key/PrimitiveKey;->of(I)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexField;->setStaticValue(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 84
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField$1;->get()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
