.class Lcom/reandroid/dex/key/TypeKey$PrimitiveTypeKey;
.super Lcom/reandroid/dex/key/TypeKey;
.source "TypeKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/key/TypeKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "PrimitiveTypeKey"
.end annotation


# instance fields
.field private final sourceName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 851
    invoke-direct {p0, p1}, Lcom/reandroid/dex/key/TypeKey;-><init>(Ljava/lang/String;)V

    .line 852
    iput-object p2, p0, Lcom/reandroid/dex/key/TypeKey$PrimitiveTypeKey;->sourceName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public contents()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/Key;",
            ">;"
        }
    .end annotation

    .line 935
    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getBinaryName()Ljava/lang/String;
    .locals 0

    .line 857
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey$PrimitiveTypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getDeclaring()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    return-object p0
.end method

.method public getPackage()Lcom/reandroid/dex/key/PackageKey;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getSourceName()Ljava/lang/String;
    .locals 0

    .line 869
    iget-object p0, p0, Lcom/reandroid/dex/key/TypeKey$PrimitiveTypeKey;->sourceName:Ljava/lang/String;

    return-object p0
.end method

.method public isClassDefinition()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isInnerName()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isOuterOf(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isOuterOf(Lcom/reandroid/dex/key/TypeKey;Z)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isPackage(Lcom/reandroid/dex/key/PackageKey;Z)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isPrimitive()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public isPrimitiveArray()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isPrimitiveComponent()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public isTypeArray()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isTypeObject()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isWide()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 847
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/TypeKey$PrimitiveTypeKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 923
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey$PrimitiveTypeKey;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 924
    check-cast p2, Lcom/reandroid/dex/key/TypeKey;

    return-object p2

    :cond_0
    return-object p0
.end method

.method public types()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation

    .line 931
    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public uses(Lcom/reandroid/dex/key/Key;)Z
    .locals 0

    .line 865
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey$PrimitiveTypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method
