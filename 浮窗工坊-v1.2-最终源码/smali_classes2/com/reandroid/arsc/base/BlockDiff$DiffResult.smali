.class public Lcom/reandroid/arsc/base/BlockDiff$DiffResult;
.super Ljava/lang/Object;
.source "BlockDiff.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/base/BlockDiff;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DiffResult"
.end annotation


# instance fields
.field public final BLOCK_A:Lcom/reandroid/arsc/base/BlockLocator$Result;

.field public final BLOCK_B:Lcom/reandroid/arsc/base/BlockLocator$Result;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/base/BlockLocator$Result;Lcom/reandroid/arsc/base/BlockLocator$Result;)V
    .locals 0

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    iput-object p1, p0, Lcom/reandroid/arsc/base/BlockDiff$DiffResult;->BLOCK_A:Lcom/reandroid/arsc/base/BlockLocator$Result;

    .line 98
    iput-object p2, p0, Lcom/reandroid/arsc/base/BlockDiff$DiffResult;->BLOCK_B:Lcom/reandroid/arsc/base/BlockLocator$Result;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 3

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BLOCK_A {"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 105
    iget-object v1, p0, Lcom/reandroid/arsc/base/BlockDiff$DiffResult;->BLOCK_A:Lcom/reandroid/arsc/base/BlockLocator$Result;

    const-string v2, "null"

    if-eqz v1, :cond_0

    .line 106
    invoke-virtual {v1}, Lcom/reandroid/arsc/base/BlockLocator$Result;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 108
    :cond_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    :goto_0
    const-string v1, "}, BLOCK_B {"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    iget-object p0, p0, Lcom/reandroid/arsc/base/BlockDiff$DiffResult;->BLOCK_B:Lcom/reandroid/arsc/base/BlockLocator$Result;

    if-eqz p0, :cond_1

    .line 112
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockLocator$Result;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 114
    :cond_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    :goto_1
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
