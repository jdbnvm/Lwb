.class public final synthetic Lcom/reandroid/arsc/chunk/PackageBlock$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    new-instance p0, Lcom/reandroid/arsc/model/ResourceType;

    check-cast p1, Lcom/reandroid/arsc/container/SpecTypePair;

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/model/ResourceType;-><init>(Lcom/reandroid/arsc/container/SpecTypePair;)V

    return-object p0
.end method
