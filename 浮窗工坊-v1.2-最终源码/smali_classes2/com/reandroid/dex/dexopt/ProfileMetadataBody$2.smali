.class Lcom/reandroid/dex/dexopt/ProfileMetadataBody$2;
.super Ljava/lang/Object;
.source "ProfileMetadataBody.java"

# interfaces
.implements Lcom/reandroid/arsc/base/Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/dexopt/ProfileMetadataBody;-><init>(Lcom/reandroid/dex/dexopt/ProfileVersion;Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/reandroid/arsc/base/Creator<",
        "Lcom/reandroid/dex/dexopt/ProfileMetadata;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/dexopt/ProfileMetadataBody;

.field final synthetic val$version:Lcom/reandroid/dex/dexopt/ProfileVersion;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/dexopt/ProfileMetadataBody;Lcom/reandroid/dex/dexopt/ProfileVersion;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataBody$2;->this$0:Lcom/reandroid/dex/dexopt/ProfileMetadataBody;

    iput-object p2, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataBody$2;->val$version:Lcom/reandroid/dex/dexopt/ProfileVersion;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadataBody$2;->newInstance()Lcom/reandroid/dex/dexopt/ProfileMetadata;

    move-result-object p0

    return-object p0
.end method

.method public newInstance()Lcom/reandroid/dex/dexopt/ProfileMetadata;
    .locals 1

    .line 60
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataBody$2;->val$version:Lcom/reandroid/dex/dexopt/ProfileVersion;

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileVersion;->get()I

    move-result p0

    sget v0, Lcom/reandroid/dex/dexopt/ProfileVersion;->METADATA_V001_N:I

    if-eq p0, v0, :cond_0

    .line 63
    new-instance p0, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;

    invoke-direct {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;-><init>()V

    return-object p0

    .line 61
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Must call newInstanceAt"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic newInstanceAt(I)Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 57
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileMetadataBody$2;->newInstanceAt(I)Lcom/reandroid/dex/dexopt/ProfileMetadata;

    move-result-object p0

    return-object p0
.end method

.method public newInstanceAt(I)Lcom/reandroid/dex/dexopt/ProfileMetadata;
    .locals 2

    .line 67
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataBody$2;->val$version:Lcom/reandroid/dex/dexopt/ProfileVersion;

    invoke-virtual {v0}, Lcom/reandroid/dex/dexopt/ProfileVersion;->get()I

    move-result v0

    sget v1, Lcom/reandroid/dex/dexopt/ProfileVersion;->METADATA_V001_N:I

    if-ne v0, v1, :cond_1

    .line 68
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataBody$2;->this$0:Lcom/reandroid/dex/dexopt/ProfileMetadataBody;

    invoke-static {v0}, Lcom/reandroid/dex/dexopt/ProfileMetadataBody;->access$000(Lcom/reandroid/dex/dexopt/ProfileMetadataBody;)Lcom/reandroid/arsc/container/CountedBlockList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/container/CountedBlockList;->size()I

    move-result v0

    if-gt v0, p1, :cond_0

    .line 69
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataBody$2;->this$0:Lcom/reandroid/dex/dexopt/ProfileMetadataBody;

    invoke-static {v0}, Lcom/reandroid/dex/dexopt/ProfileMetadataBody;->access$000(Lcom/reandroid/dex/dexopt/ProfileMetadataBody;)Lcom/reandroid/arsc/container/CountedBlockList;

    move-result-object v0

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/container/CountedBlockList;->setSize(I)V

    .line 71
    :cond_0
    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileMetadataV1;

    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataBody$2;->this$0:Lcom/reandroid/dex/dexopt/ProfileMetadataBody;

    invoke-static {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadataBody;->access$000(Lcom/reandroid/dex/dexopt/ProfileMetadataBody;)Lcom/reandroid/arsc/container/CountedBlockList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/dexopt/ProfileMetadataHeaderV1;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/dexopt/ProfileMetadataV1;-><init>(Lcom/reandroid/dex/dexopt/ProfileMetadataHeaderV1;)V

    return-object v0

    .line 73
    :cond_1
    new-instance p0, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;

    invoke-direct {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadataV2;-><init>()V

    return-object p0
.end method
