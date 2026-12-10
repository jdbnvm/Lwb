.class public Lcom/reandroid/dex/smali/SmaliValidateException;
.super Ljava/io/IOException;
.source "SmaliValidateException.java"


# instance fields
.field private final smali:Lcom/reandroid/dex/smali/model/Smali;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/reandroid/dex/smali/model/Smali;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 30
    iput-object p2, p0, Lcom/reandroid/dex/smali/SmaliValidateException;->smali:Lcom/reandroid/dex/smali/model/Smali;

    return-void
.end method


# virtual methods
.method public getMessage()Ljava/lang/String;
    .locals 2

    .line 35
    invoke-super {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 36
    iget-object p0, p0, Lcom/reandroid/dex/smali/SmaliValidateException;->smali:Lcom/reandroid/dex/smali/model/Smali;

    if-eqz p0, :cond_2

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/Smali;->getOrigin()Lcom/reandroid/common/Origin;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 42
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 45
    :cond_0
    instance-of v1, p0, Lcom/reandroid/dex/smali/model/SmaliDef;

    if-nez v1, :cond_1

    .line 48
    const-class v1, Lcom/reandroid/dex/smali/model/SmaliDef;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/model/Smali;->getParentInstance(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    :cond_1
    if-nez p0, :cond_3

    :cond_2
    return-object v0

    .line 53
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n at "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/Smali;->toDebugString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
