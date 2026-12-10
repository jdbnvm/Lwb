.class public final synthetic Lcom/reandroid/arsc/item/StringItem$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Ljava/lang/Class;

.field public final synthetic f$1:Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Class;Ljava/util/function/Predicate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/arsc/item/StringItem$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Class;

    iput-object p2, p0, Lcom/reandroid/arsc/item/StringItem$$ExternalSyntheticLambda0;->f$1:Ljava/util/function/Predicate;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/reandroid/arsc/item/StringItem$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Class;

    iget-object p0, p0, Lcom/reandroid/arsc/item/StringItem$$ExternalSyntheticLambda0;->f$1:Ljava/util/function/Predicate;

    check-cast p1, Lcom/reandroid/arsc/item/ReferenceItem;

    invoke-static {v0, p0, p1}, Lcom/reandroid/arsc/item/StringItem;->lambda$getUsers$0(Ljava/lang/Class;Ljava/util/function/Predicate;Lcom/reandroid/arsc/item/ReferenceItem;)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    return-object p0
.end method
