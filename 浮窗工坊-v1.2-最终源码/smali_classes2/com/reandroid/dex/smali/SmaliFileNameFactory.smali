.class public Lcom/reandroid/dex/smali/SmaliFileNameFactory;
.super Ljava/lang/Object;
.source "SmaliFileNameFactory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileEntry;,
        Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;,
        Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;,
        Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;
    }
.end annotation


# static fields
.field private static final MAX_FILENAME_LENGTH:I = 0xff

.field private static final NUMERIC_SUFFIX_RESERVE:I = 0x6

.field private static final reservedFileNameRegex:Ljava/util/regex/Pattern;


# instance fields
.field private final caseSensitivity:Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;

.field private final fileExtension:Ljava/lang/String;

.field private final top:Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 203
    const-string v0, "^(CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])(\\..*)?$"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->reservedFileNameRegex:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;)V
    .locals 1

    .line 50
    const-string v0, ".smali"

    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/smali/SmaliFileNameFactory;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Ljava/lang/String;)V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p2, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->fileExtension:Ljava/lang/String;

    .line 54
    new-instance p2, Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;

    invoke-direct {p2}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;-><init>()V

    iput-object p2, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->caseSensitivity:Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;

    .line 55
    new-instance v0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;

    invoke-direct {v0, p0, p2, p1}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;-><init>(Lcom/reandroid/dex/smali/SmaliFileNameFactory;Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;Ljava/io/File;)V

    iput-object v0, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->top:Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Ljava/lang/String;ZZ)V
    .locals 0

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-object p2, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->fileExtension:Ljava/lang/String;

    .line 61
    new-instance p2, Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;

    invoke-direct {p2}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;-><init>()V

    iput-object p2, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->caseSensitivity:Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;

    .line 62
    invoke-virtual {p2, p3}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;->setCaseSensitive(Z)V

    .line 63
    invoke-virtual {p2, p4}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;->setModifyWindowsReservedFilenames(Z)V

    .line 64
    new-instance p3, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;

    invoke-direct {p3, p0, p2, p1}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;-><init>(Lcom/reandroid/dex/smali/SmaliFileNameFactory;Lcom/reandroid/dex/smali/SmaliFileNameFactory$CaseSensitivity;Ljava/io/File;)V

    iput-object p3, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->top:Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;

    return-void
.end method

.method static synthetic access$200()Z
    .locals 1

    .line 39
    invoke-static {}, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->isWindows()Z

    move-result v0

    return v0
.end method

