.class public Lcom/reandroid/dex/model/DexFileInfo;
.super Ljava/lang/Object;
.source "DexFileInfo.java"

# interfaces
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;"
    }
.end annotation


# static fields
.field public static final FILE_NAME:Ljava/lang/String;

.field public static final NAME_layouts:Ljava/lang/String;

.field public static final NAME_markers:Ljava/lang/String;

.field public static final NAME_version:Ljava/lang/String;


# instance fields
.field private final layoutList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/reandroid/dex/model/DexFileInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final markerList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private version:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 178
    const-string v0, "dex-file.json"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/model/DexFileInfo;->FILE_NAME:Ljava/lang/String;

    .line 180
    const-string v0, "layouts"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/model/DexFileInfo;->NAME_layouts:Ljava/lang/String;

    .line 181
    const-string v0, "markers"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/model/DexFileInfo;->NAME_markers:Ljava/lang/String;

    .line 182
    const-string v0, "version"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/model/DexFileInfo;->NAME_version:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x23

    .line 38
    iput v0, p0, Lcom/reandroid/dex/model/DexFileInfo;->version:I

    .line 39
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/model/DexFileInfo;->markerList:Ljava/util/List;

    .line 40
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/model/DexFileInfo;->layoutList:Ljava/util/List;

    return-void
.end method

.method public static convert(Lcom/reandroid/json/JSONObject;)Lcom/reandroid/dex/model/DexFileInfo;
    .locals 1

    .line 173
    new-instance v0, Lcom/reandroid/dex/model/DexFileInfo;

    invoke-direct {v0}, Lcom/reandroid/dex/model/DexFileInfo;-><init>()V

    .line 174
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/model/DexFileInfo;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-object v0
.end method

