.class Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;
.super Ljava/lang/Object;
.source "DexWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/writer/DexWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RestrictionsWriter"
.end annotation


# instance fields
.field private final dataStore:Lorg/jf/dexlib2/writer/io/DexDataStore;

.field private final offsetsWriter:Lorg/jf/dexlib2/writer/DexDataWriter;

.field private pendingBlankEntries:I

.field private final restrictionsWriter:Lorg/jf/dexlib2/writer/DexDataWriter;

.field private final startOffset:I

.field private writeRestrictionsForClass:Z


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/writer/io/DexDataStore;Lorg/jf/dexlib2/writer/DexDataWriter;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 559
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 555
    iput-boolean v0, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->writeRestrictionsForClass:Z

    .line 556
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->pendingBlankEntries:I

    .line 560
    invoke-virtual {p2}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v1

    iput v1, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->startOffset:I

    .line 561
    iput-object p1, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->dataStore:Lorg/jf/dexlib2/writer/io/DexDataStore;

    .line 562
    iput-object p2, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->restrictionsWriter:Lorg/jf/dexlib2/writer/DexDataWriter;

    shl-int/lit8 p3, p3, 0x2

    .line 567
    invoke-virtual {p2, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 569
    invoke-virtual {p2}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result p2

    invoke-static {p1, p2}, Lorg/jf/dexlib2/writer/DexWriter;->access$000(Lorg/jf/dexlib2/writer/io/DexDataStore;I)Lorg/jf/dexlib2/writer/DexDataWriter;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->offsetsWriter:Lorg/jf/dexlib2/writer/DexDataWriter;

    move p1, v0

    .line 575
    :goto_0
    iget-object p2, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->restrictionsWriter:Lorg/jf/dexlib2/writer/DexDataWriter;

    if-ge p1, p3, :cond_0

    .line 573
    invoke-virtual {p2, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 575
    :cond_0
    invoke-virtual {p2}, Lorg/jf/dexlib2/writer/DexDataWriter;->flush()V

    return-void
.end method

.method private addBlankEntry()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 590
    iget-boolean v0, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->writeRestrictionsForClass:Z

    if-eqz v0, :cond_0

    .line 591
    iget-object p0, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->restrictionsWriter:Lorg/jf/dexlib2/writer/DexDataWriter;

    sget-object v0, Lorg/jf/dexlib2/HiddenApiRestriction;->WHITELIST:Lorg/jf/dexlib2/HiddenApiRestriction;

    invoke-virtual {v0}, Lorg/jf/dexlib2/HiddenApiRestriction;->getValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    return-void

    .line 593
    :cond_0
    iget v0, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->pendingBlankEntries:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->pendingBlankEntries:I

    return-void
.end method


# virtual methods
.method public close()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 617
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->offsetsWriter:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-virtual {v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->close()V

    const/4 v0, 0x0

    .line 619
    :try_start_0
    iget-object v1, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->dataStore:Lorg/jf/dexlib2/writer/io/DexDataStore;

    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->startOffset:I

    invoke-static {v1, v2}, Lorg/jf/dexlib2/writer/DexWriter;->access$000(Lorg/jf/dexlib2/writer/io/DexDataStore;I)Lorg/jf/dexlib2/writer/DexDataWriter;

    move-result-object v0

    .line 620
    iget-object v1, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->restrictionsWriter:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-virtual {v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v1

    iget p0, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->startOffset:I

    sub-int/2addr v1, p0

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 623
    invoke-virtual {v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->close()V

    :cond_0
    return-void

    :catchall_0
    move-exception p0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->close()V

    .line 625
    :cond_1
    throw p0
.end method

.method public finishClass()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 579
    iget-boolean v0, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->writeRestrictionsForClass:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 582
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->offsetsWriter:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 585
    :cond_0
    iput-boolean v1, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->writeRestrictionsForClass:Z

    .line 586
    iput v1, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->pendingBlankEntries:I

    return-void
.end method

.method public writeRestriction(Ljava/util/Set;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/HiddenApiRestriction;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 598
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 599
    invoke-direct {p0}, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->addBlankEntry()V

    return-void

    .line 603
    :cond_0
    iget-boolean v0, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->writeRestrictionsForClass:Z

    if-nez v0, :cond_2

    const/4 v0, 0x1

    .line 604
    iput-boolean v0, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->writeRestrictionsForClass:Z

    .line 605
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->offsetsWriter:Lorg/jf/dexlib2/writer/DexDataWriter;

    iget-object v1, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->restrictionsWriter:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-virtual {v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v1

    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->startOffset:I

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeInt(I)V

    const/4 v0, 0x0

    move v1, v0

    .line 607
    :goto_0
    iget v2, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->pendingBlankEntries:I

    if-ge v1, v2, :cond_1

    .line 608
    iget-object v2, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->restrictionsWriter:Lorg/jf/dexlib2/writer/DexDataWriter;

    sget-object v3, Lorg/jf/dexlib2/HiddenApiRestriction;->WHITELIST:Lorg/jf/dexlib2/HiddenApiRestriction;

    invoke-virtual {v3}, Lorg/jf/dexlib2/HiddenApiRestriction;->getValue()I

    move-result v3

    invoke-virtual {v2, v3}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 610
    :cond_1
    iput v0, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->pendingBlankEntries:I

    .line 612
    :cond_2
    iget-object p0, p0, Lorg/jf/dexlib2/writer/DexWriter$RestrictionsWriter;->restrictionsWriter:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-static {p1}, Lorg/jf/dexlib2/HiddenApiRestriction;->combineFlags(Ljava/lang/Iterable;)I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    return-void
.end method
