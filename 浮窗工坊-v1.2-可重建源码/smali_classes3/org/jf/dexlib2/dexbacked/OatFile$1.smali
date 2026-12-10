.class Lorg/jf/dexlib2/dexbacked/OatFile$1;
.super Ljava/lang/Object;
.source "OatFile.java"

# interfaces
.implements Ljava/util/function/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/dexbacked/OatFile;->getDexFiles()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Function<",
        "Lorg/jf/dexlib2/dexbacked/OatFile$OatDexEntry;",
        "Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/dexlib2/dexbacked/OatFile;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/dexbacked/OatFile;)V
    .locals 0

    .line 184
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/OatFile$1;->this$0:Lorg/jf/dexlib2/dexbacked/OatFile;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 184
    check-cast p1, Lorg/jf/dexlib2/dexbacked/OatFile$OatDexEntry;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/OatFile$1;->apply(Lorg/jf/dexlib2/dexbacked/OatFile$OatDexEntry;)Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    move-result-object p0

    return-object p0
.end method

.method public apply(Lorg/jf/dexlib2/dexbacked/OatFile$OatDexEntry;)Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;
    .locals 0

    .line 188
    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/OatFile$OatDexEntry;->getDexFile()Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    move-result-object p0

    return-object p0
.end method
