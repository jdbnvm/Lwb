.class public final synthetic Lcom/reandroid/arsc/list/StringItemList$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/reandroid/arsc/base/Creator;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/arsc/item/StringCreator;

.field public final synthetic f$1:Lcom/reandroid/arsc/header/StringPoolHeader;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/arsc/item/StringCreator;Lcom/reandroid/arsc/header/StringPoolHeader;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/arsc/list/StringItemList$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/arsc/item/StringCreator;

    iput-object p2, p0, Lcom/reandroid/arsc/list/StringItemList$$ExternalSyntheticLambda1;->f$1:Lcom/reandroid/arsc/header/StringPoolHeader;

    return-void
.end method


# virtual methods
.method public final newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/reandroid/arsc/list/StringItemList$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/arsc/item/StringCreator;

    iget-object p0, p0, Lcom/reandroid/arsc/list/StringItemList$$ExternalSyntheticLambda1;->f$1:Lcom/reandroid/arsc/header/StringPoolHeader;

    invoke-static {v0, p0}, Lcom/reandroid/arsc/list/StringItemList;->lambda$new$0(Lcom/reandroid/arsc/item/StringCreator;Lcom/reandroid/arsc/header/StringPoolHeader;)Lcom/reandroid/arsc/item/StringItem;

    move-result-object p0

    return-object p0
.end method
