.class public abstract Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;
.super Lcom/reandroid/dex/key/PrimitiveKey;
.source "PrimitiveKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/key/PrimitiveKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "NumberKey"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 98
    invoke-direct {p0}, Lcom/reandroid/dex/key/PrimitiveKey;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract asObject()Ljava/lang/Number;
.end method

.method public bridge synthetic asObject()Ljava/lang/Object;
    .locals 0

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;->asObject()Ljava/lang/Number;

    move-result-object p0

    return-object p0
.end method

.method public isNumber()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 111
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;->asObject()Ljava/lang/Number;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
