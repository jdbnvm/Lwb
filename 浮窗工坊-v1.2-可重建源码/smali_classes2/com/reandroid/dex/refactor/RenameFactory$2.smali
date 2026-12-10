.class final Lcom/reandroid/dex/refactor/RenameFactory$2;
.super Ljava/lang/Object;
.source "RenameFactory.java"

# interfaces
.implements Lcom/reandroid/dex/refactor/RenameFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/refactor/RenameFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createRename(Lcom/reandroid/dex/smali/SmaliDirective;)Lcom/reandroid/dex/refactor/Rename;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/reandroid/dex/key/Key;",
            ">(",
            "Lcom/reandroid/dex/smali/SmaliDirective;",
            ")",
            "Lcom/reandroid/dex/refactor/Rename<",
            "TT;>;"
        }
    .end annotation

    .line 45
    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->CLASS:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne p1, p0, :cond_0

    .line 46
    new-instance p0, Lcom/reandroid/dex/refactor/RenameTypes;

    invoke-direct {p0}, Lcom/reandroid/dex/refactor/RenameTypes;-><init>()V

    const/4 v0, 0x1

    .line 47
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/refactor/RenameTypes;->setRenameInnerClasses(Z)V

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 50
    :goto_0
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->FIELD:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne p1, v0, :cond_1

    .line 51
    new-instance p0, Lcom/reandroid/dex/refactor/RenameFields;

    invoke-direct {p0}, Lcom/reandroid/dex/refactor/RenameFields;-><init>()V

    .line 53
    :cond_1
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->METHOD:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne p1, v0, :cond_2

    .line 54
    new-instance p0, Lcom/reandroid/dex/refactor/RenameMethods;

    invoke-direct {p0}, Lcom/reandroid/dex/refactor/RenameMethods;-><init>()V

    .line 56
    :cond_2
    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/refactor/Rename;

    return-object p0
.end method
