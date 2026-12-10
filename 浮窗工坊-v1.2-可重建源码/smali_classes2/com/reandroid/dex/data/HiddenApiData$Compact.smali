.class Lcom/reandroid/dex/data/HiddenApiData$Compact;
.super Lcom/reandroid/dex/data/HiddenApiData;
.source "HiddenApiData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/data/HiddenApiData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Compact"
.end annotation


# instance fields
.field private final source:Lcom/reandroid/dex/data/HiddenApiData;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/data/HiddenApiData;)V
    .locals 0

    .line 215
    invoke-direct {p0}, Lcom/reandroid/dex/data/HiddenApiData;-><init>()V

    .line 216
    iput-object p1, p0, Lcom/reandroid/dex/data/HiddenApiData$Compact;->source:Lcom/reandroid/dex/data/HiddenApiData;

    return-void
.end method


# virtual methods
.method public countBytes()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method createHiddenApiFlagValueList()[Lcom/reandroid/dex/data/HiddenApiFlagValueList;
    .locals 3

    const/4 v0, 0x4

    .line 226
    new-array v0, v0, [Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    iget-object v1, p0, Lcom/reandroid/dex/data/HiddenApiData$Compact;->source:Lcom/reandroid/dex/data/HiddenApiData;

    .line 227
    invoke-virtual {v1}, Lcom/reandroid/dex/data/HiddenApiData;->getStaticFields()Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->newCompact()Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/reandroid/dex/data/HiddenApiData$Compact;->source:Lcom/reandroid/dex/data/HiddenApiData;

    .line 228
    invoke-virtual {v1}, Lcom/reandroid/dex/data/HiddenApiData;->getInstanceFields()Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->newCompact()Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/reandroid/dex/data/HiddenApiData$Compact;->source:Lcom/reandroid/dex/data/HiddenApiData;

    .line 229
    invoke-virtual {v1}, Lcom/reandroid/dex/data/HiddenApiData;->getDirectMethods()Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->newCompact()Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiData$Compact;->source:Lcom/reandroid/dex/data/HiddenApiData;

    .line 230
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiData;->getVirtualMethods()Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->newCompact()Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    move-result-object p0

    const/4 v1, 0x3

    aput-object p0, v0, v1

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 259
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/data/HiddenApiData$Compact;

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 262
    :cond_1
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiData$Compact;->source:Lcom/reandroid/dex/data/HiddenApiData;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/HiddenApiData;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getBytes()[B
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 235
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiData$Compact;->source:Lcom/reandroid/dex/data/HiddenApiData;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiData;->getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 266
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiData$Compact;->source:Lcom/reandroid/dex/data/HiddenApiData;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiData;->hashCode()I

    move-result p0

    mul-int/lit8 p0, p0, 0x1f

    return p0
.end method

.method newCompact()Lcom/reandroid/dex/data/HiddenApiData;
    .locals 0

    .line 221
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiData$Compact;->source:Lcom/reandroid/dex/data/HiddenApiData;

    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiData;->newCompact()Lcom/reandroid/dex/data/HiddenApiData;

    move-result-object p0

    return-object p0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public onWriteBytes(Ljava/io/OutputStream;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p0, 0x0

    return p0
.end method
