.class Lcom/reandroid/arsc/item/ByteArray$1;
.super Ljava/util/AbstractList;
.source "ByteArray.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/item/ByteArray;->toByteList()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Ljava/lang/Byte;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/arsc/item/ByteArray;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/item/ByteArray;)V
    .locals 0

    .line 146
    iput-object p1, p0, Lcom/reandroid/arsc/item/ByteArray$1;->this$0:Lcom/reandroid/arsc/item/ByteArray;

    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    return-void
.end method


# virtual methods
.method public get(I)Ljava/lang/Byte;
    .locals 0

    .line 149
    iget-object p0, p0, Lcom/reandroid/arsc/item/ByteArray$1;->this$0:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteArray;->get(I)B

    move-result p0

    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 146
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteArray$1;->get(I)Ljava/lang/Byte;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .locals 0

    .line 153
    iget-object p0, p0, Lcom/reandroid/arsc/item/ByteArray$1;->this$0:Lcom/reandroid/arsc/item/ByteArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteArray;->size()I

    move-result p0

    return p0
.end method
