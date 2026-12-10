.class public Lorg/jf/dexlib2/writer/DebugWriter;
.super Ljava/lang/Object;
.source "DebugWriter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<StringKey::",
        "Ljava/lang/CharSequence;",
        "TypeKey::",
        "Ljava/lang/CharSequence;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static final FIRST_SPECIAL:I = 0xa

.field private static final LINE_BASE:I = -0x4

.field private static final LINE_RANGE:I = 0xf


# instance fields
.field private currentAddress:I

.field private currentLine:I

.field private final stringSection:Lorg/jf/dexlib2/writer/StringSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/writer/StringSection<",
            "TStringKey;*>;"
        }
    .end annotation
.end field

.field private final typeSection:Lorg/jf/dexlib2/writer/TypeSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/writer/TypeSection<",
            "TStringKey;TTypeKey;*>;"
        }
    .end annotation
.end field

.field private final writer:Lorg/jf/dexlib2/writer/DexDataWriter;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/writer/StringSection;Lorg/jf/dexlib2/writer/TypeSection;Lorg/jf/dexlib2/writer/DexDataWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/StringSection<",
            "TStringKey;*>;",
            "Lorg/jf/dexlib2/writer/TypeSection<",
            "TStringKey;TTypeKey;*>;",
            "Lorg/jf/dexlib2/writer/DexDataWriter;",
            ")V"
        }
    .end annotation

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lorg/jf/dexlib2/writer/DebugWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    .line 55
    iput-object p2, p0, Lorg/jf/dexlib2/writer/DebugWriter;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    .line 56
    iput-object p3, p0, Lorg/jf/dexlib2/writer/DebugWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    return-void
.end method

