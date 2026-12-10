.class public Lcom/reandroid/dex/key/DataKey;
.super Ljava/lang/Object;
.source "DataKey.java"

# interfaces
.implements Lcom/reandroid/dex/key/Key;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/data/DataItem;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/reandroid/dex/key/Key;"
    }
.end annotation


# instance fields
.field private final item:Lcom/reandroid/dex/data/DataItem;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/data/DataItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/reandroid/dex/key/DataKey;->item:Lcom/reandroid/dex/data/DataItem;

    return-void
.end method

.method private getOffset()I
    .locals 0

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/dex/key/DataKey;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DataItem;->getOffset()I

    move-result p0

    return p0
.end method


# virtual methods
.method public compareTo(Ljava/lang/Object;)I
    .locals 3

    const/4 v0, 0x0

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    if-eqz p1, :cond_3

    .line 41
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-ne v1, v2, :cond_3

    .line 44
    check-cast p1, Lcom/reandroid/dex/key/DataKey;

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/dex/key/DataKey;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/DataKey;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    .line 48
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/DataKey;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/DataItem;->getIndex()I

    move-result p0

    .line 49
    invoke-virtual {p1}, Lcom/reandroid/dex/key/DataKey;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p1

    invoke-virtual {p1}, Lcom/reandroid/dex/data/DataItem;->getIndex()I

    move-result p1

    .line 48
    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compareUnsigned(II)I

    move-result p0

    if-eqz p0, :cond_2

    return p0

    :cond_2
    const/4 p0, 0x1

    return p0

    .line 42
    :cond_3
    invoke-static {p0, p1}, Lcom/reandroid/utils/StringsUtil;->compareToString(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    if-eqz p1, :cond_1

    .line 61
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-ne v0, v1, :cond_1

    .line 64
    check-cast p1, Lcom/reandroid/dex/key/DataKey;

    .line 65
    iget-object p0, p0, Lcom/reandroid/dex/key/DataKey;->item:Lcom/reandroid/dex/data/DataItem;

    iget-object p1, p1, Lcom/reandroid/dex/key/DataKey;->item:Lcom/reandroid/dex/data/DataItem;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public getItem()Lcom/reandroid/dex/data/DataItem;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 30
    iget-object p0, p0, Lcom/reandroid/dex/key/DataKey;->item:Lcom/reandroid/dex/data/DataItem;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/reandroid/dex/key/DataKey;->item:Lcom/reandroid/dex/data/DataItem;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 74
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lcom/reandroid/dex/key/DataKey;->getOffset()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": {"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/DataKey;->getItem()Lcom/reandroid/dex/data/DataItem;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "}"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