.method static synthetic access$300(Ljava/lang/String;)Z
    .locals 0

    .line 39
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->isReservedFileName(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$400(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 39
    invoke-static {p0, p1}, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->addSuffixBeforeExtension(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Ljava/lang/String;)I
    .locals 0

    .line 39
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->utf8Length(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$600(Lcom/reandroid/dex/smali/SmaliFileNameFactory;)I
    .locals 0

    .line 39
    invoke-direct {p0}, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->getMaxFilenameLength()I

    move-result p0

    return p0
.end method

.method private static addSuffixBeforeExtension(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const/16 v0, 0x2e

    .line 467
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 469
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, 0x1

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    if-gez v0, :cond_0

    .line 471
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 472
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 474
    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 475
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 476
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 478
    :goto_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private addUniqueChild(Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;[Ljava/lang/String;I)Ljava/io/File;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 112
    array-length v0, p2

    add-int/lit8 v0, v0, -0x1

    if-ne p3, v0, :cond_0

    .line 113
    new-instance v0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileEntry;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    aget-object p2, p2, p3

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p3, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->fileExtension:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileEntry;-><init>(Lcom/reandroid/dex/smali/SmaliFileNameFactory;Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliFileNameFactory$1;)V

    .line 115
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->addChild(Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;)Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;

    .line 117
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileEntry;->getPhysicalName()Ljava/lang/String;

    move-result-object p0

    .line 119
    new-instance p2, Ljava/io/File;

    invoke-static {p1}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->access$100(Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;)Ljava/io/File;

    move-result-object p1

    invoke-direct {p2, p1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p2

    .line 121
    :cond_0
    new-instance v0, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;

    aget-object v1, p2, p3

    invoke-direct {v0, p0, p1, v1}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;-><init>(Lcom/reandroid/dex/smali/SmaliFileNameFactory;Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;Ljava/lang/String;)V

    .line 122
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;->addChild(Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;)Lcom/reandroid/dex/smali/SmaliFileNameFactory$FileSystemEntry;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;

    add-int/lit8 p3, p3, 0x1

    .line 123
    invoke-direct {p0, p1, p2, p3}, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->addUniqueChild(Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;[Ljava/lang/String;I)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method private getMaxFilenameLength()I
    .locals 0

    const/16 p0, 0xf9

    return p0
.end method

.method private static isReservedFileName(Ljava/lang/String;)Z
    .locals 1

    .line 207
    sget-object v0, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->reservedFileNameRegex:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    return p0
.end method

.method private static isWindows()Z
    .locals 2

    .line 200
    const-string v0, "os.name"

    const-string v1, ""

    invoke-static {v0, v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "windows"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    return v0
.end method

.method static shortenPathComponent(Ljava/lang/String;I)Ljava/lang/String;
    .locals 5

    add-int/lit8 p1, p1, 0x1

    .line 156
    :try_start_0
    const-string v0, "UTF-32BE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->asIntBuffer()Ljava/nio/IntBuffer;

    move-result-object p0

    .line 157
    invoke-virtual {p0}, Ljava/nio/IntBuffer;->limit()I

    move-result v0

    new-array v1, v0, [I

    .line 158
    invoke-virtual {p0, v1}, Ljava/nio/IntBuffer;->get([I)Ljava/nio/IntBuffer;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 163
    div-int/lit8 p0, v0, 0x2

    add-int/lit8 v2, p0, 0x1

    .line 167
    aget v3, v1, p0

    invoke-static {v3}, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->utf8Length(I)I

    move-result v3

    .line 169
    rem-int/lit8 v4, v0, 0x2

    if-nez v4, :cond_0

    if-ge v3, p1, :cond_0

    .line 170
    aget v2, v1, v2

    invoke-static {v2}, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->utf8Length(I)I

    move-result v2

    add-int/2addr v3, v2

    add-int/lit8 v2, p0, 0x2

    :cond_0
    :goto_0
    if-ge v3, p1, :cond_2

    if-gtz p0, :cond_1

    if-ge v2, v0, :cond_2

    goto :goto_1

    :cond_1
    add-int/lit8 p0, p0, -0x1

    .line 178
    aget v4, v1, p0

    invoke-static {v4}, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->utf8Length(I)I

    move-result v4

    add-int/2addr v3, v4

    :goto_1
    if-ge v3, p1, :cond_0

    if-ge v2, v0, :cond_0

    .line 182
    aget v4, v1, v2

    invoke-static {v4}, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->utf8Length(I)I

    move-result v4

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 187
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    :goto_2
    if-ge v3, p0, :cond_3

    .line 189
    aget v4, v1, v3

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_3
    const/16 p0, 0x23

    .line 191
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_3
    if-ge v2, v0, :cond_4

    .line 193
    aget p0, v1, v2

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 196
    :cond_4
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catch_0
    move-exception p0

    .line 160
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static utf8Length(I)I
    .locals 1

    const/16 v0, 0x80

    if-ge p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/16 v0, 0x800

    if-ge p0, v0, :cond_1

    const/4 p0, 0x2

    return p0

    :cond_1
    const/high16 v0, 0x10000

    if-ge p0, v0, :cond_2

    const/4 p0, 0x3

    return p0

    :cond_2
    const/4 p0, 0x4

    return p0
.end method

.method private static utf8Length(Ljava/lang/String;)I
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    .line 130
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_0

    .line 131
    invoke-virtual {p0, v0}, Ljava/lang/String;->codePointAt(I)I

    move-result v2

    .line 132
    invoke-static {v2}, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->utf8Length(I)I

    move-result v3

    add-int/2addr v1, v3

    .line 133
    invoke-static {v2}, Ljava/lang/Character;->charCount(I)I

    move-result v2

    add-int/2addr v0, v2

    goto :goto_0

    :cond_0
    return v1
.end method


# virtual methods
.method public getUniqueFilenameForClass(Lcom/reandroid/dex/key/TypeKey;)Ljava/io/File;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 72
    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->getUniqueFilenameForClass(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public getUniqueFilenameForClass(Ljava/lang/String;)Ljava/io/File;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, 0x0

    .line 76
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x4c

    if-ne v3, v4, :cond_6

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x3b

    if-ne v3, v4, :cond_6

    move v3, v1

    move v4, v3

    :goto_0
    const/16 v5, 0x2f

    if-ge v3, v0, :cond_1

    .line 82
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ne v6, v5, :cond_0

    add-int/lit8 v4, v4, 0x1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 87
    :cond_1
    new-array v3, v4, [Ljava/lang/String;

    move v4, v1

    move v6, v4

    move v7, v2

    .line 90
    :goto_1
    const-string v8, "Not a valid dalvik class name: "

    if-ge v4, v0, :cond_4

    .line 91
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-ne v9, v5, :cond_3

    sub-int v9, v4, v6

    if-eqz v9, :cond_2

    add-int/lit8 v8, v7, 0x1

    .line 96
    invoke-virtual {p1, v6, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v7

    add-int/lit8 v4, v4, 0x1

    move v6, v4

    move v7, v8

    goto :goto_2

    .line 93
    :cond_2
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    :goto_2
    add-int/2addr v4, v1

    goto :goto_1

    :cond_4
    if-ge v6, v0, :cond_5

    .line 105
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p1, v6, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v7

    .line 107
    iget-object p1, p0, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->top:Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;

    invoke-direct {p0, p1, v3, v2}, Lcom/reandroid/dex/smali/SmaliFileNameFactory;->addUniqueChild(Lcom/reandroid/dex/smali/SmaliFileNameFactory$DirectoryEntry;[Ljava/lang/String;I)Ljava/io/File;

    move-result-object p0

    return-object p0

    .line 102
    :cond_5
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 77
    :cond_6
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Not a valid dalvik class name"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
