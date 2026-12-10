.class public Lcom/reandroid/dex/key/ParameterisedTypeKey;
.super Ljava/lang/Object;
.source "ParameterisedTypeKey.java"

# interfaces
.implements Lcom/reandroid/dex/key/ParameterisedKey;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUsePrimitive;,
        Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUseVariable;,
        Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;,
        Lcom/reandroid/dex/key/ParameterisedTypeKey$InnerClassName;,
        Lcom/reandroid/dex/key/ParameterisedTypeKey$Definition;,
        Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;,
        Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;
    }
.end annotation


# instance fields
.field private final parameterName:Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;

.field private final protoKey:Lcom/reandroid/dex/key/ParameterisedProtoKey;


# direct methods
.method private constructor <init>(Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;Lcom/reandroid/dex/key/ParameterisedProtoKey;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/reandroid/dex/key/ParameterisedTypeKey;->parameterName:Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;

    .line 39
    iput-object p2, p0, Lcom/reandroid/dex/key/ParameterisedTypeKey;->protoKey:Lcom/reandroid/dex/key/ParameterisedProtoKey;

    return-void
.end method

.method private buildInnerClassKey(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/TypeKey;
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 135
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getParameterName()Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 136
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->isInnerName()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 139
    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p1

    .line 141
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 143
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->getName()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2e

    const/16 v1, 0x24

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 144
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ";"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method private changeParameterName(Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;)Lcom/reandroid/dex/key/ParameterisedTypeKey;
    .locals 1

    .line 99
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getParameterName()Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 102
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getProtoKey()Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->create(Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;Lcom/reandroid/dex/key/ParameterisedProtoKey;)Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object p0

    return-object p0
.end method

.method private changeParameterName(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ParameterisedTypeKey;
    .locals 1

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getRawType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 106
    invoke-static {v0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 109
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getParameterName()Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->changeName(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->changeParameterName(Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;)Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public static create(Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;Lcom/reandroid/dex/key/ParameterisedProtoKey;)Lcom/reandroid/dex/key/ParameterisedTypeKey;
    .locals 1

    if-eqz p1, :cond_0

    .line 277
    invoke-virtual {p1}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->isBlank()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    if-nez p0, :cond_1

    const/4 p0, 0x0

    return-object p0

    .line 281
    :cond_1
    sget-object p1, Lcom/reandroid/dex/key/ParameterisedProtoKey;->EMPTY:Lcom/reandroid/dex/key/ParameterisedProtoKey;

    .line 283
    :cond_2
    new-instance v0, Lcom/reandroid/dex/key/ParameterisedTypeKey;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey;-><init>(Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;Lcom/reandroid/dex/key/ParameterisedProtoKey;)V

    return-object v0
.end method

.method static isNameStop(C)Z
    .locals 1

    const/16 v0, 0x3c

    if-eq p0, v0, :cond_0

    const/16 v0, 0x3e

    if-eq p0, v0, :cond_0

    const/16 v0, 0x28

    if-eq p0, v0, :cond_0

    const/16 v0, 0x29

    if-eq p0, v0, :cond_0

    const/16 v0, 0x3b

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method static isWild(C)Z
    .locals 1

    const/16 v0, 0x3a

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2d

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2b

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2a

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ParameterisedTypeKey;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 286
    invoke-static {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->readName(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;

    move-result-object v0

    .line 288
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v1

    if-nez v1, :cond_1

    .line 289
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    const/16 v2, 0x3c

    if-eq v1, v2, :cond_0

    const/16 v2, 0x28

    if-ne v1, v2, :cond_1

    if-nez v0, :cond_1

    .line 291
    :cond_0
    invoke-static {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v0, :cond_2

    .line 294
    invoke-virtual {v0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->isTypeUse()Z

    move-result v2

    if-eqz v2, :cond_2

    const/16 v2, 0x3b

    .line 295
    invoke-static {p0, v2}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 297
    :cond_2
    invoke-static {v0, v1}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->create(Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;Lcom/reandroid/dex/key/ParameterisedProtoKey;)Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object v0

    if-eqz v0, :cond_3

    return-object v0

    .line 299
    :cond_3
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v1, "Invalid ParameterisedTypeKey"

    invoke-direct {v0, v1, p0}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0
.end method

.method private static readName(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;
    .locals 1

    .line 305
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->getASCII(I)C

    move-result v0

    .line 306
    invoke-static {v0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->isNameStop(C)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 309
    :cond_0
    invoke-static {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;->readWild(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ParameterisedTypeKey$Wild;

    move-result-object v0

    if-nez v0, :cond_1

    .line 311
    invoke-static {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$InnerClassName;->readInnerClassName(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ParameterisedTypeKey$InnerClassName;

    move-result-object v0

    :cond_1
    if-nez v0, :cond_2

    .line 314
    invoke-static {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$Definition;->readDefinition(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ParameterisedTypeKey$Definition;

    move-result-object v0

    :cond_2
    if-nez v0, :cond_3

    .line 317
    invoke-static {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUsePrimitive;->readTypeUsePrimitive(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUsePrimitive;

    move-result-object v0

    :cond_3
    if-nez v0, :cond_4

    .line 320
    invoke-static {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUseVariable;->readTypeUseVariable(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUseVariable;

    move-result-object v0

    :cond_4
    if-nez v0, :cond_5

    .line 323
    invoke-static {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;->readTypeUse(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ParameterisedTypeKey$TypeUse;

    move-result-object p0

    return-object p0

    :cond_5
    return-object v0
.end method

.method private replaceType(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ParameterisedTypeKey;
    .locals 3

    .line 170
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getParameterName()Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 172
    invoke-virtual {v0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->isClassType()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 173
    invoke-virtual {v0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    .line 174
    invoke-virtual {p2, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 175
    invoke-virtual {v0, p3}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->changeName(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->changeParameterName(Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;)Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object p0

    return-object p0

    .line 177
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->isInnerName()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p2, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 178
    invoke-virtual {p3}, Lcom/reandroid/dex/key/TypeKey;->getSimpleInnerName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->changeParameterName(Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;)Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object p0

    return-object p0

    :cond_1
    if-eqz p1, :cond_2

    .line 182
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getProtoKey()Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object v0

    .line 183
    invoke-virtual {v0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->getReturnType()Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 184
    invoke-virtual {v1}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->isInnerType()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 185
    invoke-direct {v1, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->buildInnerClassKey(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    .line 187
    invoke-direct {v1, p1, p2, p3}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->replaceType(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object p1

    .line 186
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->changeReturnType(Lcom/reandroid/dex/key/ParameterisedTypeKey;)Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->changeProtoKey(Lcom/reandroid/dex/key/ParameterisedProtoKey;)Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object p0

    :cond_2
    return-object p0
.end method


# virtual methods
.method appendString(Ljava/lang/StringBuilder;Z)V
    .locals 1

    .line 264
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getParameterName()Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 267
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->appendString(Ljava/lang/StringBuilder;Z)V

    .line 268
    invoke-virtual {v0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->isTypeUse()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 270
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getProtoKey()Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->appendString(Ljava/lang/StringBuilder;Z)V

    if-eqz v0, :cond_1

    const/16 p0, 0x3b

    .line 272
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    return-void
.end method

.method buildSignature(Lcom/reandroid/dex/key/DalvikSignatureBuilder;)V
    .locals 1

    .line 154
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getParameterName()Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 157
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->buildSignature(Lcom/reandroid/dex/key/DalvikSignatureBuilder;)V

    .line 158
    invoke-virtual {v0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->isTypeUse()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 161
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getProtoKey()Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->buildSignature(Lcom/reandroid/dex/key/DalvikSignatureBuilder;)V

    if-eqz v0, :cond_1

    const/16 p0, 0x3b

    .line 164
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/key/DalvikSignatureBuilder;->append(C)V

    .line 165
    invoke-virtual {p1}, Lcom/reandroid/dex/key/DalvikSignatureBuilder;->flushPending()V

    :cond_1
    return-void
.end method

.method public changeProtoKey(Lcom/reandroid/dex/key/ParameterisedProtoKey;)Lcom/reandroid/dex/key/ParameterisedTypeKey;
    .locals 1

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getProtoKey()Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 69
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getParameterName()Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->create(Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;Lcom/reandroid/dex/key/ParameterisedProtoKey;)Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object p0

    return-object p0
.end method

.method public compareTo(Ljava/lang/Object;)I
    .locals 2

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-nez p1, :cond_1

    const/4 p0, -0x1

    return p0

    .line 223
    :cond_1
    instance-of v0, p1, Lcom/reandroid/dex/key/ParameterisedTypeKey;

    if-nez v0, :cond_2

    .line 224
    invoke-static {p0, p1}, Lcom/reandroid/utils/StringsUtil;->compareToString(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 226
    :cond_2
    check-cast p1, Lcom/reandroid/dex/key/ParameterisedTypeKey;

    .line 227
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getParameterName()Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getParameterName()Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v0

    if-nez v0, :cond_3

    .line 229
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getProtoKey()Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getProtoKey()Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0

    :cond_3
    return v0
.end method

.method public contents()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/key/Key;",
            ">;"
        }
    .end annotation

    .line 212
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getTypes()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 239
    :cond_0
    instance-of v1, p1, Lcom/reandroid/dex/key/ParameterisedTypeKey;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 242
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/ParameterisedTypeKey;

    .line 243
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getParameterName()Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getParameterName()Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 244
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getProtoKey()Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getProtoKey()Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public getComment()Ljava/lang/String;
    .locals 2

    .line 253
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x1

    .line 254
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->appendString(Ljava/lang/StringBuilder;Z)V

    .line 255
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getDeclaring()Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getOwner()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    if-nez v0, :cond_0

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getRawType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method getInnerClassKeys()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation

    .line 112
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->isInnerType()Z

    move-result v0

    if-nez v0, :cond_0

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getProtoKey()Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->getReturnType()Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getRawType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getInnerClassKeys(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 118
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method getInnerClassKeys(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/TypeKey;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 121
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->isInnerType()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 124
    invoke-direct {p0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->buildInnerClassKey(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    .line 125
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getProtoKey()Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->getReturnType()Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 127
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getInnerClassKeys(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p1}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 129
    :cond_0
    invoke-static {p1}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 122
    :cond_1
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getParameterName()Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getOwner()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getInnerClassKeys()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->getFirst(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public getParameter(I)Lcom/reandroid/dex/key/ParameterisedTypeKey;
    .locals 0

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getProtoKey()Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ParameterisedTypeKey;

    return-object p0
.end method

.method getParameterName()Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;
    .locals 0

    .line 73
    iget-object p0, p0, Lcom/reandroid/dex/key/ParameterisedTypeKey;->parameterName:Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;

    return-object p0
.end method

.method public getParametersCount()I
    .locals 0

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getProtoKey()Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->size()I

    move-result p0

    return p0
.end method

.method public getProtoKey()Lcom/reandroid/dex/key/ParameterisedProtoKey;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/reandroid/dex/key/ParameterisedTypeKey;->protoKey:Lcom/reandroid/dex/key/ParameterisedProtoKey;

    return-object p0
.end method

.method public bridge synthetic getRawType()Lcom/reandroid/dex/key/TypeDescriptorKey;
    .locals 0

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getRawType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getRawType()Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    .line 89
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getParameterName()Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->isInnerName()Z

    move-result v0

    if-nez v0, :cond_0

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTypes()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getInnerClassKeys()Ljava/util/Iterator;

    move-result-object v0

    .line 149
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getRawType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v1

    .line 150
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getProtoKey()Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->getTypes()Ljava/util/Iterator;

    move-result-object p0

    .line 147
    invoke-static {v0, v1, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->three(Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    .line 249
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getParameterName()Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getProtoKey()Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method isInnerType()Z
    .locals 0

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getParameterName()Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 77
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;->isInnerName()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isParametrisedType()Z
    .locals 1

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getProtoKey()Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object p0

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->isMethod()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isTypeVariableDefinition()Z
    .locals 0

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getParameterName()Lcom/reandroid/dex/key/ParameterisedTypeKey$ParameterName;

    move-result-object p0

    instance-of p0, p0, Lcom/reandroid/dex/key/ParameterisedTypeKey$Definition;

    return p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 32
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object p0

    return-object p0
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ParameterisedTypeKey;
    .locals 3

    .line 194
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 195
    check-cast p2, Lcom/reandroid/dex/key/ParameterisedTypeKey;

    return-object p2

    .line 198
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/TypeKey;

    if-eqz v0, :cond_1

    .line 199
    move-object v0, p1

    check-cast v0, Lcom/reandroid/dex/key/TypeKey;

    move-object v1, p2

    check-cast v1, Lcom/reandroid/dex/key/TypeKey;

    const/4 v2, 0x0

    invoke-direct {p0, v2, v0, v1}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->replaceType(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object p0

    .line 201
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getRawType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 202
    move-object v0, p2

    check-cast v0, Lcom/reandroid/dex/key/TypeKey;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->changeParameterName(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object p0

    .line 204
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getProtoKey()Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object v0

    .line 205
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object p1

    .line 206
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->changeProtoKey(Lcom/reandroid/dex/key/ParameterisedProtoKey;)Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 259
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 260
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->appendString(Ljava/lang/StringBuilder;Z)V

    .line 261
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
