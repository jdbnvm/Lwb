.class final Lcom/reandroid/dex/common/RegisterFormat$2;
.super Lcom/reandroid/dex/common/RegisterFormat;
.source "RegisterFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/common/RegisterFormat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I)V
    .locals 0

    .line 147
    invoke-direct {p0, p1, p2, p3}, Lcom/reandroid/dex/common/RegisterFormat;-><init>(Ljava/lang/String;[Lcom/reandroid/dex/common/RegisterType;[I)V

    return-void
.end method


# virtual methods
.method public get(I)Lcom/reandroid/dex/common/RegisterType;
    .locals 0

    .line 150
    sget-object p0, Lcom/reandroid/dex/common/RegisterType;->READ:Lcom/reandroid/dex/common/RegisterType;

    return-object p0
.end method

.method public isOut()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public isRange()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public isWide(I)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public limit(I)I
    .locals 0

    const p0, 0xffff

    return p0
.end method
