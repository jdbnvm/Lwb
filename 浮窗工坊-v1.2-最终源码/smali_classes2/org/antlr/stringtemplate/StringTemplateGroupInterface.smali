.class public Lorg/antlr/stringtemplate/StringTemplateGroupInterface;
.super Ljava/lang/Object;
.source "StringTemplateGroupInterface.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;
    }
.end annotation


# static fields
.field public static DEFAULT_ERROR_LISTENER:Lorg/antlr/stringtemplate/StringTemplateErrorListener;


# instance fields
.field protected listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

.field protected name:Ljava/lang/String;

.field protected superInterface:Lorg/antlr/stringtemplate/StringTemplateGroupInterface;

.field protected templates:Ljava/util/Map;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    new-instance v0, Lorg/antlr/stringtemplate/StringTemplateGroupInterface$1;

    invoke-direct {v0}, Lorg/antlr/stringtemplate/StringTemplateGroupInterface$1;-><init>()V

    sput-object v0, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->DEFAULT_ERROR_LISTENER:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .locals 3

    .line 59
    sget-object v0, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->DEFAULT_ERROR_LISTENER:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;

    invoke-direct {p0, p1, v0, v1}, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;-><init>(Ljava/io/Reader;Lorg/antlr/stringtemplate/StringTemplateErrorListener;Lorg/antlr/stringtemplate/StringTemplateGroupInterface;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;Lorg/antlr/stringtemplate/StringTemplateErrorListener;)V
    .locals 2

    const/4 v0, 0x0

    .line 63
    move-object v1, v0

    check-cast v1, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;

    invoke-direct {p0, p1, p2, v0}, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;-><init>(Ljava/io/Reader;Lorg/antlr/stringtemplate/StringTemplateErrorListener;Lorg/antlr/stringtemplate/StringTemplateGroupInterface;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;Lorg/antlr/stringtemplate/StringTemplateErrorListener;Lorg/antlr/stringtemplate/StringTemplateGroupInterface;)V
    .locals 1

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->templates:Ljava/util/Map;

    const/4 v0, 0x0

    .line 26
    iput-object v0, p0, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->superInterface:Lorg/antlr/stringtemplate/StringTemplateGroupInterface;

    .line 71
    iput-object p2, p0, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    .line 72
    invoke-virtual {p0, p3}, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->setSuperInterface(Lorg/antlr/stringtemplate/StringTemplateGroupInterface;)V

    .line 73
    invoke-virtual {p0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->parseInterface(Ljava/io/Reader;)V

    return-void
.end method


# virtual methods
.method public defineTemplate(Ljava/lang/String;Ljava/util/LinkedHashMap;Z)V
    .locals 1

    .line 101
    new-instance v0, Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;

    invoke-direct {v0, p1, p2, p3}, Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;-><init>(Ljava/lang/String;Ljava/util/LinkedHashMap;Z)V

    .line 102
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->templates:Ljava/util/Map;

    iget-object p1, v0, Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;->name:Ljava/lang/String;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public error(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 173
    invoke-virtual {p0, p1, v0}, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->error(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method public error(Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 2

    .line 177
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->listener:Lorg/antlr/stringtemplate/StringTemplateErrorListener;

    if-eqz p0, :cond_0

    .line 178
    invoke-interface {p0, p1, p2}, Lorg/antlr/stringtemplate/StringTemplateErrorListener;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    .line 181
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

    .line 183
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    return-void
.end method

.method public getMismatchedTemplates(Lorg/antlr/stringtemplate/StringTemplateGroup;)Ljava/util/List;
    .locals 8

    .line 127
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 128
    iget-object v1, p0, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->templates:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 129
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 130
    iget-object v3, p0, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->templates:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;

    .line 131
    iget-object v3, v2, Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;->name:Ljava/lang/String;

    invoke-virtual {p1, v3}, Lorg/antlr/stringtemplate/StringTemplateGroup;->isDefined(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 132
    iget-object v3, v2, Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;->name:Ljava/lang/String;

    invoke-virtual {p1, v3}, Lorg/antlr/stringtemplate/StringTemplateGroup;->getTemplateDefinition(Ljava/lang/String;)Lorg/antlr/stringtemplate/StringTemplate;

    move-result-object v3

    .line 133
    invoke-virtual {v3}, Lorg/antlr/stringtemplate/StringTemplate;->getFormalArguments()Ljava/util/Map;

    move-result-object v3

    .line 135
    iget-object v4, v2, Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;->formalArgs:Ljava/util/LinkedHashMap;

    const/4 v5, 0x1

    if-eqz v4, :cond_1

    if-eqz v3, :cond_3

    :cond_1
    iget-object v4, v2, Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;->formalArgs:Ljava/util/LinkedHashMap;

    if-nez v4, :cond_2

    if-nez v3, :cond_3

    :cond_2
    iget-object v4, v2, Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;->formalArgs:Ljava/util/LinkedHashMap;

    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->size()I

    move-result v4

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v6

    if-eq v4, v6, :cond_4

    :cond_3
    move v4, v5

    goto :goto_1

    :cond_4
    const/4 v4, 0x0

    :goto_1
    if-nez v4, :cond_6

    .line 142
    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 143
    :cond_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    .line 145
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 146
    iget-object v7, v2, Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;->formalArgs:Ljava/util/LinkedHashMap;

    invoke-virtual {v7, v6}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_5

    goto :goto_2

    :cond_6
    move v5, v4

    :goto_2
    if-eqz v5, :cond_0

    .line 154
    invoke-virtual {p0, v2}, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->getTemplateSignature(Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 158
    :cond_7
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return-object p0

    :cond_8
    return-object v0
.end method

.method public getMissingTemplates(Lorg/antlr/stringtemplate/StringTemplateGroup;)Ljava/util/List;
    .locals 4

    .line 109
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 110
    iget-object v1, p0, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->templates:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 111
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 112
    iget-object v3, p0, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->templates:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;

    .line 113
    iget-boolean v3, v2, Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;->optional:Z

    if-nez v3, :cond_0

    iget-object v3, v2, Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;->name:Ljava/lang/String;

    invoke-virtual {p1, v3}, Lorg/antlr/stringtemplate/StringTemplateGroup;->isDefined(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 114
    iget-object v2, v2, Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;->name:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 117
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    if-nez p0, :cond_2

    const/4 p0, 0x0

    return-object p0

    :cond_2
    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 165
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getSuperInterface()Lorg/antlr/stringtemplate/StringTemplateGroupInterface;
    .locals 0

    .line 77
    iget-object p0, p0, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->superInterface:Lorg/antlr/stringtemplate/StringTemplateGroupInterface;

    return-object p0
.end method

.method protected getTemplateSignature(Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;)Ljava/lang/String;
    .locals 5

    .line 203
    new-instance p0, Ljava/lang/StringBuffer;

    invoke-direct {p0}, Ljava/lang/StringBuffer;-><init>()V

    .line 204
    iget-boolean v0, p1, Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;->optional:Z

    if-eqz v0, :cond_0

    .line 205
    const-string v0, "optional "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 207
    :cond_0
    iget-object v0, p1, Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;->name:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 208
    iget-object v0, p1, Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;->formalArgs:Ljava/util/LinkedHashMap;

    if-eqz v0, :cond_3

    .line 209
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 212
    iget-object p1, p1, Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;->formalArgs:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x1

    move v2, v1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 213
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-le v2, v1, :cond_1

    .line 215
    const-string v4, ", "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 217
    :cond_1
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/16 p1, 0x29

    .line 220
    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 221
    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 224
    :cond_3
    const-string p1, "()"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 226
    :goto_1
    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected parseInterface(Ljava/io/Reader;)V
    .locals 3

    .line 86
    :try_start_0
    new-instance v0, Lorg/antlr/stringtemplate/language/InterfaceLexer;

    invoke-direct {v0, p1}, Lorg/antlr/stringtemplate/language/InterfaceLexer;-><init>(Ljava/io/Reader;)V

    .line 87
    new-instance p1, Lorg/antlr/stringtemplate/language/InterfaceParser;

    invoke-direct {p1, v0}, Lorg/antlr/stringtemplate/language/InterfaceParser;-><init>(Lantlr/TokenStream;)V

    .line 88
    invoke-virtual {p1, p0}, Lorg/antlr/stringtemplate/language/InterfaceParser;->groupInterface(Lorg/antlr/stringtemplate/StringTemplateGroupInterface;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 93
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 94
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 93
    :cond_0
    const-string v0, "<unknown>"

    .line 96
    :goto_0
    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "problem parsing group "

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->error(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 169
    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->name:Ljava/lang/String;

    return-void
.end method

.method public setSuperInterface(Lorg/antlr/stringtemplate/StringTemplateGroupInterface;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->superInterface:Lorg/antlr/stringtemplate/StringTemplateGroupInterface;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 189
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "interface "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 191
    invoke-virtual {p0}, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 192
    const-string v1, ";\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 193
    iget-object v2, p0, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->templates:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 194
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 195
    iget-object v4, p0, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->templates:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;

    .line 196
    invoke-virtual {p0, v3}, Lorg/antlr/stringtemplate/StringTemplateGroupInterface;->getTemplateSignature(Lorg/antlr/stringtemplate/StringTemplateGroupInterface$TemplateDefinition;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 197
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 199
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
