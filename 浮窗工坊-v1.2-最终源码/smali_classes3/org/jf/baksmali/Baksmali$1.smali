.class Lorg/jf/baksmali/Baksmali$1;
.super Ljava/lang/Object;
.source "Baksmali.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/baksmali/Baksmali;->disassembleDexFile(Lorg/jf/dexlib2/iface/DexFile;Ljava/io/File;ILorg/jf/baksmali/BaksmaliOptions;Ljava/util/List;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$classDef:Lorg/jf/dexlib2/iface/ClassDef;

.field final synthetic val$fileNameHandler:Lorg/jf/util/ClassFileNameHandler;

.field final synthetic val$options:Lorg/jf/baksmali/BaksmaliOptions;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/iface/ClassDef;Lorg/jf/util/ClassFileNameHandler;Lorg/jf/baksmali/BaksmaliOptions;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lorg/jf/baksmali/Baksmali$1;->val$classDef:Lorg/jf/dexlib2/iface/ClassDef;

    iput-object p2, p0, Lorg/jf/baksmali/Baksmali$1;->val$fileNameHandler:Lorg/jf/util/ClassFileNameHandler;

    iput-object p3, p0, Lorg/jf/baksmali/Baksmali$1;->val$options:Lorg/jf/baksmali/BaksmaliOptions;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Boolean;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lorg/jf/baksmali/Baksmali$1;->val$classDef:Lorg/jf/dexlib2/iface/ClassDef;

    iget-object v1, p0, Lorg/jf/baksmali/Baksmali$1;->val$fileNameHandler:Lorg/jf/util/ClassFileNameHandler;

    iget-object p0, p0, Lorg/jf/baksmali/Baksmali$1;->val$options:Lorg/jf/baksmali/BaksmaliOptions;

    invoke-static {v0, v1, p0}, Lorg/jf/baksmali/Baksmali;->access$000(Lorg/jf/dexlib2/iface/ClassDef;Lorg/jf/util/ClassFileNameHandler;Lorg/jf/baksmali/BaksmaliOptions;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 84
    invoke-virtual {p0}, Lorg/jf/baksmali/Baksmali$1;->call()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
