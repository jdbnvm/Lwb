.class public Lcom/reandroid/archive/block/Zip64Locator;
.super Lcom/reandroid/archive/block/ZipHeader;
.source "Zip64Locator.java"


# static fields
.field public static final MIN_LENGTH:I = 0x14

.field private static final OFFSET_numberOfDisks:I = 0x10

.field private static final OFFSET_offsetZip64Record:I = 0x8


# direct methods
.method public constructor <init>()V
    .locals 2

    const/16 v0, 0x14

    .line 22
    sget-object v1, Lcom/reandroid/archive/ZipSignature;->ZIP64_LOCATOR:Lcom/reandroid/archive/ZipSignature;

    invoke-direct {p0, v0, v1}, Lcom/reandroid/archive/block/ZipHeader;-><init>(ILcom/reandroid/archive/ZipSignature;)V

    return-void
.end method

.method public static newZip64Locator()Lcom/reandroid/archive/block/Zip64Locator;
    .locals 2

    .line 50
    new-instance v0, Lcom/reandroid/archive/block/Zip64Locator;

    invoke-direct {v0}, Lcom/reandroid/archive/block/Zip64Locator;-><init>()V

    .line 51
    sget-object v1, Lcom/reandroid/archive/ZipSignature;->ZIP64_LOCATOR:Lcom/reandroid/archive/ZipSignature;

    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/Zip64Locator;->setSignature(Lcom/reandroid/archive/ZipSignature;)V

    const/4 v1, 0x1

    .line 52
    invoke-virtual {v0, v1}, Lcom/reandroid/archive/block/Zip64Locator;->setNumberOfDisks(I)V

    return-object v0
.end method


# virtual methods
.method public getNumberOfDisks()I
    .locals 1

    const/16 v0, 0x10

    .line 32
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/Zip64Locator;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public getOffsetZip64Record()J
    .locals 2

    const/16 v0, 0x8

    .line 26
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/Zip64Locator;->getLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public setNumberOfDisks(I)V
    .locals 1

    const/16 v0, 0x10

    .line 35
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/archive/block/Zip64Locator;->putInteger(II)V

    return-void
.end method

.method public setOffsetZip64Record(J)V
    .locals 1

    const/16 v0, 0x8

    .line 29
    invoke-virtual {p0, v0, p1, p2}, Lcom/reandroid/archive/block/Zip64Locator;->putLong(IJ)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/archive/block/Zip64Locator;->countBytes()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/archive/block/Zip64Locator;->getMinByteLength()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 41
    const-string p0, "Invalid"

    return-object p0

    .line 43
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/archive/block/Zip64Locator;->getSignature()Lcom/reandroid/archive/ZipSignature;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 45
    const-string v1, ", offsetZip64Record="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/Zip64Locator;->getOffsetZip64Record()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 46
    const-string v1, ", numberOfDisks="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/archive/block/Zip64Locator;->getNumberOfDisks()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 47
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
