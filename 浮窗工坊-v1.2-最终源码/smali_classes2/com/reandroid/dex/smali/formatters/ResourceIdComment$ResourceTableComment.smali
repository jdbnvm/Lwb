.class public Lcom/reandroid/dex/smali/formatters/ResourceIdComment$ResourceTableComment;
.super Ljava/lang/Object;
.source "ResourceIdComment.java"

# interfaces
.implements Lcom/reandroid/dex/smali/formatters/ResourceIdComment;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/smali/formatters/ResourceIdComment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ResourceTableComment"
.end annotation


# instance fields
.field private final localeConfig:Lcom/reandroid/arsc/value/ResConfig;

.field private final mCachedComment:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final mNoComment:Ljava/lang/Object;

.field private final packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

.field private final tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 1

    .line 65
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/smali/formatters/ResourceIdComment$ResourceTableComment;-><init>(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/util/Locale;)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/util/Locale;)V
    .locals 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Lcom/reandroid/dex/smali/formatters/ResourceIdComment$ResourceTableComment;->packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

    .line 53
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/dex/smali/formatters/ResourceIdComment$ResourceTableComment;->tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    if-nez p2, :cond_0

    .line 55
    new-instance p2, Ljava/util/Locale;

    const-string p1, "en"

    invoke-direct {p2, p1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    .line 57
    :cond_0
    new-instance p1, Lcom/reandroid/arsc/value/ResConfig;

    invoke-direct {p1}, Lcom/reandroid/arsc/value/ResConfig;-><init>()V

    .line 58
    invoke-virtual {p2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/value/ResConfig;->setLanguage(Ljava/lang/String;)V

    .line 59
    invoke-virtual {p2}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/reandroid/arsc/value/ResConfig;->setRegion(Ljava/lang/String;)V

    .line 60
    iput-object p1, p0, Lcom/reandroid/dex/smali/formatters/ResourceIdComment$ResourceTableComment;->localeConfig:Lcom/reandroid/arsc/value/ResConfig;

    .line 61
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/smali/formatters/ResourceIdComment$ResourceTableComment;->mCachedComment:Ljava/util/Map;

    .line 62
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/smali/formatters/ResourceIdComment$ResourceTableComment;->mNoComment:Ljava/lang/Object;

    return-void
.end method

.method private buildComment(I)Ljava/lang/String;
    .locals 3

    .line 98
    iget-object v0, p0, Lcom/reandroid/dex/smali/formatters/ResourceIdComment$ResourceTableComment;->tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 99
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->isDeclared()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 102
    iget-object v0, p0, Lcom/reandroid/dex/smali/formatters/ResourceIdComment$ResourceTableComment;->packageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    .line 103
    invoke-virtual {p1, v0, v1}, Lcom/reandroid/arsc/model/ResourceEntry;->buildReference(Lcom/reandroid/arsc/chunk/PackageBlock;Lcom/reandroid/arsc/value/ValueType;)Ljava/lang/String;

    move-result-object v0

    .line 105
    iget-object v1, p0, Lcom/reandroid/dex/smali/formatters/ResourceIdComment$ResourceTableComment;->tableBlock:Lcom/reandroid/arsc/chunk/TableBlock;

    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/model/ResourceEntry;->isContext(Lcom/reandroid/arsc/base/Block;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 108
    const-string v1, "id"

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceEntry;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 111
    iget-object p0, p0, Lcom/reandroid/dex/smali/formatters/ResourceIdComment$ResourceTableComment;->localeConfig:Lcom/reandroid/arsc/value/ResConfig;

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/model/ResourceEntry;->getMatchingOrAny(Lcom/reandroid/arsc/value/ResConfig;)Lcom/reandroid/arsc/value/Entry;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getResValue()Lcom/reandroid/arsc/value/ResValue;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 119
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResValue;->decodeValue()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    :cond_0
    return-object v0

    .line 123
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v1, 0x64

    if-le p1, v1, :cond_2

    .line 124
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " ..."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 126
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\'"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method private declared-synchronized getComment(I)Ljava/lang/String;
    .locals 4

    monitor-enter p0

    .line 79
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 80
    iget-object v1, p0, Lcom/reandroid/dex/smali/formatters/ResourceIdComment$ResourceTableComment;->mCachedComment:Ljava/util/Map;

    .line 81
    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 82
    iget-object v3, p0, Lcom/reandroid/dex/smali/formatters/ResourceIdComment$ResourceTableComment;->mNoComment:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v2, v3, :cond_0

    .line 83
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    if-eqz v2, :cond_1

    .line 86
    :try_start_1
    check-cast v2, Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v2

    .line 88
    :cond_1
    :try_start_2
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/formatters/ResourceIdComment$ResourceTableComment;->buildComment(I)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_2

    .line 90
    iget-object v2, p0, Lcom/reandroid/dex/smali/formatters/ResourceIdComment$ResourceTableComment;->mNoComment:Ljava/lang/Object;

    goto :goto_0

    :cond_2
    move-object v2, p1

    .line 94
    :goto_0
    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 95
    monitor-exit p0

    return-object p1

    :goto_1
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1

    :catchall_0
    move-exception p1

    goto :goto_1
.end method


# virtual methods
.method public writeComment(Lcom/reandroid/dex/smali/SmaliWriter;I)V
    .locals 1

    .line 70
    invoke-static {p2}, Lcom/reandroid/arsc/chunk/PackageBlock;->isResourceId(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 73
    invoke-direct {p0, p2}, Lcom/reandroid/dex/smali/formatters/ResourceIdComment$ResourceTableComment;->getComment(I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 75
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendComment(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
