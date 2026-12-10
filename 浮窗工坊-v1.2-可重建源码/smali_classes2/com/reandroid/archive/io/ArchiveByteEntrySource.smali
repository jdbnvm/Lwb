.class public Lcom/reandroid/archive/io/ArchiveByteEntrySource;
.super Lcom/reandroid/archive/io/ArchiveEntrySource;
.source "ArchiveByteEntrySource.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/archive/io/ArchiveEntrySource<",
        "Lcom/reandroid/archive/io/ZipByteInput;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/archive/io/ZipByteInput;Lcom/reandroid/archive/ArchiveEntry;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2}, Lcom/reandroid/archive/io/ArchiveEntrySource;-><init>(Lcom/reandroid/archive/io/ZipInput;Lcom/reandroid/archive/ArchiveEntry;)V

    .line 24
    invoke-virtual {p2}, Lcom/reandroid/archive/ArchiveEntry;->getIndex()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/io/ArchiveByteEntrySource;->setSort(I)V

    return-void
.end method
