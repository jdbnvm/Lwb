.class public Lcom/reandroid/dex/smali/model/SmaliMethodParameter;
.super Lcom/reandroid/dex/smali/model/SmaliDebug;
.source "SmaliMethodParameter.java"

# interfaces
.implements Lcom/reandroid/dex/program/MethodParameter;
.implements Lcom/reandroid/dex/smali/SmaliRegion;


# instance fields
.field private annotationSet:Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

.field private name:Lcom/reandroid/dex/key/StringKey;

.field private final smaliRegister:Lcom/reandroid/dex/smali/model/SmaliRegister;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 32
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliDebug;-><init>()V

    .line 33
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliRegister;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliRegister;-><init>()V

    const/4 v1, 0x1

    .line 34
    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliRegister;->setParameter(Z)V

    const/4 v1, -0x1

    .line 35
    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliRegister;->setNumber(I)V

    .line 36
    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->smaliRegister:Lcom/reandroid/dex/smali/model/SmaliRegister;

    return-void
.end method

.method private parseAnnotationSet(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 254
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/4 v0, 0x0

    .line 255
    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;Z)Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    .line 256
    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->ANNOTATION:Lcom/reandroid/dex/smali/SmaliDirective;

    if-eq v0, v1, :cond_0

    return-void

    .line 259
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 260
    new-instance v1, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    invoke-direct {v1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;-><init>()V

    .line 261
    invoke-virtual {v1, p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 262
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 263
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->isEnd(Lcom/reandroid/dex/smali/SmaliReader;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 264
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->setSmaliAnnotationSet(Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;)V

    .line 265
    invoke-static {p1}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/SmaliDirective;

    return-void

    .line 268
    :cond_1
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    return-void
.end method

.method private parseName(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 248
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    .line 249
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v0

    const/16 v1, 0x22

    if-ne v0, v1, :cond_0

    .line 250
    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->setName(Lcom/reandroid/dex/key/StringKey;)V

    :cond_0
    return-void
.end method

.method private validateRegister(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 198
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getSmaliRegister()Lcom/reandroid/dex/smali/model/SmaliRegister;

    move-result-object v0

    .line 199
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliRegister;->isParameter()Z

    move-result v1

    const-string v2, "\n"

    if-eqz v1, :cond_7

    .line 203
    const-class v1, Lcom/reandroid/dex/smali/model/SmaliParamSet;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getParentInstance(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/smali/model/SmaliParamSet;

    if-eqz v1, :cond_0

    .line 204
    invoke-virtual {v1, p0}, Lcom/reandroid/dex/smali/model/SmaliParamSet;->isDuplicateRegister(Lcom/reandroid/dex/smali/model/SmaliMethodParameter;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 205
    new-instance p0, Lcom/reandroid/dex/smali/SmaliParseException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Duplicate parameter register: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw p0

    .line 208
    :cond_0
    const-class v1, Lcom/reandroid/dex/smali/model/SmaliMethod;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getParentInstance(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/smali/model/SmaliMethod;

    if-eqz v1, :cond_5

    .line 212
    invoke-virtual {v1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getProtoKey()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 216
    invoke-virtual {v1}, Lcom/reandroid/dex/smali/model/SmaliMethod;->isStatic()Z

    move-result v1

    .line 217
    invoke-virtual {v3}, Lcom/reandroid/dex/key/ProtoKey;->getParameterRegistersCount()I

    move-result v4

    if-eqz v1, :cond_1

    add-int/lit8 v4, v4, -0x1

    .line 221
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliRegister;->getNumber()I

    move-result v5

    const-string v6, "Register "

    if-gt v5, v4, :cond_6

    .line 226
    invoke-virtual {p0, v1, v3}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getDefinitionIndex(ZLcom/reandroid/dex/key/ProtoKey;)I

    move-result p0

    if-gez p0, :cond_5

    .line 228
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliRegister;->getNumber()I

    move-result p0

    if-nez p0, :cond_2

    if-nez v1, :cond_2

    .line 230
    new-instance p0, Lcom/reandroid/dex/smali/SmaliParseException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " is not a parameter register."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw p0

    :cond_2
    add-int/lit8 v4, p0, -0x1

    if-nez v1, :cond_3

    add-int/lit8 v4, p0, -0x2

    .line 237
    :cond_3
    invoke-virtual {v3, v4}, Lcom/reandroid/dex/key/ProtoKey;->getParameterIndex(I)I

    move-result p0

    invoke-virtual {v3, p0}, Lcom/reandroid/dex/key/ProtoKey;->getParameter(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 238
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->isWide()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 239
    new-instance v1, Lcom/reandroid/dex/smali/SmaliParseException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " is the second half of a wide parameter "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, p1}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v1

    .line 243
    :cond_4
    new-instance p0, Lcom/reandroid/dex/smali/SmaliParseException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Parameter register out of range: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw p0

    :cond_5
    return-void

    .line 222
    :cond_6
    new-instance p0, Lcom/reandroid/dex/smali/SmaliParseException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " is larger than the maximum register p"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " for this method"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw p0

    .line 200
    :cond_7
    new-instance p0, Lcom/reandroid/dex/smali/SmaliParseException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Unexpected parameter register type: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw p0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 161
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    .line 162
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 163
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getSmaliRegister()Lcom/reandroid/dex/smali/model/SmaliRegister;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/smali/model/SmaliRegister;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 164
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 166
    const-string v2, ", "

    invoke-virtual {p1, v2}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 167
    invoke-virtual {v1, p1}, Lcom/reandroid/dex/key/StringKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 169
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getSmaliAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 171
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentPlus()V

    .line 172
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 173
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 174
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentMinus()V

    .line 175
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->appendEnd(Lcom/reandroid/dex/smali/SmaliWriter;)V

    :cond_1
    return-void
.end method

.method public clearAnnotations()V
    .locals 1

    const/4 v0, 0x0

    .line 108
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->setSmaliAnnotationSet(Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;)V

    return-void
.end method

.method public getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 0

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getSmaliAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->getKey()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0

    .line 96
    :cond_0
    invoke-static {}, Lcom/reandroid/dex/key/AnnotationSetKey;->empty()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    return-object p0
.end method

.method public getDebugName()Ljava/lang/String;
    .locals 0

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDefinitionIndex()I
    .locals 3

    .line 130
    const-class v0, Lcom/reandroid/dex/smali/model/SmaliMethod;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getParentInstance(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliMethod;

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 134
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getProtoKey()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v2

    if-nez v2, :cond_1

    return v1

    .line 138
    :cond_1
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->isStatic()Z

    move-result v0

    invoke-virtual {p0, v0, v2}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getDefinitionIndex(ZLcom/reandroid/dex/key/ProtoKey;)I

    move-result p0

    return p0
.end method

.method public getDefinitionIndex(ZLcom/reandroid/dex/key/ProtoKey;)I
    .locals 0

    .line 141
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getRegister()I

    move-result p0

    if-nez p1, :cond_0

    add-int/lit8 p0, p0, -0x1

    .line 145
    :cond_0
    invoke-virtual {p2, p0}, Lcom/reandroid/dex/key/ProtoKey;->getParameterIndex(I)I

    move-result p0

    return p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/ProgramKey;
    .locals 0

    .line 25
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 3

    .line 41
    const-class v0, Lcom/reandroid/dex/smali/model/SmaliMethod;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getParentInstance(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliMethod;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 45
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getProtoKey()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v2

    if-nez v2, :cond_1

    return-object v1

    .line 49
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getSmaliRegister()Lcom/reandroid/dex/smali/model/SmaliRegister;

    move-result-object p0

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegister;->getNumber()I

    move-result p0

    .line 51
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->isStatic()Z

    move-result v0

    if-nez v0, :cond_2

    add-int/lit8 p0, p0, -0x1

    .line 54
    :cond_2
    invoke-virtual {v2, p0}, Lcom/reandroid/dex/key/ProtoKey;->getParameterIndex(I)I

    move-result p0

    invoke-virtual {v2, p0}, Lcom/reandroid/dex/key/ProtoKey;->getParameter(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getNameKey()Lcom/reandroid/dex/key/StringKey;
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->name:Lcom/reandroid/dex/key/StringKey;

    return-object p0
.end method

.method public getOrCreateSmaliAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;
    .locals 1

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getSmaliAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    move-result-object v0

    if-nez v0, :cond_0

    .line 117
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;-><init>()V

    .line 118
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->setSmaliAnnotationSet(Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;)V

    :cond_0
    return-object v0
.end method

.method public getRegister()I
    .locals 0

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getSmaliRegister()Lcom/reandroid/dex/smali/model/SmaliRegister;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliRegister;->getNumber()I

    move-result p0

    return p0
.end method

.method public getSmaliAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;
    .locals 0

    .line 112
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->annotationSet:Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    return-object p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    .line 156
    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->PARAM:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method public getSmaliRegister()Lcom/reandroid/dex/smali/model/SmaliRegister;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->smaliRegister:Lcom/reandroid/dex/smali/model/SmaliRegister;

    return-object p0
.end method

.method public hasAnnotations()Z
    .locals 0

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getSmaliAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 181
    invoke-super {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliDebug;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 182
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getSmaliRegister()Lcom/reandroid/dex/smali/model/SmaliRegister;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegister;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 183
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->validateRegister(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 184
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 185
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v0

    const/16 v1, 0x2c

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    .line 186
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    .line 187
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 189
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->parseName(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 190
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->parseAnnotationSet(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 191
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationSetKey;->getDuplicate()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationItemKey;

    if-nez p0, :cond_1

    return-void

    .line 193
    :cond_1
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Multiple annotation of type: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 194
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0
.end method

.method public setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 100
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationSetKey;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getOrCreateSmaliAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void

    :cond_0
    const/4 p1, 0x0

    .line 101
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->setSmaliAnnotationSet(Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;)V

    return-void
.end method

.method public setDebugName(Ljava/lang/String;)V
    .locals 2

    .line 77
    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object p1, v1

    :cond_0
    if-eqz p1, :cond_1

    .line 80
    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    .line 81
    :cond_1
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->setName(Lcom/reandroid/dex/key/StringKey;)V

    return-void
.end method

.method public setName(Lcom/reandroid/dex/key/StringKey;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->name:Lcom/reandroid/dex/key/StringKey;

    return-void
.end method

.method public setRegister(I)V
    .locals 0

    .line 151
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->getSmaliRegister()Lcom/reandroid/dex/smali/model/SmaliRegister;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliRegister;->setNumber(I)V

    return-void
.end method

.method public setSmaliAnnotationSet(Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;)V
    .locals 0

    .line 123
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliMethodParameter;->annotationSet:Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    if-eqz p1, :cond_0

    .line 125
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    :cond_0
    return-void
.end method
