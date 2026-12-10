.class Lcom/reandroid/arsc/item/SpecString$3;
.super Ljava/lang/Object;
.source "SpecString.java"

# interfaces
.implements Ljava/util/function/Predicate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/item/SpecString;->getEntries(Lcom/reandroid/arsc/base/Block;)Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Predicate<",
        "Lcom/reandroid/arsc/value/Entry;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/arsc/item/SpecString;

.field final synthetic val$parentContext:Lcom/reandroid/arsc/base/Block;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/item/SpecString;Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/reandroid/arsc/item/SpecString$3;->this$0:Lcom/reandroid/arsc/item/SpecString;

    iput-object p2, p0, Lcom/reandroid/arsc/item/SpecString$3;->val$parentContext:Lcom/reandroid/arsc/base/Block;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public test(Lcom/reandroid/arsc/value/Entry;)Z
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/reandroid/arsc/item/SpecString$3;->val$parentContext:Lcom/reandroid/arsc/base/Block;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/value/Entry;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    iget-object p0, p0, Lcom/reandroid/arsc/item/SpecString$3;->val$parentContext:Lcom/reandroid/arsc/base/Block;

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic test(Ljava/lang/Object;)Z
    .locals 0

    .line 59
    check-cast p1, Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/SpecString$3;->test(Lcom/reandroid/arsc/value/Entry;)Z

    move-result p0

    return p0
.end method
