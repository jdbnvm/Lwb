.class public Lcom/reandroid/archive/writer/EntryBuffer;
.super Ljava/lang/Object;


# instance fields
.field private final length:J

.field private final offset:J

.field private final zipFileInput:Lcom/reandroid/archive/io/ZipFileInput;


# direct methods
.method public constructor <init>(Lcom/reandroid/archive/io/ZipFileInput;JJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/archive/writer/EntryBuffer;->zipFileInput:Lcom/reandroid/archive/io/ZipFileInput;

    iput-wide p2, p0, Lcom/reandroid/archive/writer/EntryBuffer;->offset:J

    iput-wide p4, p0, Lcom/reandroid/archive/writer/EntryBuffer;->length:J

    return-void
.end method


# virtual methods
.method public getLength()J
    .locals 2

    iget-wide v0, p0, Lcom/reandroid/archive/writer/EntryBuffer;->length:J

    return-wide v0
.end method

.method public getOffset()J
    .locals 2

    iget-wide v0, p0, Lcom/reandroid/archive/writer/EntryBuffer;->offset:J

    return-wide v0
.end method

.method public getZipFileInput()Lcom/reandroid/archive/io/ZipFileInput;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/archive/writer/EntryBuffer;->zipFileInput:Lcom/reandroid/archive/io/ZipFileInput;

    return-object p0
.end method
