.class public Lcom/reandroid/archive/writer/RenamedArchiveSource;
.super Lcom/reandroid/archive/writer/ArchiveOutputSource;
.source "RenamedArchiveSource.java"


# direct methods
.method public constructor <init>(Lcom/reandroid/archive/RenamedInputSource;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/archive/RenamedInputSource<",
            "*>;)V"
        }
    .end annotation

    .line 23
    invoke-direct {p0, p1}, Lcom/reandroid/archive/writer/ArchiveOutputSource;-><init>(Lcom/reandroid/archive/InputSource;)V

    return-void
.end method


# virtual methods
.method getArchiveSource()Lcom/reandroid/archive/io/ArchiveFileEntrySource;
    .locals 1

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/archive/writer/RenamedArchiveSource;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object p0

    check-cast p0, Lcom/reandroid/archive/RenamedInputSource;

    .line 28
    const-class v0, Lcom/reandroid/archive/io/ArchiveFileEntrySource;

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/RenamedInputSource;->getParentInputSource(Ljava/lang/Class;)Lcom/reandroid/archive/InputSource;

    move-result-object p0

    check-cast p0, Lcom/reandroid/archive/io/ArchiveFileEntrySource;

    return-object p0
.end method
