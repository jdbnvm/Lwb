.class public Lcom/reandroid/arsc/array/ResValueMapArray;
.super Lcom/reandroid/arsc/array/CompoundItemArray;
.source "ResValueMapArray.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/array/CompoundItemArray<",
        "Lcom/reandroid/arsc/value/ResValueMap;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/reandroid/arsc/array/CompoundItemArray;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 20
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/ResValueMapArray;->newInstance()Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object p0

    return-object p0
.end method

.method public newInstance()Lcom/reandroid/arsc/value/ResValueMap;
    .locals 0

    .line 27
    new-instance p0, Lcom/reandroid/arsc/value/ResValueMap;

    invoke-direct {p0}, Lcom/reandroid/arsc/value/ResValueMap;-><init>()V

    return-object p0
.end method
