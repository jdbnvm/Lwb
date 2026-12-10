.class public Lcom/reandroid/dex/dexopt/ProfileMetadataHeaderV1;
.super Lcom/reandroid/arsc/container/FixedBlockContainer;
.source "ProfileMetadataHeaderV1.java"


# static fields
.field public static final CREATOR:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/dex/dexopt/ProfileMetadataHeaderV1;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final classSetSize:Lcom/reandroid/arsc/item/IntegerReference;

.field public final name:Lcom/reandroid/arsc/item/StringReference;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 52
    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileMetadataHeaderV1$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/dexopt/ProfileMetadataHeaderV1$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/dex/dexopt/ProfileMetadataHeaderV1;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    const/4 v0, 0x3

    .line 32
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/container/FixedBlockContainer;-><init>(I)V

    .line 34
    new-instance v0, Lcom/reandroid/arsc/item/ShortItem;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/ShortItem;-><init>()V

    .line 35
    new-instance v1, Lcom/reandroid/dex/dexopt/ProfString;

    invoke-direct {v1, v0}, Lcom/reandroid/dex/dexopt/ProfString;-><init>(Lcom/reandroid/arsc/item/IntegerReference;)V

    iput-object v1, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataHeaderV1;->name:Lcom/reandroid/arsc/item/StringReference;

    .line 37
    new-instance v2, Lcom/reandroid/arsc/item/ShortItem;

    invoke-direct {v2}, Lcom/reandroid/arsc/item/ShortItem;-><init>()V

    iput-object v2, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataHeaderV1;->classSetSize:Lcom/reandroid/arsc/item/IntegerReference;

    const/4 v3, 0x0

    .line 39
    invoke-virtual {p0, v3, v0}, Lcom/reandroid/dex/dexopt/ProfileMetadataHeaderV1;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x1

    .line 40
    check-cast v1, Lcom/reandroid/arsc/base/Block;

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/dexopt/ProfileMetadataHeaderV1;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x2

    .line 41
    check-cast v2, Lcom/reandroid/arsc/base/Block;

    invoke-virtual {p0, v0, v2}, Lcom/reandroid/dex/dexopt/ProfileMetadataHeaderV1;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ProfileMetadataHeaderV1{name="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataHeaderV1;->name:Lcom/reandroid/arsc/item/StringReference;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", classSetSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileMetadataHeaderV1;->classSetSize:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0x7d

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
