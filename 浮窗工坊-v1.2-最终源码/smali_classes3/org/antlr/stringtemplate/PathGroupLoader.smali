.class public Lorg/antlr/stringtemplate/PathGroupLoader;
.super Ljava/lang/Object;
.source "PathGroupLoader.java"

# interfaces
.implements Lorg/antlr/stringtemplate/StringTemplateGroupLoader;


# static fields
.field static synthetic class$org$antlr$stringtemplate$language$AngleBracketTemplateLexer:Ljava/lang/Class;


# instance fields
.field protected dirs:Ljava/util/List;

.field protected errors:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

.field fileCharEncoding:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/antlr/stringtemplate/StringTemplateErrorListener;)V
    .locals 2

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 18
    iput-object v0, p0, Lorg/antlr/stringtemplate/PathGroupLoader;->dirs:Ljava/util/List;

    .line 20
    iput-object v0, p0, Lorg/antlr/stringtemplate/PathGroupLoader;->errors:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    .line 25
    const-string v0, "file.encoding"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/stringtemplate/PathGroupLoader;->fileCharEncoding:Ljava/lang/String;

    .line 35
    iput-object p2, p0, Lorg/antlr/stringtemplate/PathGroupLoader;->errors:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    .line 36
    new-instance p2, Ljava/util/StringTokenizer;

    const-string v0, ":"

    const/4 v1, 0x0

    invoke-direct {p2, p1, v0, v1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 37
    :goto_0
    invoke-virtual {p2}, Ljava/util/StringTokenizer;->hasMoreElements()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 38
    invoke-virtual {p2}, Ljava/util/StringTokenizer;->nextElement()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 39
    iget-object v0, p0, Lorg/antlr/stringtemplate/PathGroupLoader;->dirs:Ljava/util/List;

    if-nez v0, :cond_0

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/antlr/stringtemplate/PathGroupLoader;->dirs:Ljava/util/List;

    .line 42
    :cond_0
    iget-object v0, p0, Lorg/antlr/stringtemplate/PathGroupLoader;->dirs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-void
.end method

.method public constructor <init>(Lorg/antlr/stringtemplate/StringTemplateErrorListener;)V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 18
    iput-object v0, p0, Lorg/antlr/stringtemplate/PathGroupLoader;->dirs:Ljava/util/List;

    .line 20
    iput-object v0, p0, Lorg/antlr/stringtemplate/PathGroupLoader;->errors:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    .line 25
    const-string v0, "file.encoding"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/antlr/stringtemplate/PathGroupLoader;->fileCharEncoding:Ljava/lang/String;

    .line 28
    iput-object p1, p0, Lorg/antlr/stringtemplate/PathGroupLoader;->errors:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    return-void
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 57
    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/NoClassDefFoundError;

    invoke-direct {v0}, Ljava/lang/NoClassDefFoundError;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/NoClassDefFoundError;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    move-result-object p0

    throw p0
.end method


# virtual methods
.method public error(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 147
    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/PathGroupLoader;->error(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method public error(Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 2

    .line 151
    iget-object p0, p0, Lorg/antlr/stringtemplate/PathGroupLoader;->errors:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    if-eqz p0, :cond_0

    .line 152
    invoke-interface {p0, p1, p2}, Lorg/antlr/stringtemplate/StringTemplateErrorListener;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    .line 155
    :cond_0
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "StringTemplate: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    if-eqz p2, :cond_1

    .line 157
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    return-void
.end method

.method public getFileCharEncoding()Ljava/lang/String;
    .locals 0

    .line 139
    iget-object p0, p0, Lorg/antlr/stringtemplate/PathGroupLoader;->fileCharEncoding:Ljava/lang/String;

    return-object p0
.end method

.method protected getInputStreamReader(Ljava/io/InputStream;)Ljava/io/InputStreamReader;
    .locals 2

    .line 130
    :try_start_0
    new-instance v0, Ljava/io/InputStreamReader;

    iget-object v1, p0, Lorg/antlr/stringtemplate/PathGroupLoader;->fileCharEncoding:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 133
    :catch_0
    new-instance p1, Ljava/lang/StringBuffer;

    const-string v0, "Invalid file character encoding: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/antlr/stringtemplate/PathGroupLoader;->fileCharEncoding:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/PathGroupLoader;->error(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public loadGroup(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplateGroup;
    .locals 1

    const/4 v0, 0x0

    .line 94
    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/PathGroupLoader;->loadGroup(Ljava/lang/String;Lorg/antlr/stringtemplate/StringTemplateGroup;)Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object p0

    return-object p0
.end method

.method public loadGroup(Ljava/lang/String;Ljava/lang/Class;Lorg/antlr/stringtemplate/StringTemplateGroup;)Lorg/antlr/stringtemplate/StringTemplateGroup;
    .locals 7

    .line 54
    const-string v0, "Cannot close template group file: "

    const-string v1, ".stg"

    .line 0
    const-string v2, "no such group file "

    const-string v3, "can\'t load group "

    .line 57
    sget-object v4, Lorg/antlr/stringtemplate/PathGroupLoader;->class$org$antlr$stringtemplate$language$AngleBracketTemplateLexer:Ljava/lang/Class;

    if-nez v4, :cond_0

    const-string v4, "org.antlr.stringtemplate.language.AngleBracketTemplateLexer"

    invoke-static {v4}, Lorg/antlr/stringtemplate/PathGroupLoader;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    sput-object v4, Lorg/antlr/stringtemplate/PathGroupLoader;->class$org$antlr$stringtemplate$language$AngleBracketTemplateLexer:Ljava/lang/Class;

    :cond_0
    if-nez p2, :cond_1

    move-object p2, v4

    :cond_1
    const/4 v4, 0x0

    .line 62
    :try_start_0
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lorg/antlr/stringtemplate/PathGroupLoader;->locate(Ljava/lang/String;)Ljava/io/BufferedReader;

    move-result-object v5
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v5, :cond_3

    .line 64
    :try_start_1
    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lorg/antlr/stringtemplate/PathGroupLoader;->error(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v5, :cond_2

    .line 77
    :try_start_2
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return-object v4

    :catch_0
    move-exception p2

    .line 80
    new-instance p3, Ljava/lang/StringBuffer;

    invoke-direct {p3, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lorg/antlr/stringtemplate/PathGroupLoader;->error(Ljava/lang/String;Ljava/lang/Exception;)V

    :cond_2
    return-object v4

    .line 67
    :cond_3
    :try_start_3
    new-instance v2, Lorg/antlr/stringtemplate/StringTemplateGroup;

    iget-object v6, p0, Lorg/antlr/stringtemplate/PathGroupLoader;->errors:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    invoke-direct {v2, v5, p2, v6, p3}, Lorg/antlr/stringtemplate/StringTemplateGroup;-><init>(Ljava/io/Reader;Ljava/lang/Class;Lorg/antlr/stringtemplate/StringTemplateErrorListener;Lorg/antlr/stringtemplate/StringTemplateGroup;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 68
    :try_start_4
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    return-object v2

    :catch_1
    move-exception p2

    goto :goto_0

    :catchall_0
    move-exception p2

    move-object v4, v5

    goto :goto_3

    :catch_2
    move-exception p2

    move-object v2, v4

    :goto_0
    move-object v4, v5

    goto :goto_1

    :catch_3
    move-exception p2

    move-object v2, v4

    .line 72
    :goto_1
    :try_start_5
    new-instance p3, Ljava/lang/StringBuffer;

    invoke-direct {p3, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p3, p2}, Lorg/antlr/stringtemplate/PathGroupLoader;->error(Ljava/lang/String;Ljava/lang/Exception;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    if-eqz v4, :cond_4

    .line 77
    :try_start_6
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_4

    goto :goto_2

    :catch_4
    move-exception p2

    .line 80
    new-instance p3, Ljava/lang/StringBuffer;

    invoke-direct {p3, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lorg/antlr/stringtemplate/PathGroupLoader;->error(Ljava/lang/String;Ljava/lang/Exception;)V

    :cond_4
    :goto_2
    return-object v2

    :catchall_1
    move-exception p2

    :goto_3
    if-eqz v4, :cond_5

    .line 77
    :try_start_7
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_5

    goto :goto_4

    :catch_5
    move-exception p3

    .line 80
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p3}, Lorg/antlr/stringtemplate/PathGroupLoader;->error(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 81
    :cond_5
    :goto_4
    throw p2
.end method

.method public loadGroup(Ljava/lang/String;Lorg/antlr/stringtemplate/StringTemplateGroup;)Lorg/antlr/stringtemplate/StringTemplateGroup;
    .locals 1

    const/4 v0, 0x0

    .line 90
    invoke-virtual {p0, p1, v0, p2}, Lorg/antlr/stringtemplate/PathGroupLoader;->loadGroup(Ljava/lang/String;Ljava/lang/Class;Lorg/antlr/stringtemplate/StringTemplateGroup;)Lorg/antlr/stringtemplate/StringTemplateGroup;

    move-result-object p0

    return-object p0
.end method

.method public loadInterface(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplateGroupInterface;
    .locals 4

    .line 98
    const-string v0, ".sti"

    .line 0
    const-string v1, "no such interface file "

    const/4 v2, 0x0

    .line 100
    :try_start_0
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/PathGroupLoader;->locate(Ljava/lang/String;)Ljava/io/BufferedReader;

    move-result-object v3

    if-nez v3, :cond_0

    .line 102
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/antlr/stringtemplate/PathGroupLoader;->error(Ljava/lang/String;)V

    return-object v2

    .line 105
    :cond_0
    new-instance v0, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;

    iget-object v1, p0, Lorg/antlr/stringtemplate/PathGroupLoader;->errors:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    invoke-direct {v0, v3, v1}, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;-><init>(Ljava/io/Reader;Lorg/antlr/stringtemplate/StringTemplateErrorListener;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 108
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v3, "can\'t load interface "

    invoke-direct {v1, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/PathGroupLoader;->error(Ljava/lang/String;Ljava/lang/Exception;)V

    return-object v2
.end method

.method protected locate(Ljava/lang/String;)Ljava/io/BufferedReader;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 115
    :goto_0
    iget-object v1, p0, Lorg/antlr/stringtemplate/PathGroupLoader;->dirs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 116
    iget-object v1, p0, Lorg/antlr/stringtemplate/PathGroupLoader;->dirs:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 117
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

    .line 118
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 119
    new-instance p1, Ljava/io/FileInputStream;

    invoke-direct {p1, v1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 120
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/PathGroupLoader;->getInputStreamReader(Ljava/io/InputStream;)Ljava/io/InputStreamReader;

    move-result-object p0

    .line 121
    new-instance p1, Ljava/io/BufferedReader;

    invoke-direct {p1, p0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    return-object p1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public setFileCharEncoding(Ljava/lang/String;)V
    .locals 0

    .line 143
    iput-object p1, p0, Lorg/antlr/stringtemplate/PathGroupLoader;->fileCharEncoding:Ljava/lang/String;

    return-void
.end method
