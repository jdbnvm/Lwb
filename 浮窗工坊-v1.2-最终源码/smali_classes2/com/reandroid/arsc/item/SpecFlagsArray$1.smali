.class Lcom/reandroid/arsc/item/SpecFlagsArray$1;
.super Ljava/util/AbstractList;
.source "SpecFlagsArray.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/item/SpecFlagsArray;->listSpecFlags()Ljava/util/AbstractList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Lcom/reandroid/arsc/item/SpecFlag;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/arsc/item/SpecFlagsArray;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/item/SpecFlagsArray;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/reandroid/arsc/item/SpecFlagsArray$1;->this$0:Lcom/reandroid/arsc/item/SpecFlagsArray;

    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    return-void
.end method


# virtual methods
.method public get(I)Lcom/reandroid/arsc/item/SpecFlag;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/reandroid/arsc/item/SpecFlagsArray$1;->this$0:Lcom/reandroid/arsc/item/SpecFlagsArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/SpecFlagsArray;->getFlag(I)Lcom/reandroid/arsc/item/SpecFlag;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 41
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/SpecFlagsArray$1;->get(I)Lcom/reandroid/arsc/item/SpecFlag;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/reandroid/arsc/item/SpecFlagsArray$1;->this$0:Lcom/reandroid/arsc/item/SpecFlagsArray;

    invoke-virtual {p0}, Lcom/reandroid/arsc/item/SpecFlagsArray;->size()I

    move-result p0

    return p0
.end method
