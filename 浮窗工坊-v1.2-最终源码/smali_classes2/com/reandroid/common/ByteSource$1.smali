.class final Lcom/reandroid/common/ByteSource$1;
.super Ljava/lang/Object;
.source "ByteSource.java"

# interfaces
.implements Lcom/reandroid/common/ByteSource;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/common/ByteSource;->of([BII)Lcom/reandroid/common/ByteSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$bytes:[B

.field final synthetic val$size:I

.field final synthetic val$start:I


# direct methods
.method constructor <init>([BII)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/reandroid/common/ByteSource$1;->val$bytes:[B

    iput p2, p0, Lcom/reandroid/common/ByteSource$1;->val$start:I

    iput p3, p0, Lcom/reandroid/common/ByteSource$1;->val$size:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public length()I
    .locals 0

    .line 54
    iget p0, p0, Lcom/reandroid/common/ByteSource$1;->val$size:I

    return p0
.end method

.method public read(I)B
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/reandroid/common/ByteSource$1;->val$bytes:[B

    aget-byte p0, p0, p1

    return p0
.end method

.method public read(I[BII)V
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/reandroid/common/ByteSource$1;->val$bytes:[B

    iget p0, p0, Lcom/reandroid/common/ByteSource$1;->val$start:I

    add-int/2addr p0, p1

    invoke-static {v0, p0, p2, p3, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method
