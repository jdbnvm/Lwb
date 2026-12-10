.class public Lorg/jf/baksmali/formatter/BaksmaliFormatter;
.super Lorg/jf/dexlib2/formatter/DexFormatter;
.source "BaksmaliFormatter.java"


# instance fields
.field private final classContext:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 44
    invoke-direct {p0, v0}, Lorg/jf/baksmali/formatter/BaksmaliFormatter;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Lorg/jf/dexlib2/formatter/DexFormatter;-><init>()V

    .line 48
    iput-object p1, p0, Lorg/jf/baksmali/formatter/BaksmaliFormatter;->classContext:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getWriter(Ljava/io/Writer;)Lorg/jf/baksmali/formatter/BaksmaliWriter;
    .locals 1

    .line 53
    new-instance v0, Lorg/jf/baksmali/formatter/BaksmaliWriter;

    iget-object p0, p0, Lorg/jf/baksmali/formatter/BaksmaliFormatter;->classContext:Ljava/lang/String;

    invoke-direct {v0, p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    return-object v0
.end method

.method public bridge synthetic getWriter(Ljava/io/Writer;)Lorg/jf/dexlib2/formatter/DexFormattedWriter;
    .locals 0

    .line 39
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/formatter/BaksmaliFormatter;->getWriter(Ljava/io/Writer;)Lorg/jf/baksmali/formatter/BaksmaliWriter;

    move-result-object p0

    return-object p0
.end method
