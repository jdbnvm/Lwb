.class final Lcom/reandroid/dex/sections/SectionType$4;
.super Lcom/reandroid/dex/sections/SectionType;
.source "SectionType.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/sections/SectionType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/sections/SectionType<",
        "Lcom/reandroid/dex/data/StringData;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x0

    .line 180
    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/dex/sections/SectionType;-><init>(Ljava/lang/String;ILcom/reandroid/dex/sections/SectionType$1;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic createSection(Lcom/reandroid/dex/base/IntegerPair;)Lcom/reandroid/dex/sections/Section;
    .locals 0

    .line 180
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionType$4;->createSection(Lcom/reandroid/dex/base/IntegerPair;)Lcom/reandroid/dex/sections/StringDataSection;

    move-result-object p0

    return-object p0
.end method

.method public createSection(Lcom/reandroid/dex/base/IntegerPair;)Lcom/reandroid/dex/sections/StringDataSection;
    .locals 1

    .line 198
    new-instance v0, Lcom/reandroid/dex/sections/StringDataSection;

    invoke-direct {v0, p1, p0}, Lcom/reandroid/dex/sections/StringDataSection;-><init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/dex/sections/SectionType;)V

    return-object v0
.end method

.method public isDataSection()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public isSharedSection()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 180
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionType$4;->newInstance()Lcom/reandroid/dex/data/StringData;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newInstance()Lcom/reandroid/dex/common/SectionItem;
    .locals 0

    .line 180
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionType$4;->newInstance()Lcom/reandroid/dex/data/StringData;

    move-result-object p0

    return-object p0
.end method

.method public newInstance()Lcom/reandroid/dex/data/StringData;
    .locals 0

    .line 183
    new-instance p0, Lcom/reandroid/dex/data/StringData;

    invoke-direct {p0}, Lcom/reandroid/dex/data/StringData;-><init>()V

    return-object p0
.end method
