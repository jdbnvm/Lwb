.class public Lcom/reandroid/dex/ins/RegistersSetEditor;
.super Ljava/lang/Object;
.source "RegistersSetEditor.java"

# interfaces
.implements Lcom/reandroid/common/ArraySupplier;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/reandroid/common/ArraySupplier<",
        "Lcom/reandroid/dex/ins/RegisterReference$Editor;",
        ">;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/ins/RegisterReference$Editor;",
        ">;"
    }
.end annotation


# static fields
.field private static final DEFAULT_CAPACITY:I = 0x2

.field public static final EMPTY:Lcom/reandroid/dex/ins/RegistersSetEditor;


# instance fields
.field private elements:[Lcom/reandroid/dex/ins/RegisterReference$Editor;

.field private size:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 147
    new-instance v0, Lcom/reandroid/dex/ins/RegistersSetEditor$1;

    invoke-direct {v0}, Lcom/reandroid/dex/ins/RegistersSetEditor$1;-><init>()V

    sput-object v0, Lcom/reandroid/dex/ins/RegistersSetEditor;->EMPTY:Lcom/reandroid/dex/ins/RegistersSetEditor;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private availableCapacity()I
    .locals 1

    .line 122
    iget-object v0, p0, Lcom/reandroid/dex/ins/RegistersSetEditor;->elements:[Lcom/reandroid/dex/ins/RegisterReference$Editor;

    if-eqz v0, :cond_0

    .line 124
    array-length v0, v0

    iget p0, p0, Lcom/reandroid/dex/ins/RegistersSetEditor;->size:I

    sub-int/2addr v0, p0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private ensureCapacity()V
    .locals 1

    .line 99
    iget v0, p0, Lcom/reandroid/dex/ins/RegistersSetEditor;->size:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    .line 104
    :goto_0
    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/RegistersSetEditor;->ensureCapacity(I)V

    return-void
.end method

.method private ensureCapacity(I)V
    .locals 3

    .line 107
    invoke-direct {p0}, Lcom/reandroid/dex/ins/RegistersSetEditor;->availableCapacity()I

    move-result v0

    if-lt v0, p1, :cond_0

    return-void

    .line 110
    :cond_0
    iget v0, p0, Lcom/reandroid/dex/ins/RegistersSetEditor;->size:I

    add-int/2addr p1, v0

    .line 112
    new-array p1, p1, [Lcom/reandroid/dex/ins/RegisterReference$Editor;

    .line 113
    iget-object v1, p0, Lcom/reandroid/dex/ins/RegistersSetEditor;->elements:[Lcom/reandroid/dex/ins/RegisterReference$Editor;

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    const/4 v2, 0x0

    .line 118
    invoke-static {v1, v2, p1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 119
    iput-object p1, p0, Lcom/reandroid/dex/ins/RegistersSetEditor;->elements:[Lcom/reandroid/dex/ins/RegisterReference$Editor;

    return-void

    .line 115
    :cond_1
    iput-object p1, p0, Lcom/reandroid/dex/ins/RegistersSetEditor;->elements:[Lcom/reandroid/dex/ins/RegisterReference$Editor;

    return-void
.end method

.method public static of(Lcom/reandroid/dex/common/RegistersTable;Lcom/reandroid/dex/ins/RegistersSet;)Lcom/reandroid/dex/ins/RegistersSetEditor;
    .locals 4

    if-nez p1, :cond_0

    .line 131
    sget-object p0, Lcom/reandroid/dex/ins/RegistersSetEditor;->EMPTY:Lcom/reandroid/dex/ins/RegistersSetEditor;

    return-object p0

    .line 133
    :cond_0
    invoke-interface {p1}, Lcom/reandroid/dex/ins/RegistersSet;->getRegistersCount()I

    move-result v0

    if-nez v0, :cond_1

    .line 135
    sget-object p0, Lcom/reandroid/dex/ins/RegistersSetEditor;->EMPTY:Lcom/reandroid/dex/ins/RegistersSetEditor;

    return-object p0

    .line 137
    :cond_1
    new-instance v1, Lcom/reandroid/dex/ins/RegistersSetEditor;

    invoke-direct {v1}, Lcom/reandroid/dex/ins/RegistersSetEditor;-><init>()V

    .line 138
    invoke-direct {v1, v0}, Lcom/reandroid/dex/ins/RegistersSetEditor;->ensureCapacity(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    .line 140
    new-instance v3, Lcom/reandroid/dex/ins/RegisterReference;

    invoke-direct {v3, p0, p1, v2}, Lcom/reandroid/dex/ins/RegisterReference;-><init>(Lcom/reandroid/dex/common/RegistersTable;Lcom/reandroid/dex/ins/RegistersSet;I)V

    .line 141
    invoke-virtual {v3}, Lcom/reandroid/dex/ins/RegisterReference;->toEditor()Lcom/reandroid/dex/ins/RegisterReference$Editor;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/reandroid/dex/ins/RegistersSetEditor;->add(Lcom/reandroid/dex/ins/RegisterReference$Editor;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v1
.end method


# virtual methods
.method public add(Lcom/reandroid/dex/ins/RegisterReference$Editor;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 80
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/dex/ins/RegistersSetEditor;->ensureCapacity()V

    .line 81
    iget-object v0, p0, Lcom/reandroid/dex/ins/RegistersSetEditor;->elements:[Lcom/reandroid/dex/ins/RegisterReference$Editor;

    iget v1, p0, Lcom/reandroid/dex/ins/RegistersSetEditor;->size:I

    aput-object p1, v0, v1

    add-int/lit8 v1, v1, 0x1

    .line 82
    iput v1, p0, Lcom/reandroid/dex/ins/RegistersSetEditor;->size:I

    return-void
.end method

.method public add(Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/RegisterReference$Editor;",
            ">;)V"
        }
    .end annotation

    .line 72
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 73
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/RegisterReference$Editor;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/RegistersSetEditor;->add(Lcom/reandroid/dex/ins/RegisterReference$Editor;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public apply()V
    .locals 1

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegistersSetEditor;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/RegisterReference$Editor;

    .line 35
    invoke-virtual {v0}, Lcom/reandroid/dex/ins/RegisterReference$Editor;->apply()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 42
    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/ins/RegistersSetEditor;->elements:[Lcom/reandroid/dex/ins/RegisterReference$Editor;

    if-nez p0, :cond_1

    return v0

    .line 46
    :cond_1
    array-length v1, p0

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p0, v2

    .line 47
    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return v0
.end method

.method public get(I)Lcom/reandroid/dex/ins/RegisterReference$Editor;
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/reandroid/dex/ins/RegistersSetEditor;->elements:[Lcom/reandroid/dex/ins/RegisterReference$Editor;

    if-eqz p0, :cond_0

    .line 63
    aget-object p0, p0, p1

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/RegistersSetEditor;->get(I)Lcom/reandroid/dex/ins/RegisterReference$Editor;

    move-result-object p0

    return-object p0
.end method

.method public getCount()I
    .locals 0

    .line 69
    iget p0, p0, Lcom/reandroid/dex/ins/RegistersSetEditor;->size:I

    return p0
.end method

.method public isEmpty()Z
    .locals 0

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegistersSetEditor;->getCount()I

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/RegisterReference$Editor;",
            ">;"
        }
    .end annotation

    .line 58
    invoke-static {p0}, Lcom/reandroid/utils/collection/ArraySupplierIterator;->of(Lcom/reandroid/common/ArraySupplier;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public trimToSize()V
    .locals 4

    .line 85
    invoke-direct {p0}, Lcom/reandroid/dex/ins/RegistersSetEditor;->availableCapacity()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 88
    :cond_0
    iget v0, p0, Lcom/reandroid/dex/ins/RegistersSetEditor;->size:I

    if-nez v0, :cond_1

    const/4 v0, 0x0

    .line 90
    iput-object v0, p0, Lcom/reandroid/dex/ins/RegistersSetEditor;->elements:[Lcom/reandroid/dex/ins/RegisterReference$Editor;

    return-void

    .line 93
    :cond_1
    new-array v1, v0, [Lcom/reandroid/dex/ins/RegisterReference$Editor;

    .line 94
    iget-object v2, p0, Lcom/reandroid/dex/ins/RegistersSetEditor;->elements:[Lcom/reandroid/dex/ins/RegisterReference$Editor;

    const/4 v3, 0x0

    invoke-static {v2, v3, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 95
    iput-object v1, p0, Lcom/reandroid/dex/ins/RegistersSetEditor;->elements:[Lcom/reandroid/dex/ins/RegisterReference$Editor;

    return-void
.end method
