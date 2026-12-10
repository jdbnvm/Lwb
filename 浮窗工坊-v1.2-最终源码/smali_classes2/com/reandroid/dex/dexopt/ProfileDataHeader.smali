.class public Lcom/reandroid/dex/dexopt/ProfileDataHeader;
.super Lcom/reandroid/arsc/container/FixedBlockContainer;
.source "ProfileDataHeader.java"


# static fields
.field public static final CREATOR:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/dex/dexopt/ProfileDataHeader;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final classSetSize:Lcom/reandroid/arsc/item/IntegerReference;

.field public final dexChecksum:Lcom/reandroid/arsc/item/IntegerReference;

.field public final hotMethodRegionSize:Lcom/reandroid/arsc/item/IntegerReference;

.field public final name:Lcom/reandroid/arsc/item/StringReference;

.field public final numMethodIds:Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 72
    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileDataHeader$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/dexopt/ProfileDataHeader$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/dex/dexopt/ProfileDataHeader;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 7

    const/4 v0, 0x6

    .line 40
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/container/FixedBlockContainer;-><init>(I)V

    .line 41
    new-instance v0, Lcom/reandroid/arsc/item/ShortItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/ShortItem;-><init>()V

    .line 42
    new-instance v1, Lcom/reandroid/arsc/item/ShortItem;

    invoke-direct {v1}, Lcom/reandroid/arsc/item/ShortItem;-><init>()V

    iput-object v1, p0, Lcom/reandroid/dex/dexopt/ProfileDataHeader;->classSetSize:Lcom/reandroid/arsc/item/IntegerReference;

    .line 43
    new-instance v2, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v2}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v2, p0, Lcom/reandroid/dex/dexopt/ProfileDataHeader;->hotMethodRegionSize:Lcom/reandroid/arsc/item/IntegerReference;

    .line 44
    new-instance v3, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v3}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v3, p0, Lcom/reandroid/dex/dexopt/ProfileDataHeader;->dexChecksum:Lcom/reandroid/arsc/item/IntegerReference;

    .line 45
    new-instance v4, Lcom/reandroid/arsc/item/IntegerItem;

    invoke-direct {v4}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    iput-object v4, p0, Lcom/reandroid/dex/dexopt/ProfileDataHeader;->numMethodIds:Lcom/reandroid/arsc/item/IntegerReference;

    .line 46
    new-instance v5, Lcom/reandroid/dex/dexopt/ProfString;

    invoke-direct {v5, v0}, Lcom/reandroid/dex/dexopt/ProfString;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v5, p0, Lcom/reandroid/dex/dexopt/ProfileDataHeader;->name:Lcom/reandroid/arsc/item/StringReference;

    const/4 v6, 0x0

    .line 48
    invoke-virtual {p0, v6, v0}, Lcom/reandroid/dex/dexopt/ProfileDataHeader;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x1

    .line 49
    check-cast v1, Lcom/reandroid/arsc/base/Block;

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/dexopt/ProfileDataHeader;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x2

    .line 50
    check-cast v2, Lcom/reandroid/arsc/base/Block;

    invoke-virtual {p0, v0, v2}, Lcom/reandroid/dex/dexopt/ProfileDataHeader;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x3

    .line 51
    check-cast v3, Lcom/reandroid/arsc/base/Block;

    invoke-virtual {p0, v0, v3}, Lcom/reandroid/dex/dexopt/ProfileDataHeader;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x4

    .line 52
    check-cast v4, Lcom/reandroid/arsc/base/Block;

    invoke-virtual {p0, v0, v4}, Lcom/reandroid/dex/dexopt/ProfileDataHeader;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x5

    .line 53
    check-cast v5, Lcom/reandroid/arsc/base/Block;

    invoke-virtual {p0, v0, v5}, Lcom/reandroid/dex/dexopt/ProfileDataHeader;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    invoke-super {p0, p1}, Lcom/reandroid/arsc/container/FixedBlockContainer;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 63
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ProfileDataHeader{name="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/reandroid/dex/dexopt/ProfileDataHeader;->name:Lcom/reandroid/arsc/item/StringReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", classSetSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/dexopt/ProfileDataHeader;->classSetSize:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", hotMethodRegionSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/dexopt/ProfileDataHeader;->hotMethodRegionSize:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", dexChecksum="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/reandroid/dex/dexopt/ProfileDataHeader;->dexChecksum:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", numMethodIds="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileDataHeader;->numMethodIds:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0x7d

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
