.class public Lorg/jf/smali/SmaliTestUtils;
.super Ljava/lang/Object;
.source "SmaliTestUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static compileSmali(Ljava/lang/String;)Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0xf

    .line 53
    invoke-static {p0, v0}, Lorg/jf/smali/SmaliTestUtils;->compileSmali(Ljava/lang/String;I)Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    move-result-object p0

    return-object p0
.end method

.method public static compileSmali(Ljava/lang/String;I)Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/antlr/runtime/RecognitionException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    new-instance v0, Lorg/jf/dexlib2/writer/builder/DexBuilder;

    invoke-static {p1}, Lorg/jf/dexlib2/Opcodes;->forApi(I)Lorg/jf/dexlib2/Opcodes;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;-><init>(Lorg/jf/dexlib2/Opcodes;)V

    .line 62
    new-instance v1, Ljava/io/StringReader;

    invoke-direct {v1, p0}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    .line 64
    new-instance p0, Lorg/jf/smali/smaliFlexLexer;

    invoke-direct {p0, v1, p1}, Lorg/jf/smali/smaliFlexLexer;-><init>(Ljava/io/Reader;I)V

    .line 65
    new-instance v1, Lorg/antlr/runtime/CommonTokenStream;

    move-object v2, p0

    check-cast v2, Lorg/antlr/runtime/TokenSource;

    invoke-direct {v1, v2}, Lorg/antlr/runtime/CommonTokenStream;-><init>(Lorg/antlr/runtime/TokenSource;)V

    .line 67
    new-instance v2, Lorg/jf/smali/smaliParser;

    invoke-direct {v2, v1}, Lorg/jf/smali/smaliParser;-><init>(Lorg/antlr/runtime/TokenStream;)V

    const/4 v3, 0x1

    .line 68
    invoke-virtual {v2, v3}, Lorg/jf/smali/smaliParser;->setVerboseErrors(Z)V

    const/4 v4, 0x0

    .line 69
    invoke-virtual {v2, v4}, Lorg/jf/smali/smaliParser;->setAllowOdex(Z)V

    .line 70
    invoke-virtual {v2, p1}, Lorg/jf/smali/smaliParser;->setApiLevel(I)V

    .line 72
    invoke-virtual {v2}, Lorg/jf/smali/smaliParser;->smali_file()Lorg/jf/smali/smaliParser$smali_file_return;

    move-result-object v4

    .line 74
    invoke-virtual {v2}, Lorg/jf/smali/smaliParser;->getNumberOfSyntaxErrors()I

    move-result v2

    const-string v5, "Error occurred while compiling text"

    if-gtz v2, :cond_1

    invoke-interface {p0}, Lorg/jf/smali/LexerErrorInterface;->getNumberOfSyntaxErrors()I

    move-result p0

    if-gtz p0, :cond_1

    .line 78
    invoke-virtual {v4}, Lorg/jf/smali/smaliParser$smali_file_return;->getTree()Lorg/antlr/runtime/tree/CommonTree;

    move-result-object p0

    .line 80
    new-instance v2, Lorg/antlr/runtime/tree/CommonTreeNodeStream;

    invoke-direct {v2, p0}, Lorg/antlr/runtime/tree/CommonTreeNodeStream;-><init>(Ljava/lang/Object;)V

    .line 81
    invoke-virtual {v2, v1}, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->setTokenStream(Lorg/antlr/runtime/TokenStream;)V

    .line 83
    new-instance p0, Lorg/jf/smali/smaliTreeWalker;

    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;-><init>(Lorg/antlr/runtime/tree/TreeNodeStream;)V

    .line 84
    invoke-virtual {p0, p1}, Lorg/jf/smali/smaliTreeWalker;->setApiLevel(I)V

    .line 85
    invoke-virtual {p0, v3}, Lorg/jf/smali/smaliTreeWalker;->setVerboseErrors(Z)V

    .line 86
    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->setDexBuilder(Lorg/jf/dexlib2/writer/builder/DexBuilder;)V

    .line 87
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->smali_file()Lorg/jf/dexlib2/iface/ClassDef;

    .line 89
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->getNumberOfSyntaxErrors()I

    move-result p0

    if-gtz p0, :cond_0

    .line 93
    new-instance p0, Lorg/jf/dexlib2/writer/io/MemoryDataStore;

    invoke-direct {p0}, Lorg/jf/dexlib2/writer/io/MemoryDataStore;-><init>()V

    .line 95
    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->writeTo(Lorg/jf/dexlib2/writer/io/DexDataStore;)V

    .line 97
    new-instance v0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {p1}, Lorg/jf/dexlib2/Opcodes;->forApi(I)Lorg/jf/dexlib2/Opcodes;

    move-result-object p1

    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/io/MemoryDataStore;->getBuffer()[B

    move-result-object p0

    invoke-direct {v0, p1, p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lorg/jf/dexlib2/Opcodes;[B)V

    .line 99
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getClasses()Ljava/util/Set;

    move-result-object p0

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lorg/jf/util/collection/Iterables;->getFirst(Ljava/lang/Iterable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    return-object p0

    .line 90
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0, v5}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 75
    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0, v5}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
