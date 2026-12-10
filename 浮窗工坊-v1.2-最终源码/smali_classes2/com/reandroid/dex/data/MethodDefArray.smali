.class public Lcom/reandroid/dex/data/MethodDefArray;
.super Lcom/reandroid/dex/data/DefArray;
.source "MethodDefArray.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/data/DefArray<",
        "Lcom/reandroid/dex/data/MethodDef;",
        ">;"
    }
.end annotation


# static fields
.field private static final CREATOR:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/dex/data/MethodDef;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 34
    new-instance v0, Lcom/reandroid/dex/data/MethodDefArray$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/data/MethodDefArray$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/dex/data/MethodDefArray;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 1

    .line 23
    sget-object v0, Lcom/reandroid/dex/data/MethodDefArray;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/data/DefArray;-><init>(Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/base/Creator;)V

    return-void
.end method


# virtual methods
.method sortAnnotations()V
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/data/MethodDefArray;->getAnnotationsDirectory()Lcom/reandroid/dex/data/AnnotationsDirectory;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 30
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationsDirectory;->sortMethods()V

    :cond_0
    return-void
.end method
