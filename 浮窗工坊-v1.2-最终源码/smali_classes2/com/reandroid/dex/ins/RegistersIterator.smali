.class public Lcom/reandroid/dex/ins/RegistersIterator;
.super Ljava/lang/Object;
.source "RegistersIterator.java"

# interfaces
.implements Lcom/reandroid/utils/collection/SizedSupplier;
.implements Ljava/lang/Iterable;
.implements Lcom/reandroid/dex/smali/SmaliFormat;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/reandroid/utils/collection/SizedSupplier<",
        "Lcom/reandroid/dex/ins/RegisterReference;",
        ">;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/ins/RegisterReference;",
        ">;",
        "Lcom/reandroid/dex/smali/SmaliFormat;"
    }
.end annotation


# instance fields
.field private final registersSet:Lcom/reandroid/dex/ins/RegistersSet;

.field private final registersTable:Lcom/reandroid/dex/common/RegistersTable;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/common/RegistersTable;Lcom/reandroid/dex/ins/RegistersSet;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/reandroid/dex/ins/RegistersIterator;->registersTable:Lcom/reandroid/dex/common/RegistersTable;

    .line 34
    iput-object p2, p0, Lcom/reandroid/dex/ins/RegistersIterator;->registersSet:Lcom/reandroid/dex/ins/RegistersSet;

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegistersIterator;->size()I

    move-result v0

    if-eqz v0, :cond_2

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegistersIterator;->isRange()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 69
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/RegistersIterator;->get(I)Lcom/reandroid/dex/ins/RegisterReference;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/ins/RegisterReference;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 70
    const-string v1, " .. "

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    add-int/lit8 v0, v0, -0x1

    .line 71
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/RegistersIterator;->get(I)Lcom/reandroid/dex/ins/RegisterReference;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/RegisterReference;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void

    :cond_0
    :goto_0
    if-ge v2, v0, :cond_2

    if-eqz v2, :cond_1

    .line 77
    const-string v1, ", "

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 79
    :cond_1
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/RegistersIterator;->get(I)Lcom/reandroid/dex/ins/RegisterReference;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/ins/RegisterReference;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 88
    :cond_0
    instance-of v1, p1, Lcom/reandroid/dex/ins/RegistersIterator;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 91
    :cond_1
    check-cast p1, Lcom/reandroid/dex/ins/RegistersIterator;

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegistersIterator;->size()I

    move-result v1

    .line 93
    invoke-virtual {p1}, Lcom/reandroid/dex/ins/RegistersIterator;->size()I

    move-result v3

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_4

    .line 97
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/ins/RegistersIterator;->get(I)Lcom/reandroid/dex/ins/RegisterReference;

    move-result-object v4

    invoke-virtual {p1, v3}, Lcom/reandroid/dex/ins/RegistersIterator;->get(I)Lcom/reandroid/dex/ins/RegisterReference;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/reandroid/dex/ins/RegisterReference;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    return v2

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    return v0
.end method

.method public get(I)Lcom/reandroid/dex/ins/RegisterReference;
    .locals 2

    .line 39
    new-instance v0, Lcom/reandroid/dex/ins/RegisterReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegistersIterator;->getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegistersIterator;->getRegistersSet()Lcom/reandroid/dex/ins/RegistersSet;

    move-result-object p0

    invoke-direct {v0, v1, p0, p1}, Lcom/reandroid/dex/ins/RegisterReference;-><init>(Lcom/reandroid/dex/common/RegistersTable;Lcom/reandroid/dex/ins/RegistersSet;I)V

    return-object v0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 27
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/RegistersIterator;->get(I)Lcom/reandroid/dex/ins/RegisterReference;

    move-result-object p0

    return-object p0
.end method

.method public getRegistersSet()Lcom/reandroid/dex/ins/RegistersSet;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/reandroid/dex/ins/RegistersIterator;->registersSet:Lcom/reandroid/dex/ins/RegistersSet;

    return-object p0
.end method

.method public getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/reandroid/dex/ins/RegistersIterator;->registersTable:Lcom/reandroid/dex/common/RegistersTable;

    return-object p0
.end method

.method public hashCode()I
    .locals 4

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegistersIterator;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    mul-int/lit8 v1, v1, 0x1f

    .line 108
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/RegistersIterator;->get(I)Lcom/reandroid/dex/ins/RegisterReference;

    move-result-object v3

    invoke-virtual {v3}, Lcom/reandroid/dex/ins/RegisterReference;->hashCode()I

    move-result v3

    add-int/2addr v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return v1
.end method

.method public isRange()Z
    .locals 0

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegistersIterator;->getRegistersSet()Lcom/reandroid/dex/ins/RegistersSet;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/dex/ins/RegistersSet;->getRegisterFormat()Lcom/reandroid/dex/common/RegisterFormat;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/common/RegisterFormat;->isRange()Z

    move-result p0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/RegisterReference;",
            ">;"
        }
    .end annotation

    .line 53
    new-instance v0, Lcom/reandroid/utils/collection/IndexIterator;

    invoke-direct {v0, p0}, Lcom/reandroid/utils/collection/IndexIterator;-><init>(Lcom/reandroid/utils/collection/SizedSupplier;)V

    return-object v0
.end method

.method public setSize(I)V
    .locals 0

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegistersIterator;->getRegistersSet()Lcom/reandroid/dex/ins/RegistersSet;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/reandroid/dex/ins/RegistersSet;->setRegistersCount(I)V

    return-void
.end method

.method public size()I
    .locals 0

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegistersIterator;->getRegistersSet()Lcom/reandroid/dex/ins/RegistersSet;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/dex/ins/RegistersSet;->getRegistersCount()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 117
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegistersIterator;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    if-eqz v2, :cond_0

    .line 120
    const-string v3, ", "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 122
    :cond_0
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/ins/RegistersIterator;->get(I)Lcom/reandroid/dex/ins/RegisterReference;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 124
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
