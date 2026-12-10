.class public Lcom/reandroid/identifiers/ResourceIdentifier;
.super Lcom/reandroid/identifiers/Identifier;
.source "ResourceIdentifier.java"


# static fields
.field public static final NAME_LENGTH_MAX:I = 0x64

.field public static final NAME_LENGTH_MIN:I = 0x1


# instance fields
.field private mHasGoodName:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 31
    invoke-direct {p0, v0, v1}, Lcom/reandroid/identifiers/ResourceIdentifier;-><init>(ILjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2}, Lcom/reandroid/identifiers/Identifier;-><init>(ILjava/lang/String;)V

    return-void
.end method

.method public static buildResourceName(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 212
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p0, :cond_0

    .line 214
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_0
    if-eqz p1, :cond_1

    .line 217
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x3a

    .line 218
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    if-eqz p2, :cond_2

    .line 221
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x2f

    .line 222
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 224
    :cond_2
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 225
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 0

    .line 194
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getPackageIdentifier()Lcom/reandroid/identifiers/PackageIdentifier;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 196
    invoke-virtual {p0}, Lcom/reandroid/identifiers/PackageIdentifier;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static isAtoZ(C)Z
    .locals 2

    const/16 v0, 0x41

    const/4 v1, 0x1

    if-lt p0, v0, :cond_0

    const/16 v0, 0x5a

    if-gt p0, v0, :cond_0

    return v1

    :cond_0
    const/16 v0, 0x61

    if-lt p0, v0, :cond_1

    const/16 v0, 0x7a

    if-gt p0, v0, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static isDigits(C)Z
    .locals 1

    const/16 v0, 0x30

    if-lt p0, v0, :cond_0

    const/16 v0, 0x39

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static isGoodFirstChar(C)Z
    .locals 1

    .line 256
    invoke-static {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->isAtoZ(C)Z

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0x5f

    if-eq p0, v0, :cond_0

    const/16 v0, 0x24

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static isGoodName(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 231
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    if-lt v1, v2, :cond_4

    const/16 v3, 0x64

    if-gt v1, v3, :cond_4

    .line 235
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    .line 236
    aget-char v1, p0, v0

    invoke-static {v1}, Lcom/reandroid/identifiers/ResourceIdentifier;->isGoodFirstChar(C)Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 239
    :cond_1
    array-length v1, p0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_3

    .line 241
    aget-char v4, p0, v3

    invoke-static {v4}, Lcom/reandroid/identifiers/ResourceIdentifier;->isGoodNameChar(C)Z

    move-result v4

    if-nez v4, :cond_2

    return v0

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return v2

    :cond_4
    return v0
.end method

.method private static isGoodNameChar(C)Z
    .locals 1

    .line 248
    invoke-static {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->isAtoZ(C)Z

    move-result v0

    if-nez v0, :cond_0

    .line 249
    invoke-static {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->isDigits(C)Z

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0x5f

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2e

    if-eq p0, v0, :cond_0

    const/16 v0, 0x24

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2d

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public generateUniqueName()Ljava/lang/String;
    .locals 2

    .line 134
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getTypeName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 136
    const-string v0, "res"

    .line 138
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getHexId()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getHexId()Ljava/lang/String;
    .locals 0

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getResourceId()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getPackageId()I
    .locals 0

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getTypeIdentifier()Lcom/reandroid/identifiers/TypeIdentifier;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TypeIdentifier;->getPackageId()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getPackageIdentifier()Lcom/reandroid/identifiers/PackageIdentifier;
    .locals 0

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getTypeIdentifier()Lcom/reandroid/identifiers/TypeIdentifier;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TypeIdentifier;->getPackageIdentifier()Lcom/reandroid/identifiers/PackageIdentifier;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 0

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getTypeIdentifier()Lcom/reandroid/identifiers/TypeIdentifier;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TypeIdentifier;->getPackageName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getResourceId()I
    .locals 2

    .line 85
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getPackageId()I

    move-result v0

    shl-int/lit8 v0, v0, 0x18

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getTypeId()I

    move-result v1

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getId()I

    move-result p0

    or-int/2addr v0, p0

    return v0
.end method

.method public getResourceName()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 99
    invoke-virtual {p0, v0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getResourceName(Lcom/reandroid/identifiers/PackageIdentifier;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getResourceName(CZZ)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getPackageName()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    move-object p2, v0

    :goto_0
    if-eqz p3, :cond_1

    .line 107
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getTypeName()Ljava/lang/String;

    move-result-object v0

    .line 108
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p2, v0, p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->buildResourceName(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getResourceName(Lcom/reandroid/identifiers/PackageIdentifier;)Ljava/lang/String;
    .locals 2

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getPackageIdentifier()Lcom/reandroid/identifiers/PackageIdentifier;

    move-result-object v0

    const/4 v1, 0x1

    if-eq p1, v0, :cond_0

    move p1, v1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const/16 v0, 0x40

    .line 103
    invoke-virtual {p0, v0, p1, v1}, Lcom/reandroid/identifiers/ResourceIdentifier;->getResourceName(CZZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTypeId()I
    .locals 0

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getTypeIdentifier()Lcom/reandroid/identifiers/TypeIdentifier;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TypeIdentifier;->getId()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getTypeIdentifier()Lcom/reandroid/identifiers/TypeIdentifier;
    .locals 0

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getParent()Lcom/reandroid/identifiers/Identifier;

    move-result-object p0

    check-cast p0, Lcom/reandroid/identifiers/TypeIdentifier;

    return-object p0
.end method

.method public getTypeName()Ljava/lang/String;
    .locals 0

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getTypeIdentifier()Lcom/reandroid/identifiers/TypeIdentifier;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/identifiers/TypeIdentifier;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method getUniqueId()J
    .locals 4

    .line 117
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getResourceId()I

    move-result p0

    int-to-long v0, p0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method

.method public hasGoodName()Z
    .locals 1

    .line 201
    iget-object v0, p0, Lcom/reandroid/identifiers/ResourceIdentifier;->mHasGoodName:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    .line 202
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/identifiers/ResourceIdentifier;->isGoodName(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/identifiers/ResourceIdentifier;->mHasGoodName:Ljava/lang/Boolean;

    .line 204
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public isGeneratedName()Z
    .locals 3

    .line 141
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 145
    :cond_0
    const-string v2, "_0x"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    return v1

    .line 148
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->generateUniqueName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public renameBadSpec()Z
    .locals 1

    .line 155
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->hasGoodName()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 156
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->renameDollarPrefix()Z

    move-result p0

    return p0

    .line 158
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->generateUniqueName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/identifiers/ResourceIdentifier;->setName(Ljava/lang/String;)V

    .line 159
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->renameSpec()Z

    move-result p0

    return p0
.end method

.method public renameDollarPrefix()Z
    .locals 4

    .line 162
    invoke-static {}, Lcom/reandroid/identifiers/Identifier;->isAapt()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 165
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getName()Ljava/lang/String;

    move-result-object v0

    .line 166
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x24

    if-eq v2, v3, :cond_1

    return v1

    :cond_1
    const/4 v1, 0x1

    .line 169
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 171
    invoke-virtual {p0, v0}, Lcom/reandroid/identifiers/ResourceIdentifier;->setName(Ljava/lang/String;)V

    .line 172
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->renameSpec()Z

    move-result p0

    return p0
.end method

.method public renameSpec()Z
    .locals 3

    .line 175
    invoke-direct {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 179
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getResourceId()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    .line 183
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getName()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_2

    return v1

    .line 187
    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/arsc/model/ResourceEntry;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    return v1

    .line 190
    :cond_3
    invoke-virtual {v0, p0}, Lcom/reandroid/arsc/model/ResourceEntry;->setName(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method public renameSpecGenerated()Z
    .locals 1

    .line 151
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->generateUniqueName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/identifiers/ResourceIdentifier;->setName(Ljava/lang/String;)V

    .line 152
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->renameSpec()Z

    move-result p0

    return p0
.end method

.method public setId(I)V
    .locals 1

    const v0, 0xffff

    and-int/2addr p1, v0

    .line 92
    invoke-super {p0, p1}, Lcom/reandroid/identifiers/Identifier;->setId(I)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 112
    invoke-super {p0, p1}, Lcom/reandroid/identifiers/Identifier;->setName(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 113
    iput-object p1, p0, Lcom/reandroid/identifiers/ResourceIdentifier;->mHasGoodName:Ljava/lang/Boolean;

    return-void
.end method

.method public setTag(Ljava/lang/Object;)V
    .locals 2

    .line 121
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getTypeIdentifier()Lcom/reandroid/identifiers/TypeIdentifier;

    move-result-object v0

    if-nez v0, :cond_0

    .line 123
    invoke-super {p0, p1}, Lcom/reandroid/identifiers/Identifier;->setTag(Ljava/lang/Object;)V

    return-void

    .line 126
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getTag()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 128
    invoke-virtual {v0, v1}, Lcom/reandroid/identifiers/TypeIdentifier;->removeTag(Ljava/lang/Object;)V

    .line 130
    :cond_1
    invoke-virtual {v0, p1, p0}, Lcom/reandroid/identifiers/TypeIdentifier;->addTag(Ljava/lang/Object;Lcom/reandroid/identifiers/ResourceIdentifier;)V

    .line 131
    invoke-super {p0, p1}, Lcom/reandroid/identifiers/Identifier;->setTag(Ljava/lang/Object;)V

    return-void
.end method

.method public setTypeIdentifier(Lcom/reandroid/identifiers/TypeIdentifier;)V
    .locals 0

    .line 47
    invoke-virtual {p0, p1}, Lcom/reandroid/identifiers/ResourceIdentifier;->setParent(Lcom/reandroid/identifiers/Identifier;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 208
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getHexId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getResourceName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public write(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    const-string v0, "\n  "

    invoke-interface {p1, v0}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const/4 v0, 0x0

    .line 37
    const-string v1, "public"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 38
    const-string v2, "id"

    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getHexId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v2, v3}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 39
    const-string v2, "type"

    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getTypeName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v2, v3}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 40
    const-string v2, "name"

    invoke-virtual {p0}, Lcom/reandroid/identifiers/ResourceIdentifier;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v0, v2, p0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 41
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method
