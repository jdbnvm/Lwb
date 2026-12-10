.class public Lcom/reandroid/dex/debug/DebugEpilogueBlock;
.super Lcom/reandroid/dex/debug/DebugElementBlock;
.source "DebugEpilogueBlock.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    sget-object v0, Lcom/reandroid/dex/debug/DebugElementType;->EPILOGUE:Lcom/reandroid/dex/debug/DebugElementType;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/debug/DebugElementBlock;-><init>(Lcom/reandroid/dex/debug/DebugElementType;)V

    return-void
.end method


# virtual methods
.method public fromSmali(Lcom/reandroid/dex/smali/model/Smali;)V
    .locals 2

    .line 29
    invoke-super {p0, p1}, Lcom/reandroid/dex/debug/DebugElementBlock;->fromSmali(Lcom/reandroid/dex/smali/model/Smali;)V

    .line 30
    instance-of p0, p1, Lcom/reandroid/dex/smali/model/SmaliDebugEpilogue;

    if-eqz p0, :cond_0

    return-void

    .line 31
    :cond_0
    new-instance p0, Ljava/lang/ClassCastException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Mismatch class: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ", expecting: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-class v0, Lcom/reandroid/dex/smali/model/SmaliDebugEpilogue;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/ClassCastException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getElementType()Lcom/reandroid/dex/debug/DebugElementType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "Lcom/reandroid/dex/debug/DebugEpilogueBlock;",
            ">;"
        }
    .end annotation

    .line 37
    sget-object p0, Lcom/reandroid/dex/debug/DebugElementType;->EPILOGUE:Lcom/reandroid/dex/debug/DebugElementType;

    return-object p0
.end method
