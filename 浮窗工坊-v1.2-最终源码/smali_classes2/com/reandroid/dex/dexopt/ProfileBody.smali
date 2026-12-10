.class public abstract Lcom/reandroid/dex/dexopt/ProfileBody;
.super Lcom/reandroid/dex/dexopt/DeflatedBlockContainer;
.source "ProfileBody.java"

# interfaces
.implements Lcom/reandroid/dex/dexopt/LinkableProfileItem;
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/dexopt/DeflatedBlockContainer;",
        "Lcom/reandroid/dex/dexopt/LinkableProfileItem;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONArray;",
        ">;"
    }
.end annotation


# instance fields
.field private final version:Lcom/reandroid/dex/dexopt/ProfileVersion;


# direct methods
.method public constructor <init>(ILcom/reandroid/dex/dexopt/ProfileVersion;Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 1

    .line 38
    invoke-virtual {p2}, Lcom/reandroid/dex/dexopt/ProfileVersion;->isDeflatedBody()Lcom/reandroid/arsc/item/BooleanReference;

    move-result-object v0

    invoke-direct {p0, p1, v0, p3, p4}, Lcom/reandroid/dex/dexopt/DeflatedBlockContainer;-><init>(ILcom/reandroid/arsc/item/BooleanReference;Lcom/reandroid/arsc/item/IntegerReference;Lcom/reandroid/arsc/item/IntegerReference;)V

    .line 39
    iput-object p2, p0, Lcom/reandroid/dex/dexopt/ProfileBody;->version:Lcom/reandroid/dex/dexopt/ProfileVersion;

    return-void
.end method

.method static synthetic lambda$removeData$0(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    .line 62
    invoke-static {p1, p0}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public createNew()Lcom/reandroid/dex/dexopt/ProfileData;
    .locals 2

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileBody;->size()I

    move-result v0

    add-int/lit8 v1, v0, 0x1

    .line 66
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/ProfileBody;->setSize(I)V

    .line 67
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileBody;->get(I)Lcom/reandroid/dex/dexopt/ProfileData;

    move-result-object p0

    return-object p0
.end method

.method public fromJson(Lcom/reandroid/json/JSONArray;)V
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    move v1, v0

    goto :goto_0

    .line 96
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/json/JSONArray;->length()I

    move-result v1

    .line 97
    :goto_0
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/ProfileBody;->setSize(I)V

    :goto_1
    if-ge v0, v1, :cond_1

    .line 99
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileBody;->get(I)Lcom/reandroid/dex/dexopt/ProfileData;

    move-result-object v2

    invoke-virtual {p1, v0}, Lcom/reandroid/json/JSONArray;->getJSONObject(I)Lcom/reandroid/json/JSONObject;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/reandroid/dex/dexopt/ProfileData;->fromJson(Lcom/reandroid/json/JSONItem;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 29
    check-cast p1, Lcom/reandroid/json/JSONArray;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileBody;->fromJson(Lcom/reandroid/json/JSONArray;)V

    return-void
.end method

.method public abstract get(I)Lcom/reandroid/dex/dexopt/ProfileData;
.end method

.method public get(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileData;
    .locals 4

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileBody;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 51
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/dexopt/ProfileBody;->get(I)Lcom/reandroid/dex/dexopt/ProfileData;

    move-result-object v2

    .line 52
    invoke-interface {v2}, Lcom/reandroid/dex/dexopt/ProfileData;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public abstract iterator()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/dexopt/ProfileData;",
            ">;"
        }
    .end annotation
.end method

.method public link(Lcom/reandroid/dex/model/DexFile;)V
    .locals 1

    .line 72
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileBody;->get(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileData;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 74
    invoke-interface {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileData;->link(Lcom/reandroid/dex/model/DexFile;)V

    :cond_0
    return-void
.end method

.method public abstract removeData(I)Z
.end method

.method public removeData(Ljava/lang/String;)Z
    .locals 1

    .line 62
    new-instance v0, Lcom/reandroid/dex/dexopt/ProfileBody$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/dexopt/ProfileBody$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileBody;->removeIfName(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public abstract removeIfName(Ljava/util/function/Predicate;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation
.end method

.method public abstract setSize(I)V
.end method

.method public abstract size()I
.end method

.method public toJson()Lcom/reandroid/json/JSONArray;
    .locals 4

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileBody;->size()I

    move-result v0

    .line 87
    new-instance v1, Lcom/reandroid/json/JSONArray;

    invoke-direct {v1, v0}, Lcom/reandroid/json/JSONArray;-><init>(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 89
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/dexopt/ProfileBody;->get(I)Lcom/reandroid/dex/dexopt/ProfileData;

    move-result-object v3

    invoke-interface {v3}, Lcom/reandroid/dex/dexopt/ProfileData;->toJson()Lcom/reandroid/json/JSONItem;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/reandroid/json/JSONArray;->put(Ljava/lang/Object;)Lcom/reandroid/json/JSONArray;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileBody;->toJson()Lcom/reandroid/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "size = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileBody;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileBody;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v1, Lcom/reandroid/dex/dexopt/ProfileBody$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/reandroid/dex/dexopt/ProfileBody$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p0, v1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    const-string v1, ", "

    .line 105
    invoke-static {p0, v1}, Lcom/reandroid/utils/StringsUtil;->join(Ljava/util/Iterator;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "]"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public update(Lcom/reandroid/dex/model/DexFile;)V
    .locals 1

    .line 79
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexFile;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/ProfileBody;->get(Ljava/lang/String;)Lcom/reandroid/dex/dexopt/ProfileData;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 81
    invoke-interface {p0, p1}, Lcom/reandroid/dex/dexopt/ProfileData;->update(Lcom/reandroid/dex/model/DexFile;)V

    :cond_0
    return-void
.end method

.method public version()Lcom/reandroid/dex/dexopt/ProfileVersion;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileBody;->version:Lcom/reandroid/dex/dexopt/ProfileVersion;

    return-object p0
.end method
