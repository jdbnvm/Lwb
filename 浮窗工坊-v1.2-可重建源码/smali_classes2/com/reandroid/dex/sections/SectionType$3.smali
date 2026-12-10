.class final Lcom/reandroid/dex/sections/SectionType$3;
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
        "Lcom/reandroid/dex/id/StringId;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x0

    .line 152
    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/dex/sections/SectionType;-><init>(Ljava/lang/String;ILcom/reandroid/dex/sections/SectionType$1;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic createSection(Lcom/reandroid/dex/base/IntegerPair;)Lcom/reandroid/dex/sections/Section;
    .locals 0

    .line 152
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/SectionType$3;->createSection(Lcom/reandroid/dex/base/IntegerPair;)Lcom/reandroid/dex/sections/StringIdSection;

    move-result-object p0

    return-object p0
.end method

.method public createSection(Lcom/reandroid/dex/base/IntegerPair;)Lcom/reandroid/dex/sections/StringIdSection;
    .locals 1

    .line 175
    new-instance v0, Lcom/reandroid/dex/sections/StringIdSection;

    invoke-direct {v0, p1, p0}, Lcom/reandroid/dex/sections/StringIdSection;-><init>(Lcom/reandroid/dex/base/IntegerPair;Lcom/reandroid/dex/sections/SectionType;)V

    return-object v0
.end method

.method public getReferenceType()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isIdSection()Z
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

    .line 152
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionType$3;->newInstance()Lcom/reandroid/dex/id/StringId;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newInstance()Lcom/reandroid/dex/common/SectionItem;
    .locals 0

    .line 152
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionType$3;->newInstance()Lcom/reandroid/dex/id/StringId;

    move-result-object p0

    return-object p0
.end method

.method public newInstance()Lcom/reandroid/dex/id/StringId;
    .locals 0

    .line 156
    new-instance p0, Lcom/reandroid/dex/id/StringId;

    invoke-direct {p0}, Lcom/reandroid/dex/id/StringId;-><init>()V

    return-object p0
.end method
