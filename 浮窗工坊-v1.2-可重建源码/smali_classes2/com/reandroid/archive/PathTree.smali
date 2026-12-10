.class public Lcom/reandroid/archive/PathTree;
.super Ljava/lang/Object;
.source "PathTree.java"

# interfaces
.implements Ljava/lang/Comparable;
.implements Ljava/lang/Iterable;
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/archive/PathTree<",
        "*>;>;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/archive/PathTree<",
        "TT;>;>;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;"
    }
.end annotation


# static fields
.field public static final NAME_elements:Ljava/lang/String; = "elements"

.field public static final NAME_path:Ljava/lang/String; = "path"


# instance fields
.field private final elementsMap:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/reandroid/archive/PathTree<",
            "TT;>;>;"
        }
    .end annotation
.end field

.field private item:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private name:Ljava/lang/String;

.field private parent:Lcom/reandroid/archive/PathTree;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/archive/PathTree<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/reandroid/archive/PathTree;->item:Ljava/lang/Object;

    .line 38
    iput-object p2, p0, Lcom/reandroid/archive/PathTree;->name:Ljava/lang/String;

    .line 39
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lcom/reandroid/archive/PathTree;->elementsMap:Ljava/util/LinkedHashMap;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 42
    invoke-direct {p0, v0, p1}, Lcom/reandroid/archive/PathTree;-><init>(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method private static getName(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 323
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    return-object p0

    :cond_0
    add-int/lit8 v0, v0, -0x1

    .line 329
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/16 v4, 0x2f

    if-ne v1, v4, :cond_1

    .line 330
    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    move v3, v2

    .line 333
    :cond_1
    invoke-virtual {p0, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-ltz v0, :cond_2

    add-int/2addr v0, v2

    .line 336
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_2
    if-eqz v3, :cond_3

    .line 339
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_3
    return-object p0
.end method

.method private getParentElements()[Lcom/reandroid/archive/PathTree;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[",
            "Lcom/reandroid/archive/PathTree<",
            "*>;"
        }
    .end annotation

    .line 223
    invoke-virtual {p0}, Lcom/reandroid/archive/PathTree;->getDepth()I

    move-result v0

    .line 224
    new-array v1, v0, [Lcom/reandroid/archive/PathTree;

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-eqz p0, :cond_0

    .line 227
    invoke-virtual {p0}, Lcom/reandroid/archive/PathTree;->isRoot()Z

    move-result v2

    if-nez v2, :cond_0

    .line 228
    aput-object p0, v1, v0

    add-int/lit8 v0, v0, -0x1

    .line 230
    invoke-virtual {p0}, Lcom/reandroid/archive/PathTree;->getParent()Lcom/reandroid/archive/PathTree;

    move-result-object p0

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method static synthetic lambda$getFiles$0(Lcom/reandroid/archive/PathTree;)Ljava/util/Iterator;
    .locals 1

    .line 104
    invoke-virtual {p0}, Lcom/reandroid/archive/PathTree;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 105
    invoke-static {p0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    .line 107
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/archive/PathTree;->getFiles()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public static newRoot()Lcom/reandroid/archive/PathTree;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">()",
            "Lcom/reandroid/archive/PathTree<",
            "TT1;>;"
        }
    .end annotation

    .line 310
    new-instance v0, Lcom/reandroid/archive/PathTree;

    const-string v1, "/"

    invoke-direct {v0, v1}, Lcom/reandroid/archive/PathTree;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private setItemNonNull(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 189
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/PathTree;->setItem(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public static sortPaths(Ljava/util/Iterator;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 314
    invoke-static {}, Lcom/reandroid/archive/PathTree;->newRoot()Lcom/reandroid/archive/PathTree;

    move-result-object v0

    .line 315
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 316
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 317
    invoke-virtual {v0, v1, v1}, Lcom/reandroid/archive/PathTree;->add(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/archive/PathTree;

    goto :goto_0

    .line 319
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/archive/PathTree;->sort()V

    .line 320
    invoke-virtual {v0}, Lcom/reandroid/archive/PathTree;->getFileItems()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public add(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/archive/PathTree;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "TT;)",
            "Lcom/reandroid/archive/PathTree<",
            "TT;>;"
        }
    .end annotation

    const/16 v0, 0x2f

    .line 155
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_1

    add-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    .line 158
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 159
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 160
    invoke-virtual {p0, v1}, Lcom/reandroid/archive/PathTree;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/archive/PathTree;

    move-result-object p0

    .line 161
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    .line 162
    invoke-direct {p0, p2}, Lcom/reandroid/archive/PathTree;->setItemNonNull(Ljava/lang/Object;)V

    return-object p0

    .line 165
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/archive/PathTree;->add(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/archive/PathTree;

    move-result-object p0

    return-object p0

    .line 166
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2

    .line 167
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/PathTree;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/archive/PathTree;

    move-result-object p0

    .line 168
    invoke-virtual {p0, p2}, Lcom/reandroid/archive/PathTree;->setItem(Ljava/lang/Object;)V

    :cond_2
    return-object p0
.end method

.method public add(Lcom/reandroid/archive/PathTree;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/archive/PathTree<",
            "TT;>;)Z"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 177
    :cond_0
    invoke-virtual {p1, p0}, Lcom/reandroid/archive/PathTree;->setParent(Lcom/reandroid/archive/PathTree;)V

    .line 178
    iget-object p0, p0, Lcom/reandroid/archive/PathTree;->elementsMap:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Lcom/reandroid/archive/PathTree;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0
.end method

.method public compareTo(Lcom/reandroid/archive/PathTree;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/archive/PathTree<",
            "*>;)I"
        }
    .end annotation

    .line 245
    invoke-virtual {p0}, Lcom/reandroid/archive/PathTree;->isDirectory()Z

    move-result v0

    .line 246
    invoke-virtual {p1}, Lcom/reandroid/archive/PathTree;->isDirectory()Z

    move-result v1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1

    .line 247
    invoke-virtual {p0}, Lcom/reandroid/archive/PathTree;->getName()Ljava/lang/String;

    move-result-object p0

    .line 248
    invoke-virtual {p1}, Lcom/reandroid/archive/PathTree;->getName()Ljava/lang/String;

    move-result-object p1

    if-eqz v0, :cond_0

    .line 250
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v2

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 251
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 253
    :cond_0
    invoke-static {p0}, Lcom/reandroid/utils/StringsUtil;->toLowercase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 254
    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->toLowercase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 255
    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_1
    if-eqz v0, :cond_2

    const/4 p0, -0x1

    return p0

    :cond_2
    return v2
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 30
    check-cast p1, Lcom/reandroid/archive/PathTree;

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/PathTree;->compareTo(Lcom/reandroid/archive/PathTree;)I

    move-result p0

    return p0
.end method

.method public contains(Ljava/lang/String;)Z
    .locals 0

    .line 119
    iget-object p0, p0, Lcom/reandroid/archive/PathTree;->elementsMap:Ljava/util/LinkedHashMap;

    invoke-virtual {p0, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public copy()Lcom/reandroid/archive/PathTree;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/archive/PathTree<",
            "TT;>;"
        }
    .end annotation

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/archive/PathTree;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/PathTree;->copy(Ljava/lang/String;)Lcom/reandroid/archive/PathTree;

    move-result-object p0

    return-object p0
.end method

.method public copy(Ljava/lang/String;)Lcom/reandroid/archive/PathTree;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcom/reandroid/archive/PathTree<",
            "TT;>;"
        }
    .end annotation

    .line 49
    new-instance v0, Lcom/reandroid/archive/PathTree;

    invoke-virtual {p0}, Lcom/reandroid/archive/PathTree;->getItem()Ljava/lang/Object;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/reandroid/archive/PathTree;-><init>(Ljava/lang/Object;Ljava/lang/String;)V

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/archive/PathTree;->getItem()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/reandroid/archive/PathTree;->setItem(Ljava/lang/Object;)V

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/archive/PathTree;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/reandroid/archive/PathTree;

    .line 52
    invoke-virtual {p1}, Lcom/reandroid/archive/PathTree;->copy()Lcom/reandroid/archive/PathTree;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/reandroid/archive/PathTree;->add(Lcom/reandroid/archive/PathTree;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 292
    :cond_0
    instance-of v0, p1, Lcom/reandroid/archive/PathTree;

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 295
    :cond_1
    check-cast p1, Lcom/reandroid/archive/PathTree;

    .line 296
    invoke-virtual {p0}, Lcom/reandroid/archive/PathTree;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/archive/PathTree;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public find(Ljava/lang/String;)Lcom/reandroid/archive/PathTree;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcom/reandroid/archive/PathTree<",
            "TT;>;"
        }
    .end annotation

    .line 136
    invoke-virtual {p0}, Lcom/reandroid/archive/PathTree;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    const/16 v0, 0x2f

    .line 139
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_2

    add-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    .line 142
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 143
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 144
    invoke-virtual {p0, v1}, Lcom/reandroid/archive/PathTree;->get(Ljava/lang/String;)Lcom/reandroid/archive/PathTree;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 145
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_1

    .line 146
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/PathTree;->find(Ljava/lang/String;)Lcom/reandroid/archive/PathTree;

    move-result-object p0

    :cond_1
    return-object p0

    .line 149
    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_3

    .line 150
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/PathTree;->get(Ljava/lang/String;)Lcom/reandroid/archive/PathTree;

    move-result-object p0

    return-object p0

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 30
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/PathTree;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 5

    .line 261
    const-string v0, "elements"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 265
    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 267
    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONArray;->getJSONObject(I)Lcom/reandroid/json/JSONObject;

    move-result-object v2

    .line 268
    const-string v3, "path"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 269
    invoke-static {v3}, Lcom/reandroid/archive/PathTree;->getName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 270
    invoke-virtual {p0, v3}, Lcom/reandroid/archive/PathTree;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/archive/PathTree;

    move-result-object v3

    .line 271
    invoke-virtual {v3, v2}, Lcom/reandroid/archive/PathTree;->fromJson(Lcom/reandroid/json/JSONObject;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public get(Ljava/lang/String;)Lcom/reandroid/archive/PathTree;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcom/reandroid/archive/PathTree<",
            "TT;>;"
        }
    .end annotation

    .line 133
    iget-object p0, p0, Lcom/reandroid/archive/PathTree;->elementsMap:Ljava/util/LinkedHashMap;

    invoke-virtual {p0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/archive/PathTree;

    return-object p0
.end method

.method public getDepth()I
    .locals 2

    const/4 v0, 0x0

    :goto_0
    if-eqz p0, :cond_0

    .line 216
    invoke-virtual {p0}, Lcom/reandroid/archive/PathTree;->isRoot()Z

    move-result v1

    if-nez v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 218
    invoke-virtual {p0}, Lcom/reandroid/archive/PathTree;->getParent()Lcom/reandroid/archive/PathTree;

    move-result-object p0

    goto :goto_0

    :cond_0
    return v0
.end method

.method public getFileItems()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 112
    invoke-virtual {p0}, Lcom/reandroid/archive/PathTree;->getFiles()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/archive/PathTree$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/archive/PathTree$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getFiles()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/archive/PathTree<",
            "TT;>;>;"
        }
    .end annotation

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/archive/PathTree;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/archive/PathTree$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/archive/PathTree$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    .line 109
    new-instance v0, Lcom/reandroid/utils/collection/MergingIterator;

    invoke-direct {v0, p0}, Lcom/reandroid/utils/collection/MergingIterator;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method public getItem()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 182
    iget-object p0, p0, Lcom/reandroid/archive/PathTree;->item:Ljava/lang/Object;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 202
    iget-object p0, p0, Lcom/reandroid/archive/PathTree;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getOrCreate(Ljava/lang/String;)Lcom/reandroid/archive/PathTree;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcom/reandroid/archive/PathTree<",
            "TT;>;"
        }
    .end annotation

    .line 125
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/PathTree;->get(Ljava/lang/String;)Lcom/reandroid/archive/PathTree;

    move-result-object v0

    if-nez v0, :cond_0

    .line 127
    new-instance v0, Lcom/reandroid/archive/PathTree;

    invoke-direct {v0, p1}, Lcom/reandroid/archive/PathTree;-><init>(Ljava/lang/String;)V

    .line 128
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/PathTree;->add(Lcom/reandroid/archive/PathTree;)Z

    :cond_0
    return-object v0
.end method

.method public getParent()Lcom/reandroid/archive/PathTree;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/archive/PathTree<",
            "TT;>;"
        }
    .end annotation

    .line 205
    iget-object p0, p0, Lcom/reandroid/archive/PathTree;->parent:Lcom/reandroid/archive/PathTree;

    return-object p0
.end method

.method public getPath()Ljava/lang/String;
    .locals 3

    .line 235
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 236
    invoke-direct {p0}, Lcom/reandroid/archive/PathTree;->getParentElements()[Lcom/reandroid/archive/PathTree;

    move-result-object p0

    const/4 v1, 0x0

    .line 237
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    .line 238
    aget-object v2, p0, v1

    invoke-virtual {v2}, Lcom/reandroid/archive/PathTree;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 240
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 301
    invoke-virtual {p0}, Lcom/reandroid/archive/PathTree;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    return p0
.end method

.method public isDirectory()Z
    .locals 1

    .line 193
    invoke-virtual {p0}, Lcom/reandroid/archive/PathTree;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isFile()Z
    .locals 0

    .line 196
    invoke-virtual {p0}, Lcom/reandroid/archive/PathTree;->isDirectory()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public isRoot()Z
    .locals 1

    .line 199
    invoke-virtual {p0}, Lcom/reandroid/archive/PathTree;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/archive/PathTree;->getParent()Lcom/reandroid/archive/PathTree;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/archive/PathTree<",
            "TT;>;>;"
        }
    .end annotation

    .line 99
    iget-object p0, p0, Lcom/reandroid/archive/PathTree;->elementsMap:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public remove(Ljava/lang/String;)Lcom/reandroid/archive/PathTree;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcom/reandroid/archive/PathTree<",
            "TT;>;"
        }
    .end annotation

    .line 122
    iget-object p0, p0, Lcom/reandroid/archive/PathTree;->elementsMap:Ljava/util/LinkedHashMap;

    invoke-virtual {p0, p1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/archive/PathTree;

    return-object p0
.end method

.method public setItem(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 185
    iput-object p1, p0, Lcom/reandroid/archive/PathTree;->item:Ljava/lang/Object;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 3

    .line 57
    iget-object v0, p0, Lcom/reandroid/archive/PathTree;->name:Ljava/lang/String;

    .line 58
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 61
    iput-object p1, p0, Lcom/reandroid/archive/PathTree;->name:Ljava/lang/String;

    .line 62
    iget-object v1, p0, Lcom/reandroid/archive/PathTree;->parent:Lcom/reandroid/archive/PathTree;

    if-eqz v1, :cond_0

    .line 64
    iget-object v2, v1, Lcom/reandroid/archive/PathTree;->elementsMap:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, v0}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    iget-object v0, v1, Lcom/reandroid/archive/PathTree;->elementsMap:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1, p0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public setParent(Lcom/reandroid/archive/PathTree;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/archive/PathTree<",
            "TT;>;)V"
        }
    .end annotation

    if-eq p1, p0, :cond_0

    .line 209
    iput-object p1, p0, Lcom/reandroid/archive/PathTree;->parent:Lcom/reandroid/archive/PathTree;

    :cond_0
    return-void
.end method

.method public size()I
    .locals 0

    .line 116
    iget-object p0, p0, Lcom/reandroid/archive/PathTree;->elementsMap:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->size()I

    move-result p0

    return p0
.end method

.method public sort()V
    .locals 1

    const/4 v0, 0x1

    .line 70
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/PathTree;->sort(Z)V

    return-void
.end method

.method public sort(Ljava/util/Comparator;Z)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-",
            "Lcom/reandroid/archive/PathTree<",
            "*>;>;Z)V"
        }
    .end annotation

    .line 77
    iget-object p0, p0, Lcom/reandroid/archive/PathTree;->elementsMap:Ljava/util/LinkedHashMap;

    .line 78
    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    if-eqz v0, :cond_1

    .line 81
    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Lcom/reandroid/archive/PathTree;

    invoke-interface {v0, v2}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/archive/PathTree;

    .line 82
    invoke-static {v0, p1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 83
    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->clear()V

    .line 84
    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v0, v3

    .line 85
    invoke-virtual {v4}, Lcom/reandroid/archive/PathTree;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 90
    array-length p0, v0

    :goto_1
    if-ge v1, p0, :cond_1

    aget-object p2, v0, v1

    const/4 v2, 0x1

    .line 91
    invoke-virtual {p2, p1, v2}, Lcom/reandroid/archive/PathTree;->sort(Ljava/util/Comparator;Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method public sort(Z)V
    .locals 1

    .line 73
    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/archive/PathTree;->sort(Ljava/util/Comparator;Z)V

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 30
    invoke-virtual {p0}, Lcom/reandroid/archive/PathTree;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 276
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 277
    const-string v1, "path"

    invoke-virtual {p0}, Lcom/reandroid/archive/PathTree;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 278
    new-instance v1, Lcom/reandroid/json/JSONArray;

    invoke-direct {v1}, Lcom/reandroid/json/JSONArray;-><init>()V

    .line 279
    invoke-virtual {p0}, Lcom/reandroid/archive/PathTree;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/archive/PathTree;

    .line 280
    invoke-virtual {v2}, Lcom/reandroid/archive/PathTree;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    goto :goto_0

    .line 282
    :cond_0
    invoke-virtual {v1}, Lcom/reandroid/json/JSONArray;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_1

    .line 283
    const-string p0, "elements"

    invoke-virtual {v0, p0, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    :cond_1
    return-object v0
.end method

.method public toList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/archive/PathTree<",
            "TT;>;>;"
        }
    .end annotation

    .line 95
    iget-object p0, p0, Lcom/reandroid/archive/PathTree;->elementsMap:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->of(Ljava/lang/Iterable;)Lcom/reandroid/utils/collection/ArrayCollection;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 306
    invoke-virtual {p0}, Lcom/reandroid/archive/PathTree;->getPath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
