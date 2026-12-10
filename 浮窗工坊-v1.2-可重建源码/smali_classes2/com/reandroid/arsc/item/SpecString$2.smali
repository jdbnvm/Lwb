.class Lcom/reandroid/arsc/item/SpecString$2;
.super Ljava/lang/Object;
.source "SpecString.java"

# interfaces
.implements Ljava/util/function/Predicate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/item/SpecString;->getEntries(Ljava/lang/String;)Ljava/util/Iterator;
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

.field final synthetic val$typeName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/item/SpecString;Ljava/lang/String;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/reandroid/arsc/item/SpecString$2;->this$0:Lcom/reandroid/arsc/item/SpecString;

    iput-object p2, p0, Lcom/reandroid/arsc/item/SpecString$2;->val$typeName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public test(Lcom/reandroid/arsc/value/Entry;)Z
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/reandroid/arsc/item/SpecString$2;->val$typeName:Ljava/lang/String;

    if-eqz p0, :cond_0

    .line 54
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getTypeName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public bridge synthetic test(Ljava/lang/Object;)Z
    .locals 0

    .line 50
    check-cast p1, Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/SpecString$2;->test(Lcom/reandroid/arsc/value/Entry;)Z

    move-result p0

    return p0
.end method
