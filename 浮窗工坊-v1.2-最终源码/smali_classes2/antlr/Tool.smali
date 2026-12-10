.class public Lantlr/Tool;
.super Ljava/lang/Object;
.source "Tool.java"


# static fields
.field public static version:Ljava/lang/String; = ""


# instance fields
.field private cmdLineArgValid:Lantlr/collections/impl/BitSet;

.field errorHandler:Lantlr/ToolErrorHandler;

.field transient f:Ljava/io/Reader;

.field genDiagnostics:Z

.field genDocBook:Z

.field genHTML:Z

.field protected genHashLines:Z

.field protected grammarFile:Ljava/lang/String;

.field protected hasError:Z

.field protected literalsPrefix:Ljava/lang/String;

.field protected nameSpace:Lantlr/NameSpace;

.field protected namespaceAntlr:Ljava/lang/String;

.field protected namespaceStd:Ljava/lang/String;

.field protected noConstructors:Z

.field protected outputDir:Ljava/lang/String;

.field protected upperCaseMangledLiterals:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput-boolean v0, p0, Lantlr/Tool;->hasError:Z

    .line 35
    iput-boolean v0, p0, Lantlr/Tool;->genDiagnostics:Z

    .line 38
    iput-boolean v0, p0, Lantlr/Tool;->genDocBook:Z

    .line 41
    iput-boolean v0, p0, Lantlr/Tool;->genHTML:Z

    .line 44
    const-string v1, "."

    iput-object v1, p0, Lantlr/Tool;->outputDir:Ljava/lang/String;

    .line 48
    new-instance v1, Ljava/io/InputStreamReader;

    sget-object v2, Ljava/lang/System;->in:Ljava/io/InputStream;

    invoke-direct {v1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    iput-object v1, p0, Lantlr/Tool;->f:Ljava/io/Reader;

    .line 52
    const-string v1, "LITERAL_"

    iput-object v1, p0, Lantlr/Tool;->literalsPrefix:Ljava/lang/String;

    .line 53
    iput-boolean v0, p0, Lantlr/Tool;->upperCaseMangledLiterals:Z

    const/4 v1, 0x0

    .line 56
    iput-object v1, p0, Lantlr/Tool;->nameSpace:Lantlr/NameSpace;

    .line 57
    iput-object v1, p0, Lantlr/Tool;->namespaceAntlr:Ljava/lang/String;

    .line 58
    iput-object v1, p0, Lantlr/Tool;->namespaceStd:Ljava/lang/String;

    const/4 v1, 0x1

    .line 59
    iput-boolean v1, p0, Lantlr/Tool;->genHashLines:Z

    .line 60
    iput-boolean v0, p0, Lantlr/Tool;->noConstructors:Z

    .line 62
    new-instance v0, Lantlr/collections/impl/BitSet;

    invoke-direct {v0}, Lantlr/collections/impl/BitSet;-><init>()V

    iput-object v0, p0, Lantlr/Tool;->cmdLineArgValid:Lantlr/collections/impl/BitSet;

    .line 66
    new-instance v0, Lantlr/DefaultToolErrorHandler;

    invoke-direct {v0, p0}, Lantlr/DefaultToolErrorHandler;-><init>(Lantlr/Tool;)V

    iput-object v0, p0, Lantlr/Tool;->errorHandler:Lantlr/ToolErrorHandler;

    return-void
.end method

.method private static help()V
    .locals 2

    .line 335
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "usage: java antlr.Tool [args] file.g"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 336
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "  -o outputDir       specify output directory where all output generated."

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 337
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "  -glib superGrammar specify location of supergrammar file."

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 338
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "  -debug             launch the ParseView debugger upon parser invocation."

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 339
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "  -html              generate a html file from your grammar."

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 340
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "  -docbook           generate a docbook sgml file from your grammar."

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 341
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "  -diagnostic        generate a textfile with diagnostics."

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 342
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "  -trace             have all rules call traceIn/traceOut."

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 343
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "  -traceLexer        have lexer rules call traceIn/traceOut."

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 344
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "  -traceParser       have parser rules call traceIn/traceOut."

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 345
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "  -traceTreeParser   have tree parser rules call traceIn/traceOut."

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 346
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "  -h|-help|--help    this message"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .locals 4

    .line 350
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "ANTLR Parser Generator   Version 2.7.7 (20060906)   1989-2005"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 352
    const-string v0, "2.7.7 (20060906)"

    sput-object v0, Lantlr/Tool;->version:Ljava/lang/String;

    .line 357
    :try_start_0
    array-length v0, p0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 361
    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_1

    .line 362
    aget-object v1, p0, v0

    const-string v2, "-h"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    aget-object v1, p0, v0

    const-string v2, "-help"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    aget-object v1, p0, v0

    const-string v2, "--help"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 373
    :cond_0
    invoke-static {}, Lantlr/Tool;->help()V

    return-void

    .line 376
    :cond_1
    new-instance v0, Lantlr/Tool;

    invoke-direct {v0}, Lantlr/Tool;-><init>()V

    .line 377
    invoke-virtual {v0, p0}, Lantlr/Tool;->doEverything([Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 382
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "line.separator"

    invoke-static {v2}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 384
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuffer;

    const-string v3, "#$%%*&@# internal error: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 385
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "[complain to nearest government official"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 386
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, " or send hate-mail to parrt@antlr.org;"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 387
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuffer;

    const-string v3, " please send stack trace with report.]"

    invoke-direct {v1, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 389
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public static parseSeparatedList(Ljava/lang/String;C)Lantlr/collections/impl/Vector;
    .locals 1

    .line 487
    new-instance v0, Ljava/util/StringTokenizer;

    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 489
    new-instance p0, Lantlr/collections/impl/Vector;

    const/16 p1, 0xa

    invoke-direct {p0, p1}, Lantlr/collections/impl/Vector;-><init>(I)V

    .line 490
    :goto_0
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 491
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/collections/impl/Vector;->appendElement(Ljava/lang/Object;)V

    goto :goto_0

    .line 493
    :cond_0
    invoke-virtual {p0}, Lantlr/collections/impl/Vector;->size()I

    move-result p1

    if-nez p1, :cond_1

    const/4 p0, 0x0

    :cond_1
    return-object p0
.end method


# virtual methods
.method protected checkForInvalidArguments([Ljava/lang/String;Lantlr/collections/impl/BitSet;)V
    .locals 3

    const/4 v0, 0x0

    .line 107
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_1

    .line 108
    invoke-virtual {p2, v0}, Lantlr/collections/impl/BitSet;->member(I)Z

    move-result v1

    if-nez v1, :cond_0

    .line 109
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "invalid command-line argument: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    aget-object v2, p1, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, "; ignored"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lantlr/Tool;->warning(Ljava/lang/String;)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public copyFile(Ljava/lang/String;Ljava/lang/String;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "FileCopy: destination file is unwriteable: "

    const-string v1, "FileCopy: destination directory is unwriteable: "

    const-string v2, "FileCopy: destination directory doesn\'t exist: "

    const-string v3, "FileCopy: destination is not a file: "

    const-string v4, "FileCopy: source file is unreadable: "

    const-string v5, "FileCopy: no such source file: "

    .line 121
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 122
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v8, 0x0

    .line 131
    :try_start_0
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v9

    if-eqz v9, :cond_7

    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v9

    if-eqz v9, :cond_7

    .line 134
    invoke-virtual {v6}, Ljava/io/File;->canRead()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 141
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 142
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 143
    new-instance p0, Ljava/io/DataInputStream;

    sget-object p1, Ljava/lang/System;->in:Ljava/io/InputStream;

    invoke-direct {p0, p1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 146
    invoke-virtual {v7}, Ljava/io/File;->canWrite()Z

    move-result p0

    if-nez p0, :cond_2

    .line 147
    new-instance p0, Lantlr/FileCopyException;

    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lantlr/FileCopyException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 159
    :cond_0
    new-instance p0, Lantlr/FileCopyException;

    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lantlr/FileCopyException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 164
    :cond_1
    invoke-virtual {p0, v7}, Lantlr/Tool;->parent(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 165
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 168
    invoke-virtual {p0}, Ljava/io/File;->canWrite()Z

    move-result p0

    if-eqz p0, :cond_4

    .line 175
    :cond_2
    new-instance p0, Ljava/io/BufferedReader;

    new-instance p1, Ljava/io/FileReader;

    invoke-direct {p1, v6}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {p0, p1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 176
    :try_start_1
    new-instance p1, Ljava/io/BufferedWriter;

    new-instance p2, Ljava/io/FileWriter;

    invoke-direct {p2, v7}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    invoke-direct {p1, p2}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/16 p2, 0x400

    .line 178
    :try_start_2
    new-array v0, p2, [C

    :goto_0
    const/4 v1, 0x0

    .line 180
    invoke-virtual {p0, v0, v1, p2}, Ljava/io/Reader;->read([CII)I

    move-result v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 v3, -0x1

    if-ne v2, v3, :cond_3

    .line 189
    :try_start_3
    invoke-virtual {p0}, Ljava/io/Reader;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    .line 197
    :catch_0
    :try_start_4
    invoke-virtual {p1}, Ljava/io/Writer;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    :catch_1
    return-void

    .line 182
    :cond_3
    :try_start_5
    invoke-virtual {p1, v0, v1, v2}, Ljava/io/Writer;->write([CII)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p2

    move-object v8, p0

    move-object p0, p2

    goto :goto_1

    :catchall_1
    move-exception p1

    move-object v10, v8

    move-object v8, p0

    move-object p0, p1

    move-object p1, v10

    goto :goto_1

    .line 169
    :cond_4
    :try_start_6
    new-instance p0, Lantlr/FileCopyException;

    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lantlr/FileCopyException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 166
    :cond_5
    new-instance p0, Lantlr/FileCopyException;

    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lantlr/FileCopyException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 135
    :cond_6
    new-instance p0, Lantlr/FileCopyException;

    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2, v4}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lantlr/FileCopyException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 132
    :cond_7
    new-instance p0, Lantlr/FileCopyException;

    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2, v5}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lantlr/FileCopyException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p0

    move-object p1, v8

    :goto_1
    if-eqz v8, :cond_8

    .line 189
    :try_start_7
    invoke-virtual {v8}, Ljava/io/Reader;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_2

    :catch_2
    :cond_8
    if-eqz p1, :cond_9

    .line 197
    :try_start_8
    invoke-virtual {p1}, Ljava/io/Writer;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_3

    .line 187
    :catch_3
    :cond_9
    throw p0
.end method

.method public doEverything([Ljava/lang/String;)I
    .locals 7

    const-string v0, "code-generator class \'"

    const-string v1, "Cannot instantiate code-generator: "

    const-string v2, "antlr."

    .line 223
    new-instance v3, Lantlr/preprocessor/Tool;

    invoke-direct {v3, p0, p1}, Lantlr/preprocessor/Tool;-><init>(Lantlr/Tool;[Ljava/lang/String;)V

    .line 225
    invoke-virtual {v3}, Lantlr/preprocessor/Tool;->preprocess()Z

    move-result v4

    .line 226
    invoke-virtual {v3}, Lantlr/preprocessor/Tool;->preprocessedArgList()[Ljava/lang/String;

    move-result-object v3

    .line 229
    invoke-virtual {p0, v3}, Lantlr/Tool;->processArguments([Ljava/lang/String;)V

    if-nez v4, :cond_0

    const/4 p0, 0x1

    return p0

    .line 234
    :cond_0
    invoke-virtual {p0}, Lantlr/Tool;->getGrammarReader()Ljava/io/Reader;

    move-result-object v4

    iput-object v4, p0, Lantlr/Tool;->f:Ljava/io/Reader;

    .line 236
    new-instance v4, Lantlr/ANTLRLexer;

    iget-object v5, p0, Lantlr/Tool;->f:Ljava/io/Reader;

    invoke-direct {v4, v5}, Lantlr/ANTLRLexer;-><init>(Ljava/io/Reader;)V

    .line 237
    new-instance v5, Lantlr/TokenBuffer;

    invoke-direct {v5, v4}, Lantlr/TokenBuffer;-><init>(Lantlr/TokenStream;)V

    .line 238
    new-instance v4, Lantlr/LLkAnalyzer;

    invoke-direct {v4, p0}, Lantlr/LLkAnalyzer;-><init>(Lantlr/Tool;)V

    .line 239
    new-instance v6, Lantlr/MakeGrammar;

    invoke-direct {v6, p0, p1, v4}, Lantlr/MakeGrammar;-><init>(Lantlr/Tool;[Ljava/lang/String;Lantlr/LLkAnalyzer;)V

    .line 242
    :try_start_0
    new-instance p1, Lantlr/ANTLRParser;

    invoke-direct {p1, v5, v6, p0}, Lantlr/ANTLRParser;-><init>(Lantlr/TokenBuffer;Lantlr/ANTLRGrammarParseBehavior;Lantlr/Tool;)V

    .line 243
    iget-object v5, p0, Lantlr/Tool;->grammarFile:Ljava/lang/String;

    invoke-virtual {p1, v5}, Lantlr/ANTLRParser;->setFilename(Ljava/lang/String;)V

    .line 244
    invoke-virtual {p1}, Lantlr/ANTLRParser;->grammar()V

    .line 245
    invoke-virtual {p0}, Lantlr/Tool;->hasError()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 246
    const-string p1, "Exiting due to errors."

    invoke-virtual {p0, p1}, Lantlr/Tool;->fatalError(Ljava/lang/String;)V

    .line 248
    :cond_1
    iget-object p1, p0, Lantlr/Tool;->cmdLineArgValid:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, v3, p1}, Lantlr/Tool;->checkForInvalidArguments([Ljava/lang/String;Lantlr/collections/impl/BitSet;)V

    .line 255
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Lantlr/Tool;->getLanguage(Lantlr/MakeGrammar;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v2, "CodeGenerator"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Lantlr/RecognitionException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Lantlr/TokenStreamException; {:try_start_0 .. :try_end_0} :catch_4

    .line 257
    :try_start_1
    invoke-static {p1}, Lantlr/Utils;->createInstanceOf(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lantlr/CodeGenerator;

    .line 258
    invoke-virtual {v2, v6}, Lantlr/CodeGenerator;->setBehavior(Lantlr/DefineGrammarSymbols;)V

    .line 259
    invoke-virtual {v2, v4}, Lantlr/CodeGenerator;->setAnalyzer(Lantlr/LLkGrammarAnalyzer;)V

    .line 260
    invoke-virtual {v2, p0}, Lantlr/CodeGenerator;->setTool(Lantlr/Tool;)V

    .line 261
    invoke-virtual {v2}, Lantlr/CodeGenerator;->gen()V
    :try_end_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/InstantiationException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Lantlr/RecognitionException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Lantlr/TokenStreamException; {:try_start_1 .. :try_end_1} :catch_4

    goto/16 :goto_0

    .line 273
    :catch_0
    :try_start_2
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, "\' is not accessible"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/Tool;->panic(Ljava/lang/String;)V

    goto :goto_0

    .line 270
    :catch_1
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/Tool;->panic(Ljava/lang/String;)V

    goto :goto_0

    .line 267
    :catch_2
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/Tool;->panic(Ljava/lang/String;)V

    goto :goto_0

    .line 264
    :catch_3
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/Tool;->panic(Ljava/lang/String;)V
    :try_end_2
    .catch Lantlr/RecognitionException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Lantlr/TokenStreamException; {:try_start_2 .. :try_end_2} :catch_4

    goto :goto_0

    :catch_4
    move-exception p1

    .line 280
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "TokenStreamException: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lantlr/TokenStreamException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/Tool;->fatalError(Ljava/lang/String;)V

    goto :goto_0

    :catch_5
    move-exception p1

    .line 277
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "Unhandled parser error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lantlr/RecognitionException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/Tool;->fatalError(Ljava/lang/String;)V

    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public doEverythingWrapper([Ljava/lang/String;)V
    .locals 0

    .line 211
    invoke-virtual {p0, p1}, Lantlr/Tool;->doEverything([Ljava/lang/String;)I

    move-result p0

    .line 212
    invoke-static {p0}, Ljava/lang/System;->exit(I)V

    return-void
.end method

.method public error(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    .line 289
    iput-boolean v0, p0, Lantlr/Tool;->hasError:Z

    .line 290
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public error(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 2

    const/4 v0, 0x1

    .line 300
    iput-boolean v0, p0, Lantlr/Tool;->hasError:Z

    .line 301
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-static {}, Lantlr/FileLineFormatter;->getFormatter()Lantlr/FileLineFormatter;

    move-result-object v1

    invoke-virtual {v1, p2, p3, p4}, Lantlr/FileLineFormatter;->getFormatString(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public fatalError(Ljava/lang/String;)V
    .locals 0

    .line 444
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 445
    invoke-static {p1}, Lantlr/Utils;->error(Ljava/lang/String;)V

    return-void
.end method

.method public fileMinusPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 306
    const-string p0, "file.separator"

    invoke-static {p0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 307
    invoke-virtual {p1, p0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p0

    const/4 v0, -0x1

    if-ne p0, v0, :cond_0

    return-object p1

    :cond_0
    add-int/lit8 p0, p0, 0x1

    .line 311
    invoke-virtual {p1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getGenHashLines()Z
    .locals 0

    .line 90
    iget-boolean p0, p0, Lantlr/Tool;->genHashLines:Z

    return p0
.end method

.method public getGrammarFile()Ljava/lang/String;
    .locals 0

    .line 70
    iget-object p0, p0, Lantlr/Tool;->grammarFile:Ljava/lang/String;

    return-object p0
.end method

.method public getGrammarReader()Ljava/io/Reader;
    .locals 4

    const/4 v0, 0x0

    .line 408
    :try_start_0
    iget-object v1, p0, Lantlr/Tool;->grammarFile:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 409
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    iget-object v3, p0, Lantlr/Tool;->grammarFile:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :cond_0
    return-object v0

    .line 413
    :catch_0
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "cannot open grammar file "

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lantlr/Tool;->grammarFile:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lantlr/Tool;->fatalError(Ljava/lang/String;)V

    return-object v0
.end method

.method public getLanguage(Lantlr/MakeGrammar;)Ljava/lang/String;
    .locals 1

    .line 318
    iget-boolean v0, p0, Lantlr/Tool;->genDiagnostics:Z

    if-eqz v0, :cond_0

    .line 319
    const-string p0, "Diagnostic"

    return-object p0

    .line 321
    :cond_0
    iget-boolean v0, p0, Lantlr/Tool;->genHTML:Z

    if-eqz v0, :cond_1

    .line 322
    const-string p0, "HTML"

    return-object p0

    .line 324
    :cond_1
    iget-boolean p0, p0, Lantlr/Tool;->genDocBook:Z

    if-eqz p0, :cond_2

    .line 325
    const-string p0, "DocBook"

    return-object p0

    .line 327
    :cond_2
    iget-object p0, p1, Lantlr/MakeGrammar;->language:Ljava/lang/String;

    return-object p0
.end method

.method public getLiteralsPrefix()Ljava/lang/String;
    .locals 0

    .line 94
    iget-object p0, p0, Lantlr/Tool;->literalsPrefix:Ljava/lang/String;

    return-object p0
.end method

.method public getNameSpace()Lantlr/NameSpace;
    .locals 0

    .line 78
    iget-object p0, p0, Lantlr/Tool;->nameSpace:Lantlr/NameSpace;

    return-object p0
.end method

.method public getNamespaceAntlr()Ljava/lang/String;
    .locals 0

    .line 86
    iget-object p0, p0, Lantlr/Tool;->namespaceAntlr:Ljava/lang/String;

    return-object p0
.end method

.method public getNamespaceStd()Ljava/lang/String;
    .locals 0

    .line 82
    iget-object p0, p0, Lantlr/Tool;->namespaceStd:Ljava/lang/String;

    return-object p0
.end method

.method public getOutputDirectory()Ljava/lang/String;
    .locals 0

    .line 331
    iget-object p0, p0, Lantlr/Tool;->outputDir:Ljava/lang/String;

    return-object p0
.end method

.method public getUpperCaseMangledLiterals()Z
    .locals 0

    .line 98
    iget-boolean p0, p0, Lantlr/Tool;->upperCaseMangledLiterals:Z

    return p0
.end method

.method public hasError()Z
    .locals 0

    .line 74
    iget-boolean p0, p0, Lantlr/Tool;->hasError:Z

    return p0
.end method

.method public openOutputFile(Ljava/lang/String;)Ljava/io/PrintWriter;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 397
    iget-object v0, p0, Lantlr/Tool;->outputDir:Ljava/lang/String;

    const-string v1, "."

    if-eq v0, v1, :cond_0

    .line 398
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lantlr/Tool;->outputDir:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 399
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 400
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 402
    :cond_0
    new-instance v0, Ljava/io/PrintWriter;

    new-instance v1, Lantlr/PreservingFileWriter;

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    iget-object p0, p0, Lantlr/Tool;->outputDir:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string v2, "file.separator"

    invoke-static {v2}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lantlr/PreservingFileWriter;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    return-object v0
.end method

.method public panic()V
    .locals 1

    .line 455
    const-string v0, "panic"

    invoke-virtual {p0, v0}, Lantlr/Tool;->fatalError(Ljava/lang/String;)V

    return-void
.end method

.method public panic(Ljava/lang/String;)V
    .locals 2

    .line 466
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "panic: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lantlr/Tool;->fatalError(Ljava/lang/String;)V

    return-void
.end method

.method public parent(Ljava/io/File;)Ljava/io/File;
    .locals 0

    .line 473
    invoke-virtual {p1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    .line 475
    invoke-virtual {p1}, Ljava/io/File;->isAbsolute()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 476
    new-instance p0, Ljava/io/File;

    sget-object p1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-direct {p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object p0

    .line 478
    :cond_0
    new-instance p0, Ljava/io/File;

    const-string p1, "user.dir"

    invoke-static {p1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object p0

    .line 480
    :cond_1
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object p1
.end method

.method public pathToFile(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 501
    const-string p0, "file.separator"

    invoke-static {p0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 502
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 505
    new-instance p1, Ljava/lang/StringBuffer;

    const-string v0, "."

    invoke-direct {p1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    const/4 p0, 0x0

    .line 507
    invoke-virtual {p1, p0, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected processArguments([Ljava/lang/String;)V
    .locals 5

    const/4 v0, 0x0

    move v1, v0

    .line 516
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_6

    .line 517
    aget-object v2, p1, v1

    const-string v3, "-diagnostic"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    .line 518
    iput-boolean v3, p0, Lantlr/Tool;->genDiagnostics:Z

    .line 519
    iput-boolean v0, p0, Lantlr/Tool;->genHTML:Z

    .line 520
    invoke-virtual {p0, v1}, Lantlr/Tool;->setArgOK(I)V

    goto :goto_1

    .line 522
    :cond_0
    aget-object v2, p1, v1

    const-string v4, "-o"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 523
    invoke-virtual {p0, v1}, Lantlr/Tool;->setArgOK(I)V

    add-int/lit8 v2, v1, 0x1

    .line 524
    array-length v4, p1

    if-lt v2, v4, :cond_1

    .line 525
    const-string v2, "missing output directory with -o option; ignoring"

    invoke-virtual {p0, v2}, Lantlr/Tool;->error(Ljava/lang/String;)V

    goto :goto_1

    .line 529
    :cond_1
    aget-object v1, p1, v2

    invoke-virtual {p0, v1}, Lantlr/Tool;->setOutputDirectory(Ljava/lang/String;)V

    .line 530
    invoke-virtual {p0, v2}, Lantlr/Tool;->setArgOK(I)V

    move v1, v2

    goto :goto_1

    .line 533
    :cond_2
    aget-object v2, p1, v1

    const-string v4, "-html"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 534
    iput-boolean v3, p0, Lantlr/Tool;->genHTML:Z

    .line 535
    iput-boolean v0, p0, Lantlr/Tool;->genDiagnostics:Z

    .line 536
    invoke-virtual {p0, v1}, Lantlr/Tool;->setArgOK(I)V

    goto :goto_1

    .line 538
    :cond_3
    aget-object v2, p1, v1

    const-string v4, "-docbook"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 539
    iput-boolean v3, p0, Lantlr/Tool;->genDocBook:Z

    .line 540
    iput-boolean v0, p0, Lantlr/Tool;->genDiagnostics:Z

    .line 541
    invoke-virtual {p0, v1}, Lantlr/Tool;->setArgOK(I)V

    goto :goto_1

    .line 544
    :cond_4
    aget-object v2, p1, v1

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v4, 0x2d

    if-eq v2, v4, :cond_5

    .line 546
    aget-object v2, p1, v1

    iput-object v2, p0, Lantlr/Tool;->grammarFile:Ljava/lang/String;

    .line 547
    invoke-virtual {p0, v1}, Lantlr/Tool;->setArgOK(I)V

    :cond_5
    :goto_1
    add-int/2addr v1, v3

    goto :goto_0

    :cond_6
    return-void
.end method

.method public reportException(Ljava/lang/Exception;Ljava/lang/String;)V
    .locals 1

    .line 421
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    if-nez p2, :cond_0

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    const-string v0, ": "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public reportProgress(Ljava/lang/String;)V
    .locals 0

    .line 428
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public setArgOK(I)V
    .locals 0

    .line 554
    iget-object p0, p0, Lantlr/Tool;->cmdLineArgValid:Lantlr/collections/impl/BitSet;

    invoke-virtual {p0, p1}, Lantlr/collections/impl/BitSet;->add(I)V

    return-void
.end method

.method public setFileLineFormatter(Lantlr/FileLineFormatter;)V
    .locals 0

    .line 102
    invoke-static {p1}, Lantlr/FileLineFormatter;->setFormatter(Lantlr/FileLineFormatter;)V

    return-void
.end method

.method public setNameSpace(Ljava/lang/String;)V
    .locals 2

    .line 610
    iget-object v0, p0, Lantlr/Tool;->nameSpace:Lantlr/NameSpace;

    if-nez v0, :cond_0

    .line 611
    new-instance v0, Lantlr/NameSpace;

    const-string v1, "\""

    invoke-static {p1, v1, v1}, Lantlr/StringUtils;->stripFrontBack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lantlr/NameSpace;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lantlr/Tool;->nameSpace:Lantlr/NameSpace;

    :cond_0
    return-void
.end method

.method public setOutputDirectory(Ljava/lang/String;)V
    .locals 0

    .line 558
    iput-object p1, p0, Lantlr/Tool;->outputDir:Ljava/lang/String;

    return-void
.end method

.method public toolError(Ljava/lang/String;)V
    .locals 2

    .line 565
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public warning(Ljava/lang/String;)V
    .locals 2

    .line 572
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "warning: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public warning(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 2

    .line 582
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-static {}, Lantlr/FileLineFormatter;->getFormatter()Lantlr/FileLineFormatter;

    move-result-object v1

    invoke-virtual {v1, p2, p3, p4}, Lantlr/FileLineFormatter;->getFormatString(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    const-string p3, "warning:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public warning([Ljava/lang/String;Ljava/lang/String;II)V
    .locals 3

    if-eqz p1, :cond_0

    .line 592
    array-length v0, p1

    if-nez v0, :cond_1

    .line 593
    :cond_0
    const-string v0, "bad multi-line message to Tool.warning"

    invoke-virtual {p0, v0}, Lantlr/Tool;->panic(Ljava/lang/String;)V

    .line 595
    :cond_1
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-static {}, Lantlr/FileLineFormatter;->getFormatter()Lantlr/FileLineFormatter;

    move-result-object v1

    invoke-virtual {v1, p2, p3, p4}, Lantlr/FileLineFormatter;->getFormatString(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, "warning:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 597
    :goto_0
    array-length v0, p1

    if-ge p0, v0, :cond_2

    .line 598
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-static {}, Lantlr/FileLineFormatter;->getFormatter()Lantlr/FileLineFormatter;

    move-result-object v2

    invoke-virtual {v2, p2, p3, p4}, Lantlr/FileLineFormatter;->getFormatString(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, "    "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    aget-object v2, p1, p0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method
