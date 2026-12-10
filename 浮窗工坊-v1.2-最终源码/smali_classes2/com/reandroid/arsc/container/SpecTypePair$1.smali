.class Lcom/reandroid/arsc/container/SpecTypePair$1;
.super Ljava/lang/Object;
.source "SpecTypePair.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/container/SpecTypePair;->getResources()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lcom/reandroid/arsc/model/ResourceEntry;",
        ">;"
    }
.end annotation


# instance fields
.field private mIndex:I

.field final synthetic this$0:Lcom/reandroid/arsc/container/SpecTypePair;

.field final synthetic val$end:I

.field final synthetic val$id:I

.field final synthetic val$packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/container/SpecTypePair;IILcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 0

    .line 129
    iput-object p1, p0, Lcom/reandroid/arsc/container/SpecTypePair$1;->this$0:Lcom/reandroid/arsc/container/SpecTypePair;

    iput p2, p0, Lcom/reandroid/arsc/container/SpecTypePair$1;->val$end:I

    iput p3, p0, Lcom/reandroid/arsc/container/SpecTypePair$1;->val$id:I

    iput-object p4, p0, Lcom/reandroid/arsc/container/SpecTypePair$1;->val$packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 133
    iget v0, p0, Lcom/reandroid/arsc/container/SpecTypePair$1;->mIndex:I

    iget p0, p0, Lcom/reandroid/arsc/container/SpecTypePair$1;->val$end:I

    if-gt v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public next()Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 2

    .line 137
    iget v0, p0, Lcom/reandroid/arsc/container/SpecTypePair$1;->mIndex:I

    iget v1, p0, Lcom/reandroid/arsc/container/SpecTypePair$1;->val$end:I

    if-gt v0, v1, :cond_0

    .line 140
    iget v1, p0, Lcom/reandroid/arsc/container/SpecTypePair$1;->val$id:I

    or-int/2addr v1, v0

    add-int/lit8 v0, v0, 0x1

    .line 141
    iput v0, p0, Lcom/reandroid/arsc/container/SpecTypePair$1;->mIndex:I

    .line 142
    new-instance v0, Lcom/reandroid/arsc/model/ResourceEntry;

    iget-object p0, p0, Lcom/reandroid/arsc/container/SpecTypePair$1;->val$packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

    invoke-direct {v0, p0, v1}, Lcom/reandroid/arsc/model/ResourceEntry;-><init>(Lcom/reandroid/arsc/chunk/PackageBlock;I)V

    return-object v0

    .line 138
    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 0

    .line 129
    invoke-virtual {p0}, Lcom/reandroid/arsc/container/SpecTypePair$1;->next()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p0

    return-object p0
.end method
