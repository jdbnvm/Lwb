.class public final synthetic Lcom/reandroid/apkeditor/smali/SmaliDecompiler$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/apkeditor/smali/SmaliDecompiler;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/apkeditor/smali/SmaliDecompiler;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler$$ExternalSyntheticLambda2;->f$0:Lcom/reandroid/apkeditor/smali/SmaliDecompiler;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/apkeditor/smali/SmaliDecompiler$$ExternalSyntheticLambda2;->f$0:Lcom/reandroid/apkeditor/smali/SmaliDecompiler;

    check-cast p1, Lcom/reandroid/dex/model/DexFile;

    invoke-virtual {p0, p1}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->logBaksmaliDex(Lcom/reandroid/dex/model/DexFile;)Z

    move-result p0

    return p0
.end method
