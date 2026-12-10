.class Lcom/reandroid/dex/key/DalvikSignatureKey$1;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "DalvikSignatureKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/key/DalvikSignatureKey;->getTypes()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/dex/key/ParameterisedTypeKey;",
        "Lcom/reandroid/dex/key/TypeKey;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/key/DalvikSignatureKey;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/key/DalvikSignatureKey;Ljava/util/Iterator;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/reandroid/dex/key/DalvikSignatureKey$1;->this$0:Lcom/reandroid/dex/key/DalvikSignatureKey;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/dex/key/ParameterisedTypeKey;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/ParameterisedTypeKey;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation

    .line 55
    invoke-virtual {p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getTypes()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 52
    check-cast p1, Lcom/reandroid/dex/key/ParameterisedTypeKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/DalvikSignatureKey$1;->iterator(Lcom/reandroid/dex/key/ParameterisedTypeKey;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
