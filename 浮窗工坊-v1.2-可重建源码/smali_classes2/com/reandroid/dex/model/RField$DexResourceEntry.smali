.class public Lcom/reandroid/dex/model/RField$DexResourceEntry;
.super Lcom/reandroid/arsc/model/ResourceEntry;
.source "RField.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/model/RField;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DexResourceEntry"
.end annotation


# instance fields
.field private final rField:Lcom/reandroid/dex/model/RField;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/model/RField;)V
    .locals 2

    .line 169
    sget-object v0, Lcom/reandroid/dex/model/RClass;->EMPTY_TABLE:Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->pickOrEmptyPackage()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/model/RField;->getResourceId()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/reandroid/arsc/model/ResourceEntry;-><init>(Lcom/reandroid/arsc/chunk/PackageBlock;I)V

    .line 170
    iput-object p1, p0, Lcom/reandroid/dex/model/RField$DexResourceEntry;->rField:Lcom/reandroid/dex/model/RField;

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 0

    .line 179
    invoke-virtual {p0}, Lcom/reandroid/dex/model/RField$DexResourceEntry;->getRField()Lcom/reandroid/dex/model/RField;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/RField;->getResourceName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 0

    .line 187
    sget-object p0, Lcom/reandroid/dex/model/RClass;->EMPTY_TABLE:Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/TableBlock;->pickOrEmptyPackage()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    return-object p0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getRField()Lcom/reandroid/dex/model/RField;
    .locals 0

    .line 206
    iget-object p0, p0, Lcom/reandroid/dex/model/RField$DexResourceEntry;->rField:Lcom/reandroid/dex/model/RField;

    return-object p0
.end method

.method public getResourceId()I
    .locals 0

    .line 183
    invoke-virtual {p0}, Lcom/reandroid/dex/model/RField$DexResourceEntry;->getRField()Lcom/reandroid/dex/model/RField;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/RField;->getResourceId()I

    move-result p0

    return p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    .line 175
    iget-object p0, p0, Lcom/reandroid/dex/model/RField$DexResourceEntry;->rField:Lcom/reandroid/dex/model/RField;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/RField;->getResourceType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public isEmpty()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public iterator(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 203
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public iterator(Z)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/Entry;",
            ">;"
        }
    .end annotation

    .line 199
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method
