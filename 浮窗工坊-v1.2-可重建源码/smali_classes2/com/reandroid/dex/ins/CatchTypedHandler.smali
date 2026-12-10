.class public Lcom/reandroid/dex/ins/CatchTypedHandler;
.super Lcom/reandroid/dex/ins/ExceptionHandler;
.source "CatchTypedHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/ins/CatchTypedHandler$Compact;
    }
.end annotation


# instance fields
.field private final typeId:Lcom/reandroid/dex/reference/Ule128IdItemReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/reference/Ule128IdItemReference<",
            "Lcom/reandroid/dex/id/TypeId;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x1

    .line 34
    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/ExceptionHandler;-><init>(I)V

    .line 35
    new-instance v0, Lcom/reandroid/dex/reference/Ule128IdItemReference;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    sget v2, Lcom/reandroid/dex/base/UsageMarker;->USAGE_INSTRUCTION:I

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/reference/Ule128IdItemReference;-><init>(Lcom/reandroid/dex/sections/SectionType;I)V

    iput-object v0, p0, Lcom/reandroid/dex/ins/CatchTypedHandler;->typeId:Lcom/reandroid/dex/reference/Ule128IdItemReference;

    const/4 v1, 0x0

    .line 36
    invoke-virtual {p0, v1, v0}, Lcom/reandroid/dex/ins/CatchTypedHandler;->addChild(ILcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method constructor <init>(Lcom/reandroid/dex/reference/Ule128IdItemReference;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/reference/Ule128IdItemReference<",
            "Lcom/reandroid/dex/id/TypeId;",
            ">;)V"
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/reandroid/dex/ins/CatchTypedHandler;->typeId:Lcom/reandroid/dex/reference/Ule128IdItemReference;

    return-void
.end method


# virtual methods
.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;)V
    .locals 2

    .line 95
    move-object v0, p1

    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliCodeCatch;

    .line 96
    iget-object v1, p0, Lcom/reandroid/dex/ins/CatchTypedHandler;->typeId:Lcom/reandroid/dex/reference/Ule128IdItemReference;

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliCodeCatch;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    .line 97
    invoke-super {p0, p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;)V

    return-void
.end method

.method public getKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/CatchTypedHandler;->getTypeUle128()Lcom/reandroid/dex/reference/Ule128IdItemReference;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    .line 77
    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->CATCH:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method public getTypeId()Lcom/reandroid/dex/id/TypeId;
    .locals 0

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/CatchTypedHandler;->getTypeUle128()Lcom/reandroid/dex/reference/Ule128IdItemReference;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/id/TypeId;

    return-object p0
.end method

.method getTypeUle128()Lcom/reandroid/dex/reference/Ule128IdItemReference;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/reference/Ule128IdItemReference<",
            "Lcom/reandroid/dex/id/TypeId;",
            ">;"
        }
    .end annotation

    .line 73
    iget-object p0, p0, Lcom/reandroid/dex/ins/CatchTypedHandler;->typeId:Lcom/reandroid/dex/reference/Ule128IdItemReference;

    return-object p0
.end method

.method public isCatchAll()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/ins/ExceptionHandler;)V
    .locals 0

    .line 88
    invoke-super {p0, p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->merge(Lcom/reandroid/dex/ins/ExceptionHandler;)V

    .line 89
    check-cast p1, Lcom/reandroid/dex/ins/CatchTypedHandler;

    .line 90
    iget-object p0, p0, Lcom/reandroid/dex/ins/CatchTypedHandler;->typeId:Lcom/reandroid/dex/reference/Ule128IdItemReference;

    iget-object p1, p1, Lcom/reandroid/dex/ins/CatchTypedHandler;->typeId:Lcom/reandroid/dex/reference/Ule128IdItemReference;

    invoke-virtual {p1}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method newCompact(Lcom/reandroid/dex/ins/TryItem;)Lcom/reandroid/dex/ins/CatchTypedHandler;
    .locals 1

    .line 44
    new-instance v0, Lcom/reandroid/dex/ins/CatchTypedHandler$Compact;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/ins/CatchTypedHandler$Compact;-><init>(Lcom/reandroid/dex/ins/CatchTypedHandler;)V

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/CatchTypedHandler;->getIndex()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/ins/CatchTypedHandler;->setIndex(I)V

    .line 46
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/CatchTypedHandler;->setParent(Lcom/reandroid/arsc/base/Block;)V

    return-object v0
.end method

.method public onRemove()V
    .locals 1

    .line 82
    invoke-super {p0}, Lcom/reandroid/dex/ins/ExceptionHandler;->onRemove()V

    .line 83
    iget-object p0, p0, Lcom/reandroid/dex/ins/CatchTypedHandler;->typeId:Lcom/reandroid/dex/reference/Ule128IdItemReference;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->setItem(Lcom/reandroid/dex/id/IdItem;)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/CatchTypedHandler;->getTypeUle128()Lcom/reandroid/dex/reference/Ule128IdItemReference;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/Ule128IdItemReference;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public traps(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/CatchTypedHandler;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
