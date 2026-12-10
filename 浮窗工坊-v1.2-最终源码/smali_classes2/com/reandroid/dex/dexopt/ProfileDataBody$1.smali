.class Lcom/reandroid/dex/dexopt/ProfileDataBody$1;
.super Ljava/lang/Object;
.source "ProfileDataBody.java"

# interfaces
.implements Lcom/reandroid/arsc/base/Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/dexopt/ProfileDataBody;-><init>(Lcom/reandroid/dex/dexopt/ProfileVersion;Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/reandroid/arsc/base/Creator<",
        "Lcom/reandroid/dex/dexopt/DexProfileData;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/dexopt/ProfileDataBody;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/dexopt/ProfileDataBody;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/reandroid/dex/dexopt/ProfileDataBody$1;->this$0:Lcom/reandroid/dex/dexopt/ProfileDataBody;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileDataBody$1;->newInstance()Lcom/reandroid/dex/dexopt/DexProfileData;

    move-result-object p0

    return-object p0
.end method

.method public newInstance()Lcom/reandroid/dex/dexopt/DexProfileData;
    .locals 1

    .line 41
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Must call newInstanceAt"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic newInstanceAt(I)Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 38
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileDataBody$1;->newInstanceAt(I)Lcom/reandroid/dex/dexopt/DexProfileData;

    move-result-object p0

    return-object p0
.end method

.method public newInstanceAt(I)Lcom/reandroid/dex/dexopt/DexProfileData;
    .locals 2

    .line 45
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/ProfileDataBody$1;->this$0:Lcom/reandroid/dex/dexopt/ProfileDataBody;

    invoke-static {v0}, Lcom/reandroid/dex/dexopt/ProfileDataBody;->access$000(Lcom/reandroid/dex/dexopt/ProfileDataBody;)Lcom/reandroid/arsc/container/CountedBlockList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/container/CountedBlockList;->size()I

    move-result v0

    if-gt v0, p1, :cond_0

    .line 46
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/ProfileDataBody$1;->this$0:Lcom/reandroid/dex/dexopt/ProfileDataBody;

    invoke-static {v0}, Lcom/reandroid/dex/dexopt/ProfileDataBody;->access$000(Lcom/reandroid/dex/dexopt/ProfileDataBody;)Lcom/reandroid/arsc/container/CountedBlockList;

    move-result-object v0

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/container/CountedBlockList;->setSize(I)V

    .line 48
    :cond_0
    new-instance v0, Lcom/reandroid/dex/dexopt/DexProfileDataVersionP;

    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileDataBody$1;->this$0:Lcom/reandroid/dex/dexopt/ProfileDataBody;

    invoke-static {p0}, Lcom/reandroid/dex/dexopt/ProfileDataBody;->access$000(Lcom/reandroid/dex/dexopt/ProfileDataBody;)Lcom/reandroid/arsc/container/CountedBlockList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/container/CountedBlockList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/dexopt/ProfileDataHeader;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/dexopt/DexProfileDataVersionP;-><init>(Lcom/reandroid/dex/dexopt/ProfileDataHeader;)V

    return-object v0
.end method
