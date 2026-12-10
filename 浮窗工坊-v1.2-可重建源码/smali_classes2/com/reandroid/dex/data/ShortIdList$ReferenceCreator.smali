.class Lcom/reandroid/dex/data/ShortIdList$ReferenceCreator;
.super Ljava/lang/Object;
.source "ShortIdList.java"

# interfaces
.implements Lcom/reandroid/arsc/base/Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/data/ShortIdList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ReferenceCreator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/id/IdItem;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/reandroid/arsc/base/Creator<",
        "Lcom/reandroid/dex/reference/ShortIdReference<",
        "TT;>;>;"
    }
.end annotation


# instance fields
.field private final sectionType:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final usageType:I


# direct methods
.method constructor <init>(Lcom/reandroid/dex/sections/SectionType;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;I)V"
        }
    .end annotation

    .line 242
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 243
    iput-object p1, p0, Lcom/reandroid/dex/data/ShortIdList$ReferenceCreator;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    .line 244
    iput p2, p0, Lcom/reandroid/dex/data/ShortIdList$ReferenceCreator;->usageType:I

    return-void
.end method


# virtual methods
.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 237
    invoke-virtual {p0}, Lcom/reandroid/dex/data/ShortIdList$ReferenceCreator;->newInstance()Lcom/reandroid/dex/reference/ShortIdReference;

    move-result-object p0

    return-object p0
.end method

.method public newInstance()Lcom/reandroid/dex/reference/ShortIdReference;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/reference/ShortIdReference<",
            "TT;>;"
        }
    .end annotation

    .line 249
    new-instance v0, Lcom/reandroid/dex/reference/ShortIdReference;

    iget-object v1, p0, Lcom/reandroid/dex/data/ShortIdList$ReferenceCreator;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    iget p0, p0, Lcom/reandroid/dex/data/ShortIdList$ReferenceCreator;->usageType:I

    invoke-direct {v0, v1, p0}, Lcom/reandroid/dex/reference/ShortIdReference;-><init>(Lcom/reandroid/dex/sections/SectionType;I)V

    return-object v0
.end method
