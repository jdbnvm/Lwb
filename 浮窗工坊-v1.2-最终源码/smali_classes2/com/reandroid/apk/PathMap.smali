.class public Lcom/reandroid/apk/PathMap;
.super Ljava/lang/Object;
.source "PathMap.java"

# interfaces
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONArray;",
        ">;"
    }
.end annotation


# static fields
.field public static final JSON_FILE:Ljava/lang/String; = "path-map.json"

.field public static final NAME_alias:Ljava/lang/String; = "alias"

.field public static final NAME_name:Ljava/lang/String; = "name"


# instance fields
.field private final mAliasNameMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mLock:Ljava/lang/Object;

.field private final mNameAliasMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/reandroid/apk/PathMap;->mLock:Ljava/lang/Object;

    .line 33
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/reandroid/apk/PathMap;->mNameAliasMap:Ljava/util/Map;

    .line 34
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/reandroid/apk/PathMap;->mAliasNameMap:Ljava/util/Map;

    return-void
.end method

.method private add(Lcom/reandroid/json/JSONObject;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 141
    :cond_0
    const-string v0, "name"

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "alias"

    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/apk/PathMap;->add(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private restore([Lcom/reandroid/archive/InputSource;)V
    .locals 3

    .line 60
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 61
    invoke-virtual {p0, v2}, Lcom/reandroid/apk/PathMap;->restore(Lcom/reandroid/archive/InputSource;)Ljava/lang/String;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public add(Lcom/reandroid/archive/InputSource;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 120
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/apk/PathMap;->add(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public add(Lcom/reandroid/archive/ZipEntryMap;)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    .line 106
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/archive/ZipEntryMap;->toArray()[Lcom/reandroid/archive/InputSource;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/PathMap;->add([Lcom/reandroid/archive/InputSource;)V

    return-void
.end method

.method public add(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 126
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 129
    iget-object v0, p0, Lcom/reandroid/apk/PathMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 130
    :try_start_0
    iget-object v1, p0, Lcom/reandroid/apk/PathMap;->mNameAliasMap:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    iget-object v1, p0, Lcom/reandroid/apk/PathMap;->mNameAliasMap:Ljava/util/Map;

    invoke-interface {v1, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    iget-object v1, p0, Lcom/reandroid/apk/PathMap;->mAliasNameMap:Ljava/util/Map;

    invoke-interface {v1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    iget-object p0, p0, Lcom/reandroid/apk/PathMap;->mAliasNameMap:Ljava/util/Map;

    invoke-interface {p0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    monitor-exit v0

    return-void

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0

    :cond_0
    return-void
.end method

.method public add([Lcom/reandroid/archive/InputSource;)V
    .locals 3

    if-eqz p1, :cond_0

    .line 112
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 113
    invoke-virtual {p0, v2}, Lcom/reandroid/apk/PathMap;->add(Lcom/reandroid/archive/InputSource;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public clear()V
    .locals 2

    .line 97
    iget-object v0, p0, Lcom/reandroid/apk/PathMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 98
    :try_start_0
    iget-object v1, p0, Lcom/reandroid/apk/PathMap;->mNameAliasMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 99
    iget-object p0, p0, Lcom/reandroid/apk/PathMap;->mAliasNameMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    .line 100
    monitor-exit v0

    return-void

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public fromJson(Lcom/reandroid/json/JSONArray;)V
    .locals 3

    .line 160
    invoke-virtual {p0}, Lcom/reandroid/apk/PathMap;->clear()V

    if-eqz p1, :cond_0

    .line 164
    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 166
    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONArray;->optJSONObject(I)Lcom/reandroid/json/JSONObject;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/reandroid/apk/PathMap;->add(Lcom/reandroid/json/JSONObject;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 27
    check-cast p1, Lcom/reandroid/json/JSONArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/apk/PathMap;->fromJson(Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public getAlias(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/reandroid/apk/PathMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 83
    :try_start_0
    iget-object p0, p0, Lcom/reandroid/apk/PathMap;->mNameAliasMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    monitor-exit v0

    return-object p0

    .line 84
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public getName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/reandroid/apk/PathMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 88
    :try_start_0
    iget-object p0, p0, Lcom/reandroid/apk/PathMap;->mAliasNameMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    monitor-exit v0

    return-object p0

    .line 89
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public restore(Lcom/reandroid/archive/InputSource;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 68
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getName()Ljava/lang/String;

    move-result-object v1

    .line 69
    invoke-virtual {p0, v1}, Lcom/reandroid/apk/PathMap;->getName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    .line 71
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object v1

    .line 72
    invoke-virtual {p0, v1}, Lcom/reandroid/apk/PathMap;->getName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_1
    if-eqz v1, :cond_2

    .line 74
    invoke-virtual {p1}, Lcom/reandroid/archive/InputSource;->getAlias()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    .line 77
    invoke-virtual {p1, v1}, Lcom/reandroid/archive/InputSource;->setAlias(Ljava/lang/String;)V

    return-object v1

    :cond_2
    return-object v0
.end method

.method public restore(Lcom/reandroid/apk/ApkModule;)V
    .locals 1

    .line 38
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getLoadedTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 39
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->listResFiles()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apk/PathMap;->restoreResFile(Ljava/util/Collection;)V

    .line 41
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/apk/ApkModule;->getInputSources()[Lcom/reandroid/archive/InputSource;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/apk/PathMap;->restore([Lcom/reandroid/archive/InputSource;)V

    return-void
.end method

.method public restoreResFile(Lcom/reandroid/apk/ResFile;)V
    .locals 1

    .line 52
    invoke-virtual {p1}, Lcom/reandroid/apk/ResFile;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object v0

    .line 53
    invoke-virtual {p0, v0}, Lcom/reandroid/apk/PathMap;->restore(Lcom/reandroid/archive/InputSource;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    .line 57
    :cond_0
    invoke-virtual {p1, p0}, Lcom/reandroid/apk/ResFile;->setFilePath(Ljava/lang/String;)V

    return-void
.end method

.method public restoreResFile(Ljava/util/Collection;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/reandroid/apk/ResFile;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 47
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/apk/ResFile;

    .line 48
    invoke-virtual {p0, v0}, Lcom/reandroid/apk/PathMap;->restoreResFile(Lcom/reandroid/apk/ResFile;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public size()I
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/reandroid/apk/PathMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 93
    :try_start_0
    iget-object p0, p0, Lcom/reandroid/apk/PathMap;->mNameAliasMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    monitor-exit v0

    return p0

    .line 94
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0
.end method

.method public toJson()Lcom/reandroid/json/JSONArray;
    .locals 5

    .line 146
    new-instance v0, Lcom/reandroid/json/JSONArray;

    invoke-direct {v0}, Lcom/reandroid/json/JSONArray;-><init>()V

    .line 147
    iget-object p0, p0, Lcom/reandroid/apk/PathMap;->mNameAliasMap:Ljava/util/Map;

    .line 148
    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/archive/PathTree;->sortPaths(Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object v1

    .line 149
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 150
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 151
    new-instance v3, Lcom/reandroid/json/JSONObject;

    invoke-direct {v3}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 152
    const-string v4, "name"

    invoke-virtual {v3, v4, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 153
    const-string v4, "alias"

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v4, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 154
    invoke-virtual {v0, v3}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/apk/PathMap;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 171
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PathMap size="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/apk/PathMap;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
