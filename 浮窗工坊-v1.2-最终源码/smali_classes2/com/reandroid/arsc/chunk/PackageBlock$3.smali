.class Lcom/reandroid/arsc/chunk/PackageBlock$3;
.super Ljava/lang/Object;
.source "PackageBlock.java"

# interfaces
.implements Ljava/util/function/Predicate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/chunk/PackageBlock;->getAttrSpecs()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Predicate<",
        "Lcom/reandroid/arsc/container/SpecTypePair;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/arsc/chunk/PackageBlock;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 0

    .line 579
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/PackageBlock$3;->this$0:Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public test(Lcom/reandroid/arsc/container/SpecTypePair;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 582
    invoke-virtual {p1}, Lcom/reandroid/arsc/container/SpecTypePair;->isTypeAttr()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic test(Ljava/lang/Object;)Z
    .locals 0

    .line 579
    check-cast p1, Lcom/reandroid/arsc/container/SpecTypePair;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/PackageBlock$3;->test(Lcom/reandroid/arsc/container/SpecTypePair;)Z

    move-result p0

    return p0
.end method
