.class Lcom/reandroid/archive/block/ApkSignatureBlock$2;
.super Ljava/lang/Object;
.source "ApkSignatureBlock.java"

# interfaces
.implements Ljava/io/FileFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/archive/block/ApkSignatureBlock;->scanSplitFiles(Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/archive/block/ApkSignatureBlock;


# direct methods
.method constructor <init>(Lcom/reandroid/archive/block/ApkSignatureBlock;)V
    .locals 0

    .line 122
    iput-object p1, p0, Lcom/reandroid/archive/block/ApkSignatureBlock$2;->this$0:Lcom/reandroid/archive/block/ApkSignatureBlock;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/io/File;)Z
    .locals 0

    .line 125
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 128
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 129
    const-string p1, ".signature.info.bin"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
