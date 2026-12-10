.class public abstract Lcom/reandroid/dex/smali/model/SmaliValue;
.super Lcom/reandroid/dex/smali/model/Smali;
.source "SmaliValue.java"

# interfaces
.implements Lcom/reandroid/dex/key/KeyReference;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/Smali;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract getKey()Lcom/reandroid/dex/key/Key;
.end method

.method public abstract getValueType()Lcom/reandroid/dex/value/DexValueType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/value/DexValueType<",
            "*>;"
        }
    .end annotation
.end method

.method public abstract parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract setKey(Lcom/reandroid/dex/key/Key;)V
.end method
