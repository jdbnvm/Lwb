.class public Lcom/reandroid/apkeditor/smali/ResourceComment;
.super Lorg/jf/baksmali/CommentProvider;
.source "ResourceComment.java"


# instance fields
.field private final mCommentCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

.field private final tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/chunk/TableBlock;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lorg/jf/baksmali/CommentProvider;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/reandroid/apkeditor/smali/ResourceComment;->tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    .line 37
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->pickOne()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/apkeditor/smali/ResourceComment;->packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 38
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/reandroid/apkeditor/smali/ResourceComment;->mCommentCache:Ljava/util/Map;

    return-void
.end method

.method private buildComment(I)Ljava/lang/String;
    .locals 4

    .line 59
    iget-object v0, p0, Lcom/reandroid/apkeditor/smali/ResourceComment;->tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 60
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->isDeclared()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 64
    iget-object v0, p0, Lcom/reandroid/apkeditor/smali/ResourceComment;->packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    .line 65
    invoke-virtual {p1, v0, v1}, Lcom/reandroid/arsc/model/ResourceEntry;->buildReference(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/value/ValueType;)Ljava/lang/String;

    move-result-object v0

    .line 67
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v1

    iget-object v2, p0, Lcom/reandroid/apkeditor/smali/ResourceComment;->tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    if-ne v1, v2, :cond_2

    .line 70
    const-string v1, "id"

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 74
    const-string v1, "-en"

    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/model/ResourceEntry;->get(Ljava/lang/String;)Lcom/reandroid/arsc/value/Entry;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 75
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/Entry;->isScalar()Z

    move-result v2

    if-nez v2, :cond_1

    .line 76
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->get()Lcom/reandroid/arsc/value/Entry;

    move-result-object v1

    :cond_1
    if-eqz v1, :cond_2

    .line 81
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 85
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResValue;->decodeValue()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_3

    :cond_2
    return-object v0

    .line 89
    :cond_3
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x64

    if-le v1, v2, :cond_4

    .line 90
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " ..."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 92
    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/smali/ResourceComment;->escapeNewLines(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\'"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    const/4 p0, 0x0

    return-object p0
.end method

.method private escapeNewLines(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 96
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p0, :cond_6

    .line 98
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0xa

    if-ne v3, v4, :cond_0

    const/16 v4, 0x6e

    goto :goto_1

    :cond_0
    const/16 v4, 0xd

    if-ne v3, v4, :cond_1

    const/16 v4, 0x72

    goto :goto_1

    :cond_1
    const/16 v4, 0x9

    if-ne v3, v4, :cond_2

    const/16 v4, 0x74

    goto :goto_1

    :cond_2
    move v4, v3

    :goto_1
    if-eq v4, v3, :cond_4

    if-nez v0, :cond_3

    .line 109
    new-instance v0, Ljava/lang/StringBuilder;

    add-int/lit8 v3, p0, 0x2

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 110
    invoke-virtual {v0, p1, v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    :cond_3
    const/16 v3, 0x5c

    .line 112
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 113
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_4
    if-eqz v0, :cond_5

    .line 115
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_5
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_6
    if-eqz v0, :cond_7

    .line 119
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7
    return-object p1
.end method


# virtual methods
.method public getComment(I)Ljava/lang/String;
    .locals 2

    .line 43
    invoke-static {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->isResourceId(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 46
    :cond_0
    monitor-enter p0

    .line 47
    :try_start_0
    iget-object v0, p0, Lcom/reandroid/apkeditor/smali/ResourceComment;->mCommentCache:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 49
    monitor-exit p0

    return-object v0

    .line 51
    :cond_1
    invoke-direct {p0, p1}, Lcom/reandroid/apkeditor/smali/ResourceComment;->buildComment(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 53
    iget-object v1, p0, Lcom/reandroid/apkeditor/smali/ResourceComment;->mCommentCache:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    :cond_2
    monitor-exit p0

    return-object v0

    .line 56
    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :catchall_0
    move-exception p1

    goto :goto_0
.end method
