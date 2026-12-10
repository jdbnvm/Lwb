.class public Lcom/reandroid/arsc/item/NumberLongReference;
.super Ljava/lang/Object;
.source "NumberLongReference.java"

# interfaces
.implements Lcom/reandroid/arsc/item/LongReference;


# instance fields
.field private value:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(J)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-wide p1, p0, Lcom/reandroid/arsc/item/NumberLongReference;->value:J

    return-void
.end method


# virtual methods
.method public get()I
    .locals 2

    .line 30
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/NumberLongReference;->getLong()J

    move-result-wide v0

    long-to-int p0, v0

    return p0
.end method

.method public getLong()J
    .locals 2

    .line 38
    iget-wide v0, p0, Lcom/reandroid/arsc/item/NumberLongReference;->value:J

    return-wide v0
.end method

.method public set(I)V
    .locals 2

    int-to-long v0, p1

    .line 34
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/item/NumberLongReference;->set(J)V

    return-void
.end method

.method public set(J)V
    .locals 0

    .line 42
    iput-wide p1, p0, Lcom/reandroid/arsc/item/NumberLongReference;->value:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/NumberLongReference;->getLong()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
