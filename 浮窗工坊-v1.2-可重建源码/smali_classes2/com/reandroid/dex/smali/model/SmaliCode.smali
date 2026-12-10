.class public Lcom/reandroid/dex/smali/model/SmaliCode;
.super Lcom/reandroid/dex/smali/model/Smali;
.source "SmaliCode.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/Smali;-><init>()V

    return-void
.end method


# virtual methods
.method public buildOrigin()Ljava/lang/String;
    .locals 2

    .line 38
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCode;->getOrigin()Lcom/reandroid/common/Origin;

    move-result-object v1

    if-eqz v1, :cond_0

    const/16 p0, 0xa

    .line 41
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 42
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 44
    :cond_0
    const-class v1, Lcom/reandroid/dex/smali/model/SmaliMethod;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/model/SmaliCode;->getParentInstance(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliMethod;

    if-eqz p0, :cond_1

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 48
    const-string v1, " on method: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 53
    :cond_1
    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getCodeSet()Lcom/reandroid/dex/smali/model/SmaliCodeSet;
    .locals 1

    .line 31
    const-class v0, Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliCode;->getParentInstance(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    return-object p0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method
