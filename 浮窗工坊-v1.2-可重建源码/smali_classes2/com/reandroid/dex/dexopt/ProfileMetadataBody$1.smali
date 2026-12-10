.class Lcom/reandroid/dex/dexopt/ProfileMetadataBody$1;
.super Ljava/lang/Object;
.source "ProfileMetadataBody.java"

# interfaces
.implements Lcom/reandroid/arsc/item/IntegerReference;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/dexopt/ProfileMetadataBody;-><init>(Lcom/reandroid/dex/dexopt/ProfileVersion;Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/dexopt/ProfileMetadataBody;

.field final synthetic val$count:Lcom/reandroid/arsc/item/IntegerReference;

.field final synthetic val$version:Lcom/reandroid/dex/dexopt/ProfileVersion;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/dexopt/ProfileMetadataBody;Lcom/reandroid/dex/dexopt/ProfileVersion;Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataBody$1;->this$0:Lcom/reandroid/dex/dexopt/ProfileMetadataBody;

    iput-object p2, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataBody$1;->val$version:Lcom/reandroid/dex/dexopt/ProfileVersion;

    iput-object p3, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataBody$1;->val$count:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()I
    .locals 2

    .line 39
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataBody$1;->val$version:Lcom/reandroid/dex/dexopt/ProfileVersion;

    invoke-virtual {v0}, Lcom/reandroid/dex/dexopt/ProfileVersion;->get()I

    move-result v0

    sget v1, Lcom/reandroid/dex/dexopt/ProfileVersion;->METADATA_V001_N:I

    if-ne v0, v1, :cond_0

    .line 40
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataBody$1;->val$count:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public set(I)V
    .locals 2

    .line 46
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataBody$1;->val$version:Lcom/reandroid/dex/dexopt/ProfileVersion;

    invoke-virtual {v0}, Lcom/reandroid/dex/dexopt/ProfileVersion;->get()I

    move-result v0

    sget v1, Lcom/reandroid/dex/dexopt/ProfileVersion;->METADATA_V001_N:I

    if-ne v0, v1, :cond_0

    .line 47
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataBody$1;->val$count:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileMetadataBody$1;->get()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
