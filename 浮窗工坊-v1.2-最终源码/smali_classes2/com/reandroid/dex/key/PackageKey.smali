.class public Lcom/reandroid/dex/key/PackageKey;
.super Ljava/lang/Object;
.source "PackageKey.java"

# interfaces
.implements Lcom/reandroid/dex/key/Key;


# static fields
.field public static final ROOT:Lcom/reandroid/dex/key/PackageKey;


# instance fields
.field private final name:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 30
    new-instance v0, Lcom/reandroid/dex/key/PackageKey;

    const-string v1, "L"

    invoke-direct {v0, v1}, Lcom/reandroid/dex/key/PackageKey;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/key/PackageKey;->ROOT:Lcom/reandroid/dex/key/PackageKey;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/reandroid/dex/key/PackageKey;->name:Ljava/lang/String;

    return-void
.end method

.method private static convertSourceName(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 296
    const-string v0, "L"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0x2f

    .line 299
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_1

    :cond_0
    return-object p0

    :cond_1
    const/16 v1, 0x2e

    .line 302
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 303
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    .line 304
    new-instance v2, Ljava/lang/StringBuilder;

    add-int/lit8 v3, v1, 0x2

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    const/16 v3, 0x4c

    .line 305
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 306
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 307
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result p0

    if-eq p0, v0, :cond_2

    .line 308
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 310
    :cond_2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static createNew(Ljava/lang/String;)Lcom/reandroid/dex/key/PackageKey;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 290
    :cond_0
    const-string v0, "L"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 291
    sget-object p0, Lcom/reandroid/dex/key/PackageKey;->ROOT:Lcom/reandroid/dex/key/PackageKey;

    return-object p0

    .line 293
    :cond_1
    new-instance v0, Lcom/reandroid/dex/key/PackageKey;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/PackageKey;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static getPackageName(Lcom/reandroid/dex/key/TypeKey;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 324
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->isPrimitive()Z

    move-result v1

    if-nez v1, :cond_1

    .line 327
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/PackageKey;->removeArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 328
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_1

    const/4 v1, 0x0

    .line 329
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x4c

    if-ne v2, v3, :cond_1

    const/16 v0, 0x2f

    .line 332
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-gez v0, :cond_0

    .line 334
    const-string p0, "L"

    return-object p0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 336
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method public static of(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/PackageKey;
    .locals 0

    .line 245
    invoke-static {p0}, Lcom/reandroid/dex/key/PackageKey;->getPackageName(Lcom/reandroid/dex/key/TypeKey;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/PackageKey;->createNew(Ljava/lang/String;)Lcom/reandroid/dex/key/PackageKey;

    move-result-object p0

    return-object p0
.end method

.method public static of(Ljava/lang/String;)Lcom/reandroid/dex/key/PackageKey;
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 251
    :cond_0
    invoke-static {p0}, Lcom/reandroid/dex/key/PackageKey;->removeArray(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/PackageKey;->convertSourceName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 252
    const-string v1, "L"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 253
    sget-object p0, Lcom/reandroid/dex/key/PackageKey;->ROOT:Lcom/reandroid/dex/key/PackageKey;

    return-object p0

    .line 255
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_2

    const/4 v2, 0x0

    .line 256
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x4c

    if-ne v2, v3, :cond_2

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2f

    if-ne v1, v2, :cond_2

    .line 259
    invoke-static {p0}, Lcom/reandroid/dex/key/PackageKey;->createNew(Ljava/lang/String;)Lcom/reandroid/dex/key/PackageKey;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0
.end method

.method public static readOrNull(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/PackageKey;
    .locals 7

    .line 262
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 263
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v0

    const/16 v2, 0x4c

    if-ne v0, v2, :cond_1

    .line 266
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->indexOfLineEnd()I

    move-result v0

    .line 267
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->indexOfWhiteSpace()I

    move-result v3

    if-ltz v3, :cond_1

    if-gt v3, v0, :cond_1

    .line 271
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    sub-int v4, v3, v0

    const/4 v5, 0x1

    sub-int/2addr v3, v5

    .line 273
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/smali/SmaliReader;->getASCII(I)C

    move-result v3

    const/16 v6, 0x2f

    if-eq v3, v6, :cond_0

    if-eq v4, v5, :cond_0

    if-eq v3, v2, :cond_0

    return-object v1

    .line 279
    :cond_0
    invoke-virtual {p0, v4}, Lcom/reandroid/dex/smali/SmaliReader;->readString(I)Ljava/lang/String;

    move-result-object v1

    .line 280
    invoke-static {v1}, Lcom/reandroid/dex/key/PackageKey;->of(Ljava/lang/String;)Lcom/reandroid/dex/key/PackageKey;

    move-result-object v1

    if-nez v1, :cond_1

    .line 282
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    :cond_1
    return-object v1
.end method

.method private static removeArray(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 313
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 315
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x5b

    if-ne v2, v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_1

    .line 319
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 210
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public changeSimpleName(Ljava/lang/String;)Lcom/reandroid/dex/key/PackageKey;
    .locals 4

    .line 137
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->isRootPackage()Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    .line 141
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/4 v2, 0x1

    const/16 v3, 0x2f

    if-ne v1, v3, :cond_0

    .line 142
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 144
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v2

    .line 145
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, v3, :cond_1

    .line 146
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 148
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    return-object p0

    .line 151
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->getParent()Lcom/reandroid/dex/key/PackageKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/PackageKey;->createNew(Ljava/lang/String;)Lcom/reandroid/dex/key/PackageKey;

    move-result-object p0

    return-object p0
.end method

.method public child(Ljava/lang/String;)Lcom/reandroid/dex/key/PackageKey;
    .locals 4

    const/4 v0, 0x0

    .line 113
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/4 v2, 0x1

    const/16 v3, 0x2f

    if-ne v1, v3, :cond_0

    .line 114
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 116
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v2

    .line 117
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, v3, :cond_1

    .line 118
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 120
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-object p0

    .line 123
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/PackageKey;->createNew(Ljava/lang/String;)Lcom/reandroid/dex/key/PackageKey;

    move-result-object p0

    return-object p0
.end method

.method public compareTo(Ljava/lang/Object;)I
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 218
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/PackageKey;

    if-nez v0, :cond_1

    .line 219
    invoke-static {p0, p1}, Lcom/reandroid/utils/StringsUtil;->compareToString(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 221
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/PackageKey;

    .line 222
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0
.end method

.method public contains(Lcom/reandroid/dex/key/PackageKey;)Z
    .locals 1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 171
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/key/PackageKey;->isRootPackage()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 174
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public contains(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 1

    .line 189
    invoke-static {p1}, Lcom/reandroid/dex/key/PackageKey;->getPackageName(Lcom/reandroid/dex/key/TypeKey;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 193
    :cond_0
    invoke-static {p1}, Lcom/reandroid/dex/key/PackageKey;->getPackageName(Lcom/reandroid/dex/key/TypeKey;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/PackageKey;->contains(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public contains(Ljava/lang/String;)Z
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 186
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public contents()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/PackageKey;",
            ">;"
        }
    .end annotation

    .line 205
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->getParents()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/CombiningIterator;->singleOne(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public depth()I
    .locals 1

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2f

    invoke-static {p0, v0}, Lcom/reandroid/utils/StringsUtil;->countChar(Ljava/lang/String;C)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 229
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/PackageKey;

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 232
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/PackageKey;

    .line 233
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public equalsPackage(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 180
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Lcom/reandroid/dex/key/PackageKey;->getPackageName(Lcom/reandroid/dex/key/TypeKey;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public equalsPackage(Ljava/lang/String;)Z
    .locals 0

    .line 177
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/reandroid/dex/key/PackageKey;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getParent()Lcom/reandroid/dex/key/PackageKey;
    .locals 3

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p0

    .line 70
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/16 v2, 0x2f

    sub-int/2addr v0, v1

    .line 74
    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v0

    if-gez v0, :cond_1

    .line 76
    sget-object p0, Lcom/reandroid/dex/key/PackageKey;->ROOT:Lcom/reandroid/dex/key/PackageKey;

    return-object p0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    .line 78
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/PackageKey;->createNew(Ljava/lang/String;)Lcom/reandroid/dex/key/PackageKey;

    move-result-object p0

    return-object p0
.end method

.method public getParents()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/PackageKey;",
            ">;"
        }
    .end annotation

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->getParent()Lcom/reandroid/dex/key/PackageKey;

    move-result-object p0

    if-nez p0, :cond_0

    .line 83
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 85
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->getParents()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/CombiningIterator;->singleOne(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getSimpleName()Ljava/lang/String;
    .locals 4

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p0

    .line 43
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    .line 45
    sget-object p0, Lcom/reandroid/utils/StringsUtil;->EMPTY:Ljava/lang/String;

    return-object p0

    :cond_0
    add-int/lit8 v2, v0, -0x1

    const/16 v3, 0x2f

    sub-int/2addr v0, v1

    .line 48
    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v0

    const/4 v1, 0x1

    if-ltz v0, :cond_1

    add-int/2addr v1, v0

    .line 54
    :cond_1
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSourceName()Ljava/lang/String;
    .locals 2

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p0

    .line 58
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    .line 60
    sget-object p0, Lcom/reandroid/utils/StringsUtil;->EMPTY:Ljava/lang/String;

    return-object p0

    :cond_0
    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .line 62
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2f

    const/16 v1, 0x2e

    .line 63
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 237
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    return p0
.end method

.method public isChildOf(Lcom/reandroid/dex/key/PackageKey;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    if-eq p1, p0, :cond_0

    .line 160
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p0

    .line 161
    invoke-virtual {p1}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p1

    .line 162
    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 165
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    const/16 v2, 0x2f

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->lastIndexOf(II)I

    move-result p0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v0
.end method

.method public isRootPackage()Z
    .locals 1

    .line 154
    const-string v0, "L"

    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public replace(Lcom/reandroid/dex/key/PackageKey;Lcom/reandroid/dex/key/PackageKey;)Lcom/reandroid/dex/key/PackageKey;
    .locals 1

    const/4 v0, 0x1

    .line 88
    invoke-virtual {p0, p1, p2, v0}, Lcom/reandroid/dex/key/PackageKey;->replace(Lcom/reandroid/dex/key/PackageKey;Lcom/reandroid/dex/key/PackageKey;Z)Lcom/reandroid/dex/key/PackageKey;

    move-result-object p0

    return-object p0
.end method

.method public replace(Lcom/reandroid/dex/key/PackageKey;Lcom/reandroid/dex/key/PackageKey;Z)Lcom/reandroid/dex/key/PackageKey;
    .locals 1

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    .line 91
    invoke-virtual {p1, p2}, Lcom/reandroid/dex/key/PackageKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->isRootPackage()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/key/PackageKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz p3, :cond_2

    .line 100
    invoke-virtual {p1}, Lcom/reandroid/dex/key/PackageKey;->isRootPackage()Z

    move-result p3

    if-eqz p3, :cond_0

    .line 101
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p0

    const/4 p2, 0x1

    invoke-virtual {p0, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 101
    invoke-static {p0}, Lcom/reandroid/dex/key/PackageKey;->createNew(Ljava/lang/String;)Lcom/reandroid/dex/key/PackageKey;

    move-result-object p0

    return-object p0

    .line 104
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p1

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p3

    .line 106
    invoke-virtual {p3, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 107
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p3, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/PackageKey;->createNew(Ljava/lang/String;)Lcom/reandroid/dex/key/PackageKey;

    move-result-object p0

    return-object p0

    :cond_1
    return-object p2

    :cond_2
    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 28
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/PackageKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/PackageKey;

    move-result-object p0

    return-object p0
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/PackageKey;
    .locals 1

    .line 198
    instance-of v0, p1, Lcom/reandroid/dex/key/PackageKey;

    if-eqz v0, :cond_0

    instance-of v0, p2, Lcom/reandroid/dex/key/PackageKey;

    if-eqz v0, :cond_0

    .line 201
    check-cast p1, Lcom/reandroid/dex/key/PackageKey;

    check-cast p2, Lcom/reandroid/dex/key/PackageKey;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/reandroid/dex/key/PackageKey;->replace(Lcom/reandroid/dex/key/PackageKey;Lcom/reandroid/dex/key/PackageKey;Z)Lcom/reandroid/dex/key/PackageKey;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 241
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public type(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;
    .locals 4

    const/4 v0, 0x0

    .line 127
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2f

    const/4 v3, 0x1

    if-ne v1, v2, :cond_0

    .line 128
    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 130
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v3

    .line 131
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x3b

    if-ne v2, v3, :cond_1

    .line 132
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 134
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/key/PackageKey;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ";"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method
