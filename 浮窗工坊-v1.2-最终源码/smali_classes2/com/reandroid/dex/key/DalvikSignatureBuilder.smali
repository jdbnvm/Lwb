.class public Lcom/reandroid/dex/key/DalvikSignatureBuilder;
.super Ljava/lang/Object;
.source "DalvikSignatureBuilder.java"


# instance fields
.field private flushMarked:Z

.field private final results:Lcom/reandroid/utils/collection/ArrayCollection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/utils/collection/ArrayCollection<",
            "Lcom/reandroid/dex/key/StringKey;",
            ">;"
        }
    .end annotation
.end field

.field private final stringBuilder:Ljava/lang/StringBuilder;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/key/DalvikSignatureBuilder;->results:Lcom/reandroid/utils/collection/ArrayCollection;

    .line 28
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/key/DalvikSignatureBuilder;->stringBuilder:Ljava/lang/StringBuilder;

    return-void
.end method


# virtual methods
.method public append(C)V
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/reandroid/dex/key/DalvikSignatureBuilder;->stringBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void
.end method

.method public append(Ljava/lang/String;)V
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/reandroid/dex/key/DalvikSignatureBuilder;->stringBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public build()Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 1

    .line 32
    iget-object p0, p0, Lcom/reandroid/dex/key/DalvikSignatureBuilder;->results:Lcom/reandroid/utils/collection/ArrayCollection;

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v0

    new-array v0, v0, [Lcom/reandroid/dex/key/Key;

    invoke-virtual {p0, v0}, Lcom/reandroid/utils/collection/ArrayCollection;->toArrayFill([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/reandroid/dex/key/Key;

    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayValueKey;->of([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0
.end method

.method public flush()V
    .locals 4

    const/4 v0, 0x0

    .line 54
    iput-boolean v0, p0, Lcom/reandroid/dex/key/DalvikSignatureBuilder;->flushMarked:Z

    .line 55
    iget-object v1, p0, Lcom/reandroid/dex/key/DalvikSignatureBuilder;->stringBuilder:Ljava/lang/StringBuilder;

    .line 56
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 60
    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/key/DalvikSignatureBuilder;->results:Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    .line 61
    invoke-virtual {v1, v0, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    return-void
.end method

.method public flushPending()V
    .locals 1

    .line 49
    iget-boolean v0, p0, Lcom/reandroid/dex/key/DalvikSignatureBuilder;->flushMarked:Z

    if-eqz v0, :cond_0

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/key/DalvikSignatureBuilder;->flush()V

    :cond_0
    return-void
.end method

.method public getStringBuilder()Ljava/lang/StringBuilder;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/reandroid/dex/key/DalvikSignatureBuilder;->stringBuilder:Ljava/lang/StringBuilder;

    return-object p0
.end method

.method public markFlush()V
    .locals 1

    const/4 v0, 0x1

    .line 46
    iput-boolean v0, p0, Lcom/reandroid/dex/key/DalvikSignatureBuilder;->flushMarked:Z

    return-void
.end method
