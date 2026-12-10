.class Lcom/reandroid/arsc/item/ByteArray$3;
.super Ljava/util/AbstractList;
.source "ByteArray.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/item/ByteArray;->toIntegerList()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/arsc/item/ByteArray;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/item/ByteArray;)V
    .locals 0

    .line 170
    iput-object p1, p0, Lcom/reandroid/arsc/item/ByteArray$3;->this$0:Lcom/reandroid/arsc/item/ByteArray;

    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    return-void
.end method


# virtual methods
.method public get(I)Ljava/lang/Integer;
    .locals 0

    .line 173
    iget-object p0, p0, Lcom/reandroid/arsc/item/ByteArray$3;->this$0:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteArray;->getInteger(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 170
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteArray$3;->get(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .locals 0

    .line 177
    iget-object p0, p0, Lcom/reandroid/arsc/item/ByteArray$3;->this$0:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteArray;->size()I

    move-result p0

    div-int/lit8 p0, p0, 0x4

    return p0
.end method
