.class public abstract Lcom/reandroid/dex/model/Dex;
.super Ljava/lang/Object;
.source "Dex.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliFormat;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;
.end method

.method public abstract isRemoved()Z
.end method

.method public abstract removeSelf()V
.end method

.method public toSmaliString()Ljava/lang/String;
    .locals 0

    .line 33
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliWriter;->toStringSafe(Lcom/reandroid/dex/smali/SmaliFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/dex/model/Dex;->toSmaliString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public abstract uses(Lcom/reandroid/dex/key/Key;)Z
.end method
