.class public Lcom/reandroid/dex/dexopt/DexProfileDataVersionP;
.super Lcom/reandroid/dex/dexopt/DexProfileData;
.source "DexProfileDataVersionP.java"


# instance fields
.field private final classList:Lcom/reandroid/dex/dexopt/ProfileClassList;

.field private final header:Lcom/reandroid/dex/dexopt/ProfileDataHeader;

.field private final hotMethodList:Lcom/reandroid/dex/dexopt/HotMethodRegionList;

.field private final methodBitmap:Lcom/reandroid/dex/dexopt/MethodBitmap;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/dexopt/ProfileDataHeader;)V
    .locals 3

    const/4 v0, 0x3

    .line 27
    invoke-direct {p0, v0}, Lcom/reandroid/dex/dexopt/DexProfileData;-><init>(I)V

    .line 28
    iput-object p1, p0, Lcom/reandroid/dex/dexopt/DexProfileDataVersionP;->header:Lcom/reandroid/dex/dexopt/ProfileDataHeader;

    .line 29
    new-instance v0, Lcom/reandroid/dex/dexopt/HotMethodRegionList;

    iget-object v1, p1, Lcom/reandroid/dex/dexopt/ProfileDataHeader;->hotMethodRegionSize:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-direct {v0, v1}, Lcom/reandroid/dex/dexopt/HotMethodRegionList;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v0, p0, Lcom/reandroid/dex/dexopt/DexProfileDataVersionP;->hotMethodList:Lcom/reandroid/dex/dexopt/HotMethodRegionList;

    .line 30
    new-instance v1, Lcom/reandroid/dex/dexopt/ProfileClassList;

    iget-object v2, p1, Lcom/reandroid/dex/dexopt/ProfileDataHeader;->classSetSize:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-direct {v1, v2}, Lcom/reandroid/dex/dexopt/ProfileClassList;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v1, p0, Lcom/reandroid/dex/dexopt/DexProfileDataVersionP;->classList:Lcom/reandroid/dex/dexopt/ProfileClassList;

    .line 31
    new-instance v2, Lcom/reandroid/dex/dexopt/MethodBitmap;

    iget-object p1, p1, Lcom/reandroid/dex/dexopt/ProfileDataHeader;->numMethodIds:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-direct {v2, p1}, Lcom/reandroid/dex/dexopt/MethodBitmap;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v2, p0, Lcom/reandroid/dex/dexopt/DexProfileDataVersionP;->methodBitmap:Lcom/reandroid/dex/dexopt/MethodBitmap;

    const/4 p1, 0x0

    .line 33
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/dexopt/DexProfileDataVersionP;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 p1, 0x1

    .line 34
    invoke-virtual {p0, p1, v1}, Lcom/reandroid/dex/dexopt/DexProfileDataVersionP;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 p1, 0x2

    .line 35
    invoke-virtual {p0, p1, v2}, Lcom/reandroid/dex/dexopt/DexProfileDataVersionP;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public classList()Lcom/reandroid/dex/dexopt/ProfileClassList;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/DexProfileDataVersionP;->classList:Lcom/reandroid/dex/dexopt/ProfileClassList;

    return-object p0
.end method

.method public getChecksum()J
    .locals 4

    .line 53
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/DexProfileDataVersionP;->header:Lcom/reandroid/dex/dexopt/ProfileDataHeader;

    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileDataHeader;->dexChecksum:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    int-to-long v0, p0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DexProfileDataVersionP;->header()Lcom/reandroid/dex/dexopt/ProfileDataHeader;

    move-result-object p0

    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileDataHeader;->name:Lcom/reandroid/arsc/item/StringReference;

    invoke-interface {p0}, Lcom/reandroid/arsc/item/StringReference;->get()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public header()Lcom/reandroid/dex/dexopt/ProfileDataHeader;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/DexProfileDataVersionP;->header:Lcom/reandroid/dex/dexopt/ProfileDataHeader;

    return-object p0
.end method

.method public hotMethodList()Lcom/reandroid/dex/dexopt/HotMethodRegionList;
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/DexProfileDataVersionP;->hotMethodList:Lcom/reandroid/dex/dexopt/HotMethodRegionList;

    return-object p0
.end method

.method public methodBitmap()Lcom/reandroid/dex/dexopt/MethodBitmap;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/DexProfileDataVersionP;->methodBitmap:Lcom/reandroid/dex/dexopt/MethodBitmap;

    return-object p0
.end method

.method public setChecksum(J)V
    .locals 0

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DexProfileDataVersionP;->header()Lcom/reandroid/dex/dexopt/ProfileDataHeader;

    move-result-object p0

    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileDataHeader;->dexChecksum:Lcom/reandroid/arsc/item/IntegerReference;

    long-to-int p1, p1

    invoke-interface {p0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/DexProfileDataVersionP;->header()Lcom/reandroid/dex/dexopt/ProfileDataHeader;

    move-result-object p0

    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileDataHeader;->name:Lcom/reandroid/arsc/item/StringReference;

    invoke-interface {p0, p1}, Lcom/reandroid/arsc/item/StringReference;->set(Ljava/lang/String;)V

    return-void
.end method
