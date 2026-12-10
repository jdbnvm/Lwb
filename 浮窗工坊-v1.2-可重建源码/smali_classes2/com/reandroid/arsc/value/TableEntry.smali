.class public abstract Lcom/reandroid/arsc/value/TableEntry;
.super Lcom/reandroid/arsc/base/Block;
.source "TableEntry.java"

# interfaces
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<HEADER:",
        "Lcom/reandroid/arsc/value/ValueHeader;",
        "VA",
        "LUE:Lcom/reandroid/arsc/base/Block;",
        ">",
        "Lcom/reandroid/arsc/base/Block;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;"
    }
.end annotation


# instance fields
.field private final header:Lcom/reandroid/arsc/value/ValueHeader;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "THEADER;"
        }
    .end annotation
.end field

.field private final resValue:Lcom/reandroid/arsc/base/Block;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TVA",
            "LUE;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/value/ValueHeader;Lcom/reandroid/arsc/base/Block;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(THEADER;TVA",
            "LUE;",
            ")V"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Lcom/reandroid/arsc/base/Block;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/reandroid/arsc/value/TableEntry;->header:Lcom/reandroid/arsc/value/ValueHeader;

    .line 38
    iput-object p2, p0, Lcom/reandroid/arsc/value/TableEntry;->resValue:Lcom/reandroid/arsc/base/Block;

    .line 40
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/value/ValueHeader;->setParent(Lcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x0

    .line 41
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/value/ValueHeader;->setIndex(I)V

    .line 42
    invoke-virtual {p2, p0}, Lcom/reandroid/arsc/base/Block;->setParent(Lcom/reandroid/arsc/base/Block;)V

    const/4 p0, 0x1

    .line 43
    invoke-virtual {p2, p0}, Lcom/reandroid/arsc/base/Block;->setIndex(I)V

    return-void
.end method


# virtual methods
.method public abstract allValues()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/value/ValueItem;",
            ">;"
        }
    .end annotation
.end method

.method abstract canMerge(Lcom/reandroid/arsc/value/TableEntry;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/value/TableEntry<",
            "**>;)Z"
        }
    .end annotation
.end method

.method public countBytes()I
    .locals 1

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/TableEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ValueHeader;->countBytes()I

    move-result v0

    .line 67
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/TableEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->countBytes()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public bridge synthetic fromJson(Lcom/reandroid/json/JSONItem;)V
    .locals 0

    .line 30
    check-cast p1, Lcom/reandroid/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/TableEntry;->fromJson(Lcom/reandroid/json/JSONObject;)V

    return-void
.end method

.method public abstract fromJson(Lcom/reandroid/json/JSONObject;)V
.end method

.method public getBytes()[B
    .locals 1

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/TableEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ValueHeader;->getBytes()[B

    move-result-object v0

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/TableEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->getBytes()[B

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/arsc/value/TableEntry;->addBytes([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method public final getHeader()Lcom/reandroid/arsc/value/ValueHeader;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()THEADER;"
        }
    .end annotation

    .line 52
    iget-object p0, p0, Lcom/reandroid/arsc/value/TableEntry;->header:Lcom/reandroid/arsc/value/ValueHeader;

    return-object p0
.end method

.method public getParentEntry()Lcom/reandroid/arsc/value/Entry;
    .locals 1

    .line 47
    const-class v0, Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/TableEntry;->getParent(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/value/Entry;

    return-object p0
.end method

.method public getValue()Lcom/reandroid/arsc/base/Block;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TVA",
            "LUE;"
        }
    .end annotation

    .line 55
    iget-object p0, p0, Lcom/reandroid/arsc/value/TableEntry;->resValue:Lcom/reandroid/arsc/base/Block;

    return-object p0
.end method

.method abstract linkTableStringsInternal(Lcom/reandroid/arsc/pool/TableStringPool;)V
.end method

.method public abstract merge(Lcom/reandroid/arsc/value/TableEntry;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/value/TableEntry<",
            "**>;)V"
        }
    .end annotation
.end method

.method public abstract mergeWithName(Lcom/reandroid/arsc/refactor/ResourceMergeOption;Lcom/reandroid/arsc/value/TableEntry;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/refactor/ResourceMergeOption;",
            "Lcom/reandroid/arsc/value/TableEntry<",
            "**>;)V"
        }
    .end annotation
.end method

.method public onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V
    .locals 1

    .line 72
    iget-boolean v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    if-eqz v0, :cond_0

    return-void

    .line 75
    :cond_0
    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/base/BlockCounter;->setCurrent(Lcom/reandroid/arsc/base/Block;)V

    .line 76
    iget-object v0, p1, Lcom/reandroid/arsc/base/BlockCounter;->END:Lcom/reandroid/arsc/base/Block;

    if-ne v0, p0, :cond_1

    const/4 p0, 0x1

    .line 77
    iput-boolean p0, p1, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    return-void

    .line 80
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/TableEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/TableEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/base/Block;->onCountUpTo(Lcom/reandroid/arsc/base/BlockCounter;)V

    return-void
.end method

.method onHeaderLoaded(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/value/ValueHeader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TVA",
            "LUE;",
            "THEADER;)V"
        }
    .end annotation

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/TableEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object v0

    .line 87
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/TableEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    .line 89
    invoke-virtual {p0, v1, v0}, Lcom/reandroid/arsc/value/TableEntry;->onHeaderLoaded(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/value/ValueHeader;)V

    .line 90
    invoke-virtual {v1, p1}, Lcom/reandroid/arsc/base/Block;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void
.end method

.method abstract onRemoved()V
.end method

.method protected onWriteBytes(Ljava/io/OutputStream;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/TableEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/ValueHeader;->writeBytes(Ljava/io/OutputStream;)I

    move-result v0

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/TableEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/base/Block;->writeBytes(Ljava/io/OutputStream;)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public refresh()V
    .locals 0

    return-void
.end method

.method public bridge synthetic toJson()Lcom/reandroid/json/JSONItem;
    .locals 0

    .line 30
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/TableEntry;->toJson()Lcom/reandroid/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public abstract toJson()Lcom/reandroid/json/JSONObject;
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/TableEntry;->getHeader()Lcom/reandroid/arsc/value/ValueHeader;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", value={"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/TableEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "}"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
