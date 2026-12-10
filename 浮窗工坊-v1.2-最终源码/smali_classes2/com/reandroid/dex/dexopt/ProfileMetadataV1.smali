.class public Lcom/reandroid/dex/dexopt/ProfileMetadataV1;
.super Lcom/reandroid/dex/dexopt/ProfileMetadata;
.source "ProfileMetadataV1.java"


# instance fields
.field private final classList:Lcom/reandroid/dex/dexopt/ProfileClassList;

.field private final header:Lcom/reandroid/dex/dexopt/ProfileMetadataHeaderV1;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/dexopt/ProfileMetadataHeaderV1;)V
    .locals 1

    const/4 v0, 0x1

    .line 26
    invoke-direct {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileMetadata;-><init>(I)V

    .line 27
    iput-object p1, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataV1;->header:Lcom/reandroid/dex/dexopt/ProfileMetadataHeaderV1;

    .line 28
    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileClassList;

    iget-object p1, p1, Lcom/reandroid/dex/dexopt/ProfileMetadataHeaderV1;->classSetSize:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/dexopt/ProfileClassList;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataV1;->classList:Lcom/reandroid/dex/dexopt/ProfileClassList;

    const/4 p1, 0x0

    .line 30
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/dexopt/ProfileMetadataV1;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public classList()Lcom/reandroid/dex/dexopt/ProfileClassList;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataV1;->classList:Lcom/reandroid/dex/dexopt/ProfileClassList;

    return-object p0
.end method

.method public name()Lcom/reandroid/arsc/item/StringReference;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataV1;->header:Lcom/reandroid/dex/dexopt/ProfileMetadataHeaderV1;

    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataHeaderV1;->name:Lcom/reandroid/arsc/item/StringReference;

    return-object p0
.end method