.method public static fromDex(Lcom/reandroid/dex/model/DexFile;)Lcom/reandroid/dex/model/DexFileInfo;
    .locals 4

    .line 145
    new-instance v0, Lcom/reandroid/dex/model/DexFileInfo;

    invoke-direct {v0}, Lcom/reandroid/dex/model/DexFileInfo;-><init>()V

    .line 146
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getVersion()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/model/DexFileInfo;->setVersion(I)V

    .line 147
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->isMultiLayout()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 150
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/model/DexFile;->getLayout(I)Lcom/reandroid/dex/model/DexLayout;

    move-result-object v3

    invoke-static {v3}, Lcom/reandroid/dex/model/DexFileInfo;->fromDex(Lcom/reandroid/dex/model/DexLayout;)Lcom/reandroid/dex/model/DexFileInfo;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/reandroid/dex/model/DexFileInfo;->addLayout(Lcom/reandroid/dex/model/DexFileInfo;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 153
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getMarkers()Ljava/util/Iterator;

    move-result-object p0

    .line 154
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 155
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/sections/Marker;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/model/DexFileInfo;->addMarker(Lcom/reandroid/dex/sections/Marker;)V

    goto :goto_1

    :cond_1
    return-object v0
.end method

.method public static fromDex(Lcom/reandroid/dex/model/DexLayout;)Lcom/reandroid/dex/model/DexFileInfo;
    .locals 2

    .line 161
    new-instance v0, Lcom/reandroid/dex/model/DexFileInfo;

    invoke-direct {v0}, Lcom/reandroid/dex/model/DexFileInfo;-><init>()V

    .line 162
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getVersion()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/model/DexFileInfo;->setVersion(I)V

    .line 163
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getMarkers()Ljava/util/Iterator;

    move-result-object p0

    .line 164
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 165
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/sections/Marker;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/model/DexFileInfo;->addMarker(Lcom/reandroid/dex/sections/Marker;)V

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static readJson(Ljava/io/File;)Lcom/reandroid/dex/model/DexFileInfo;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 170
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0, p0}, Lcom/reandroid/json/JSONObject;-><init>(Ljava/io/File;)V

    invoke-static {v0}, Lcom/reandroid/dex/model/DexFileInfo;->convert(Lcom/reandroid/json/JSONObject;)Lcom/reandroid/dex/model/DexFileInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public addLayout(Lcom/reandroid/dex/model/DexFileInfo;)V
    .locals 0

    if-eqz p1, :cond_0

    if-eq p1, p0, :cond_0

    .line 61
    iget-object p0, p0, Lcom/reandroid/dex/model/DexFileInfo;->layoutList:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public addMarker(Lcom/reandroid/dex/sections/Marker;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 51
    invoke-virtual {p1}, Lcom/reandroid/dex/sections/Marker;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexFileInfo;->addMarker(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public addMarker(Ljava/lang/String;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 56
    iget-object p0, p0, Lcom/reandroid/dex/model/DexFileInfo;->markerList:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public applyTo(Lcom/reandroid/dex/model/DexFile;)V
    .locals 4

    .line 119
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileInfo;->getLayoutList()Ljava/util/List;

    move-result-object v0

    .line 120
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 121
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getOrCreateFirst()Lcom/reandroid/dex/model/DexLayout;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexFileInfo;->applyTo(Lcom/reandroid/dex/model/DexLayout;)V

    return-void

    .line 124
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p0, :cond_1

    .line 126
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/model/DexFile;->getOrCreateAt(I)Lcom/reandroid/dex/model/DexLayout;

    move-result-object v2

    .line 127
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/model/DexFileInfo;

    .line 128
    invoke-virtual {v3, v2}, Lcom/reandroid/dex/model/DexFileInfo;->applyTo(Lcom/reandroid/dex/model/DexLayout;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public applyTo(Lcom/reandroid/dex/model/DexLayout;)V
    .locals 1

    .line 132
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileInfo;->getVersion()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/model/DexLayout;->setVersion(I)V

    .line 133
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileInfo;->getMarkers()Ljava/util/Iterator;

    move-result-object p0

    .line 134
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 135
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/sections/Marker;

    .line 136
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/model/DexLayout;->addMarker(Lcom/reandroid/dex/sections/Marker;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 31
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexFileInfo;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public fromJson(Lcom/reandroid/json/JSONObject;)V
    .locals 5

    .line 101
    sget-object v0, Lcom/reandroid/dex/model/DexFileInfo;->NAME_version:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileInfo;->getVersion()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/model/DexFileInfo;->setVersion(I)V

    .line 102
    sget-object v0, Lcom/reandroid/dex/model/DexFileInfo;->NAME_markers:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 104
    invoke-virtual {v0}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v2

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_0

    .line 106
    invoke-virtual {v0, v3}, Lcom/reandroid/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/reandroid/dex/model/DexFileInfo;->addMarker(Ljava/lang/String;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 109
    :cond_0
    sget-object v0, Lcom/reandroid/dex/model/DexFileInfo;->NAME_layouts:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lcom/reandroid/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 111
    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v0

    :goto_1
    if-ge v1, v0, :cond_1

    .line 113
    invoke-virtual {p1, v1}, Lcom/reandroid/json/JSONArray;->getJSONObject(I)Lcom/reandroid/json/JSONObject;

    move-result-object v2

    invoke-static {v2}, Lcom/reandroid/dex/model/DexFileInfo;->convert(Lcom/reandroid/json/JSONObject;)Lcom/reandroid/dex/model/DexFileInfo;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/reandroid/dex/model/DexFileInfo;->addLayout(Lcom/reandroid/dex/model/DexFileInfo;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method public getLayoutList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/model/DexFileInfo;",
            ">;"
        }
    .end annotation

    .line 71
    iget-object p0, p0, Lcom/reandroid/dex/model/DexFileInfo;->layoutList:Ljava/util/List;

    return-object p0
.end method

.method public getMarkerList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 68
    iget-object p0, p0, Lcom/reandroid/dex/model/DexFileInfo;->markerList:Ljava/util/List;

    return-object p0
.end method

.method public getMarkers()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/sections/Marker;",
            ">;"
        }
    .end annotation

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileInfo;->getMarkerList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lcom/reandroid/dex/model/DexFileInfo$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/model/DexFileInfo$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getVersion()I
    .locals 0

    .line 44
    iget p0, p0, Lcom/reandroid/dex/model/DexFileInfo;->version:I

    return p0
.end method

.method public saveToDirectory(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/reandroid/dex/model/DexFileInfo;->FILE_NAME:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 76
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileInfo;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONObject;->write(Ljava/io/File;)V

    return-void
.end method

.method public setVersion(I)V
    .locals 0

    .line 47
    iput p1, p0, Lcom/reandroid/dex/model/DexFileInfo;->version:I

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 31
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileInfo;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 3

    .line 80
    new-instance v0, Lcom/reandroid/json/JSONObject;

    invoke-direct {v0}, Lcom/reandroid/json/JSONObject;-><init>()V

    .line 81
    sget-object v1, Lcom/reandroid/dex/model/DexFileInfo;->NAME_version:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileInfo;->getVersion()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;I)Lcom/reandroid/json/JSONObject;

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileInfo;->getMarkerList()Ljava/util/List;

    move-result-object v1

    .line 83
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 84
    new-instance v2, Lcom/reandroid/json/JSONArray;

    invoke-direct {v2}, Lcom/reandroid/json/JSONArray;-><init>()V

    .line 85
    invoke-virtual {v2, v1}, Lcom/reandroid/json/JSONArray;->putAll(Ljava/util/Collection;)Lcom/reandroid/json/JSONArray;

    .line 86
    sget-object v1, Lcom/reandroid/dex/model/DexFileInfo;->NAME_markers:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    .line 88
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileInfo;->getLayoutList()Ljava/util/List;

    move-result-object p0

    .line 89
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 90
    new-instance v1, Lcom/reandroid/json/JSONArray;

    invoke-direct {v1}, Lcom/reandroid/json/JSONArray;-><init>()V

    .line 91
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/model/DexFileInfo;

    .line 92
    invoke-virtual {v2}, Lcom/reandroid/dex/model/DexFileInfo;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    goto :goto_0

    .line 94
    :cond_1
    sget-object p0, Lcom/reandroid/dex/model/DexFileInfo;->NAME_layouts:Ljava/lang/String;

    invoke-virtual {v0, p0, v1}, Lcom/reandroid/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/reandroid/json/JSONObject;

    :cond_2
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 141
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFileInfo;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/reandroid/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