.method private writeAdvanceLine(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 149
    iget v0, p0, Lorg/jf/dexlib2/writer/DebugWriter;->currentLine:I

    sub-int v0, p1, v0

    if-eqz v0, :cond_0

    .line 151
    iget-object v1, p0, Lorg/jf/dexlib2/writer/DebugWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 152
    iget-object v1, p0, Lorg/jf/dexlib2/writer/DebugWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeSleb128(I)V

    .line 153
    iput p1, p0, Lorg/jf/dexlib2/writer/DebugWriter;->currentLine:I

    :cond_0
    return-void
.end method

.method private writeAdvancePC(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 137
    iget v0, p0, Lorg/jf/dexlib2/writer/DebugWriter;->currentAddress:I

    sub-int v0, p1, v0

    if-lez v0, :cond_0

    .line 140
    iget-object v1, p0, Lorg/jf/dexlib2/writer/DebugWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 141
    iget-object v1, p0, Lorg/jf/dexlib2/writer/DebugWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 142
    iput p1, p0, Lorg/jf/dexlib2/writer/DebugWriter;->currentAddress:I

    :cond_0
    return-void
.end method

.method private writeSpecialOpcode(II)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 162
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DebugWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    mul-int/lit8 v1, p2, 0xf

    add-int/lit8 v1, v1, 0xa

    add-int/lit8 v2, p1, 0x4

    add-int/2addr v1, v2

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 163
    iget v0, p0, Lorg/jf/dexlib2/writer/DebugWriter;->currentLine:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/jf/dexlib2/writer/DebugWriter;->currentLine:I

    .line 164
    iget p1, p0, Lorg/jf/dexlib2/writer/DebugWriter;->currentAddress:I

    add-int/2addr p1, p2

    iput p1, p0, Lorg/jf/dexlib2/writer/DebugWriter;->currentAddress:I

    return-void
.end method


# virtual methods
.method reset(I)V
    .locals 1

    const/4 v0, 0x0

    .line 60
    iput v0, p0, Lorg/jf/dexlib2/writer/DebugWriter;->currentAddress:I

    .line 61
    iput p1, p0, Lorg/jf/dexlib2/writer/DebugWriter;->currentLine:I

    return-void
.end method

.method public writeEndLocal(II)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/DebugWriter;->writeAdvancePC(I)V

    .line 89
    iget-object p1, p0, Lorg/jf/dexlib2/writer/DebugWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 90
    iget-object p0, p0, Lorg/jf/dexlib2/writer/DebugWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-virtual {p0, p2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    return-void
.end method

.method public writeEpilogueBegin(I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 105
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/DebugWriter;->writeAdvancePC(I)V

    .line 106
    iget-object p0, p0, Lorg/jf/dexlib2/writer/DebugWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    return-void
.end method

.method public writeLineNumber(II)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 110
    iget v0, p0, Lorg/jf/dexlib2/writer/DebugWriter;->currentLine:I

    sub-int v0, p2, v0

    .line 111
    iget v1, p0, Lorg/jf/dexlib2/writer/DebugWriter;->currentAddress:I

    sub-int v1, p1, v1

    const/4 v2, 0x0

    if-ltz v1, :cond_5

    const/4 v3, -0x4

    if-lt v0, v3, :cond_0

    const/16 v3, 0xa

    if-le v0, v3, :cond_1

    .line 117
    :cond_0
    invoke-direct {p0, p2}, Lorg/jf/dexlib2/writer/DebugWriter;->writeAdvanceLine(I)V

    move v0, v2

    :cond_1
    const/4 p2, 0x2

    if-ge v0, p2, :cond_2

    const/16 p2, 0x10

    if-gt v1, p2, :cond_3

    :cond_2
    const/4 p2, 0x1

    if-le v0, p2, :cond_4

    const/16 p2, 0xf

    if-le v1, p2, :cond_4

    .line 121
    :cond_3
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/DebugWriter;->writeAdvancePC(I)V

    move v1, v2

    .line 127
    :cond_4
    invoke-direct {p0, v0, v1}, Lorg/jf/dexlib2/writer/DebugWriter;->writeSpecialOpcode(II)V

    return-void

    .line 114
    :cond_5
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    const-string p1, "debug info items must have non-decreasing code addresses"

    new-array p2, v2, [Ljava/lang/Object;

    invoke-direct {p0, p1, p2}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method public writePrologueEnd(I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 100
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/DebugWriter;->writeAdvancePC(I)V

    .line 101
    iget-object p0, p0, Lorg/jf/dexlib2/writer/DebugWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    const/4 p1, 0x7

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    return-void
.end method

.method public writeRestartLocal(II)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 94
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/DebugWriter;->writeAdvancePC(I)V

    .line 95
    iget-object p1, p0, Lorg/jf/dexlib2/writer/DebugWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 96
    iget-object p0, p0, Lorg/jf/dexlib2/writer/DebugWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-virtual {p0, p2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    return-void
.end method

.method public writeSetSourceFile(ILjava/lang/CharSequence;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITStringKey;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 131
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/DebugWriter;->writeAdvancePC(I)V

    .line 132
    iget-object p1, p0, Lorg/jf/dexlib2/writer/DebugWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    const/16 v0, 0x9

    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 133
    iget-object p1, p0, Lorg/jf/dexlib2/writer/DebugWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/DebugWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    invoke-interface {p0, p2}, Lorg/jf/dexlib2/writer/StringSection;->getNullableItemIndex(Ljava/lang/Object;)I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {p1, p0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    return-void
.end method

.method public writeStartLocal(IILjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IITStringKey;TTypeKey;TStringKey;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 68
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DebugWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    invoke-interface {v0, p3}, Lorg/jf/dexlib2/writer/StringSection;->getNullableItemIndex(Ljava/lang/Object;)I

    move-result p3

    .line 69
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DebugWriter;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    invoke-interface {v0, p4}, Lorg/jf/dexlib2/writer/TypeSection;->getNullableItemIndex(Ljava/lang/Object;)I

    move-result p4

    .line 70
    iget-object v0, p0, Lorg/jf/dexlib2/writer/DebugWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    invoke-interface {v0, p5}, Lorg/jf/dexlib2/writer/StringSection;->getNullableItemIndex(Ljava/lang/Object;)I

    move-result p5

    .line 72
    invoke-direct {p0, p1}, Lorg/jf/dexlib2/writer/DebugWriter;->writeAdvancePC(I)V

    .line 79
    iget-object p1, p0, Lorg/jf/dexlib2/writer/DebugWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    const/4 v0, -0x1

    if-ne p5, v0, :cond_0

    const/4 p5, 0x3

    .line 74
    invoke-virtual {p1, p5}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 75
    iget-object p1, p0, Lorg/jf/dexlib2/writer/DebugWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-virtual {p1, p2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 76
    iget-object p1, p0, Lorg/jf/dexlib2/writer/DebugWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    add-int/lit8 p3, p3, 0x1

    invoke-virtual {p1, p3}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 77
    iget-object p0, p0, Lorg/jf/dexlib2/writer/DebugWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    add-int/lit8 p4, p4, 0x1

    invoke-virtual {p0, p4}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    return-void

    :cond_0
    const/4 v0, 0x4

    .line 79
    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    .line 80
    iget-object p1, p0, Lorg/jf/dexlib2/writer/DebugWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-virtual {p1, p2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 81
    iget-object p1, p0, Lorg/jf/dexlib2/writer/DebugWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    add-int/lit8 p3, p3, 0x1

    invoke-virtual {p1, p3}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 82
    iget-object p1, p0, Lorg/jf/dexlib2/writer/DebugWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    add-int/lit8 p4, p4, 0x1

    invoke-virtual {p1, p4}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 83
    iget-object p0, p0, Lorg/jf/dexlib2/writer/DebugWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    add-int/lit8 p5, p5, 0x1

    invoke-virtual {p0, p5}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    return-void
.end method
