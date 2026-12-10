.class public Lcom/reandroid/dex/ins/CatchAllHandler;
.super Lcom/reandroid/dex/ins/ExceptionHandler;
.source "CatchAllHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/ins/CatchAllHandler$Compact;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 26
    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/ExceptionHandler;-><init>(I)V

    return-void
.end method

.method constructor <init>(Z)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    .line 54
    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->CATCH_ALL:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method getTypeId()Lcom/reandroid/dex/id/TypeId;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public isCatchAll()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method newCompact(Lcom/reandroid/dex/ins/TryItem;)Lcom/reandroid/dex/ins/CatchAllHandler;
    .locals 1

    .line 33
    new-instance v0, Lcom/reandroid/dex/ins/CatchAllHandler$Compact;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/ins/CatchAllHandler$Compact;-><init>(Lcom/reandroid/dex/ins/CatchAllHandler;)V

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/CatchAllHandler;->getIndex()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/ins/CatchAllHandler;->setIndex(I)V

    .line 35
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/CatchAllHandler;->setParent(Lcom/reandroid/arsc/base/Block;)V

    return-object v0
.end method

.method public traps(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method
