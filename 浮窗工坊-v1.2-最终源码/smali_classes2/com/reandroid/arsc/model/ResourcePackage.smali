.class public Lcom/reandroid/arsc/model/ResourcePackage;
.super Ljava/lang/Object;
.source "ResourcePackage.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/arsc/model/ResourceType;",
        ">;"
    }
.end annotation


# instance fields
.field private final packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/reandroid/arsc/model/ResourcePackage;->packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 53
    :cond_0
    instance-of v1, p1, Lcom/reandroid/arsc/model/ResourcePackage;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 56
    :cond_1
    check-cast p1, Lcom/reandroid/arsc/model/ResourcePackage;

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourcePackage;->getId()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourcePackage;->getId()I

    move-result p1

    if-ne p0, p1, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public getId()I
    .locals 0

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourcePackage;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getId()I

    move-result p0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourcePackage;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/reandroid/arsc/model/ResourcePackage;->packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourcePackage;->getId()I

    move-result p0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/model/ResourceType;",
            ">;"
        }
    .end annotation

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourcePackage;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTypes()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourcePackage;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
