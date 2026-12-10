.class Lcom/reandroid/dex/data/HiddenApiIndexList$HiddenApiIndexCreator;
.super Ljava/lang/Object;
.source "HiddenApiIndexList.java"

# interfaces
.implements Lcom/reandroid/arsc/base/Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/data/HiddenApiIndexList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "HiddenApiIndexCreator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/reandroid/arsc/base/Creator<",
        "Lcom/reandroid/dex/data/HiddenApiIndex;",
        ">;"
    }
.end annotation


# instance fields
.field private final hiddenApiIndexList:Lcom/reandroid/dex/data/HiddenApiIndexList;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/data/HiddenApiIndexList;)V
    .locals 0

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 153
    iput-object p1, p0, Lcom/reandroid/dex/data/HiddenApiIndexList$HiddenApiIndexCreator;->hiddenApiIndexList:Lcom/reandroid/dex/data/HiddenApiIndexList;

    return-void
.end method


# virtual methods
.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 150
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiIndexList$HiddenApiIndexCreator;->newInstance()Lcom/reandroid/dex/data/HiddenApiIndex;

    move-result-object p0

    return-object p0
.end method

.method public newInstance()Lcom/reandroid/dex/data/HiddenApiIndex;
    .locals 1

    .line 158
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Must call newInstanceAt(index)"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic newInstanceAt(I)Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 150
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/HiddenApiIndexList$HiddenApiIndexCreator;->newInstanceAt(I)Lcom/reandroid/dex/data/HiddenApiIndex;

    move-result-object p0

    return-object p0
.end method

.method public newInstanceAt(I)Lcom/reandroid/dex/data/HiddenApiIndex;
    .locals 1

    .line 162
    new-instance v0, Lcom/reandroid/dex/data/HiddenApiIndex;

    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiIndexList$HiddenApiIndexCreator;->hiddenApiIndexList:Lcom/reandroid/dex/data/HiddenApiIndexList;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiIndexList;->getClassIdSection()Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/Section;->get(I)Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/ClassId;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/data/HiddenApiIndex;-><init>(Lcom/reandroid/dex/id/ClassId;)V

    return-object v0
.end method
