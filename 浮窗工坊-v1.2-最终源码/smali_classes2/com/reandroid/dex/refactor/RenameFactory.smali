.class public interface abstract Lcom/reandroid/dex/refactor/RenameFactory;
.super Ljava/lang/Object;
.source "RenameFactory.java"


# static fields
.field public static final DEFAULT_FACTORY:Lcom/reandroid/dex/refactor/RenameFactory;

.field public static final RENAME_INNER_CLASSES_FACTORY:Lcom/reandroid/dex/refactor/RenameFactory;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    new-instance v0, Lcom/reandroid/dex/refactor/RenameFactory$1;

    invoke-direct {v0}, Lcom/reandroid/dex/refactor/RenameFactory$1;-><init>()V

    sput-object v0, Lcom/reandroid/dex/refactor/RenameFactory;->DEFAULT_FACTORY:Lcom/reandroid/dex/refactor/RenameFactory;

    .line 41
    new-instance v0, Lcom/reandroid/dex/refactor/RenameFactory$2;

    invoke-direct {v0}, Lcom/reandroid/dex/refactor/RenameFactory$2;-><init>()V

    sput-object v0, Lcom/reandroid/dex/refactor/RenameFactory;->RENAME_INNER_CLASSES_FACTORY:Lcom/reandroid/dex/refactor/RenameFactory;

    return-void
.end method


# virtual methods
.method public abstract createRename(Lcom/reandroid/dex/smali/SmaliDirective;)Lcom/reandroid/dex/refactor/Rename;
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
.end method
