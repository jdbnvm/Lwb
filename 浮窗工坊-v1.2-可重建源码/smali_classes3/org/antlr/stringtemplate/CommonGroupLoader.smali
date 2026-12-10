.class public Lorg/antlr/stringtemplate/CommonGroupLoader;
.super Lorg/antlr/stringtemplate/PathGroupLoader;
.source "CommonGroupLoader.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/antlr/stringtemplate/StringTemplateErrorListener;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2}, Lorg/antlr/stringtemplate/PathGroupLoader;-><init>(Ljava/lang/String;Lorg/antlr/stringtemplate/StringTemplateErrorListener;)V

    return-void
.end method

.method public constructor <init>(Lorg/antlr/stringtemplate/StringTemplateErrorListener;)V
    .locals 0

    .line 13
    invoke-direct {p0, p1}, Lorg/antlr/stringtemplate/PathGroupLoader;-><init>(Lorg/antlr/stringtemplate/StringTemplateErrorListener;)V

    return-void
.end method


# virtual methods
.method protected locate(Ljava/lang/String;)Ljava/io/BufferedReader;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 31
    :goto_0
    iget-object v1, p0, Lorg/antlr/stringtemplate/CommonGroupLoader;->dirs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 32
    iget-object v1, p0, Lorg/antlr/stringtemplate/CommonGroupLoader;->dirs:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 33
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    .line 35
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    .line 36
    invoke-virtual {v2, v1}, Ljava/lang/ClassLoader;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    if-nez v2, :cond_0

    .line 38
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    .line 39
    invoke-virtual {v2, v1}, Ljava/lang/ClassLoader;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    :cond_0
    if-eqz v2, :cond_1

    .line 42
    new-instance p1, Ljava/io/BufferedReader;

    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/CommonGroupLoader;->getInputStreamReader(Ljava/io/InputStream;)Ljava/io/InputStreamReader;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    return-object p1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method
