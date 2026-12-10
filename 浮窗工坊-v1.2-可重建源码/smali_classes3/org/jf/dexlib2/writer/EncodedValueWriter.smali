.class public abstract Lorg/jf/dexlib2/writer/EncodedValueWriter;
.super Ljava/lang/Object;
.source "EncodedValueWriter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<StringKey:",
        "Ljava/lang/Object;",
        "TypeKey:",
        "Ljava/lang/Object;",
        "FieldRefKey::",
        "Lorg/jf/dexlib2/iface/reference/FieldReference;",
        "MethodRefKey::",
        "Lorg/jf/dexlib2/iface/reference/MethodReference;",
        "AnnotationElement::",
        "Lorg/jf/dexlib2/iface/AnnotationElement;",
        "ProtoRefKey:",
        "Ljava/lang/Object;",
        "MethodHandleKey::",
        "Lorg/jf/dexlib2/iface/reference/MethodHandleReference;",
        "EncodedValue:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final annotationSection:Lorg/jf/dexlib2/writer/AnnotationSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/writer/AnnotationSection<",
            "TStringKey;TTypeKey;*TAnnotationElement;TEncodedValue;>;"
        }
    .end annotation
.end field

.field private final fieldSection:Lorg/jf/dexlib2/writer/FieldSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/writer/FieldSection<",
            "**TFieldRefKey;*>;"
        }
    .end annotation
.end field

.field private final methodHandleSection:Lorg/jf/dexlib2/writer/MethodHandleSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/writer/MethodHandleSection<",
            "TMethodHandleKey;**>;"
        }
    .end annotation
.end field

.field private final methodSection:Lorg/jf/dexlib2/writer/MethodSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/writer/MethodSection<",
            "***TMethodRefKey;*>;"
        }
    .end annotation
.end field

.field private final protoSection:Lorg/jf/dexlib2/writer/ProtoSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jf/dexlib2/writer/ProtoSection<",
            "**TProtoRefKey;*>;"
        }
    .end annotation
.end field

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
            "*TTypeKey;*>;"
        }
    .end annotation
.end field

.field private final writer:Lorg/jf/dexlib2/writer/DexDataWriter;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/writer/DexDataWriter;Lorg/jf/dexlib2/writer/StringSection;Lorg/jf/dexlib2/writer/TypeSection;Lorg/jf/dexlib2/writer/FieldSection;Lorg/jf/dexlib2/writer/MethodSection;Lorg/jf/dexlib2/writer/ProtoSection;Lorg/jf/dexlib2/writer/MethodHandleSection;Lorg/jf/dexlib2/writer/AnnotationSection;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/writer/DexDataWriter;",
            "Lorg/jf/dexlib2/writer/StringSection<",
            "TStringKey;*>;",
            "Lorg/jf/dexlib2/writer/TypeSection<",
            "*TTypeKey;*>;",
            "Lorg/jf/dexlib2/writer/FieldSection<",
            "**TFieldRefKey;*>;",
            "Lorg/jf/dexlib2/writer/MethodSection<",
            "***TMethodRefKey;*>;",
            "Lorg/jf/dexlib2/writer/ProtoSection<",
            "**TProtoRefKey;*>;",
            "Lorg/jf/dexlib2/writer/MethodHandleSection<",
            "TMethodHandleKey;**>;",
            "Lorg/jf/dexlib2/writer/AnnotationSection<",
            "TStringKey;TTypeKey;*TAnnotationElement;TEncodedValue;>;)V"
        }
    .end annotation

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    iput-object p1, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    .line 75
    iput-object p2, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    .line 76
    iput-object p3, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    .line 77
    iput-object p4, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->fieldSection:Lorg/jf/dexlib2/writer/FieldSection;

    .line 78
    iput-object p5, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->methodSection:Lorg/jf/dexlib2/writer/MethodSection;

    .line 79
    iput-object p6, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->protoSection:Lorg/jf/dexlib2/writer/ProtoSection;

    .line 80
    iput-object p7, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->methodHandleSection:Lorg/jf/dexlib2/writer/MethodHandleSection;

    .line 81
    iput-object p8, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->annotationSection:Lorg/jf/dexlib2/writer/AnnotationSection;

    return-void
.end method


# virtual methods
.method public writeAnnotation(Ljava/lang/Object;Ljava/util/Collection;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TTypeKey;",
            "Ljava/util/Collection<",
            "+TAnnotationElement;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    iget-object v0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    const/16 v1, 0x1d

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeEncodedValueHeader(II)V

    .line 89
    iget-object v0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    iget-object v1, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    invoke-interface {v1, p1}, Lorg/jf/dexlib2/writer/TypeSection;->getItemIndex(Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {v0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 90
    iget-object p1, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 92
    sget-object p1, Lorg/jf/dexlib2/base/BaseAnnotationElement;->BY_NAME:Ljava/util/Comparator;

    invoke-static {p2, p1}, Lorg/jf/util/collection/ListUtil;->sortedCopy(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    .line 94
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/jf/dexlib2/iface/AnnotationElement;

    .line 95
    iget-object v0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    iget-object v1, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    iget-object v2, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->annotationSection:Lorg/jf/dexlib2/writer/AnnotationSection;

    invoke-interface {v2, p2}, Lorg/jf/dexlib2/writer/AnnotationSection;->getElementName(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Lorg/jf/dexlib2/writer/StringSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 96
    iget-object v0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->annotationSection:Lorg/jf/dexlib2/writer/AnnotationSection;

    invoke-interface {v0, p2}, Lorg/jf/dexlib2/writer/AnnotationSection;->getElementValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p2}, Lorg/jf/dexlib2/writer/EncodedValueWriter;->writeEncodedValue(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public writeArray(Ljava/util/Collection;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+TEncodedValue;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    iget-object v0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    const/16 v1, 0x1c

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeEncodedValueHeader(II)V

    .line 102
    iget-object v0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 103
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 104
    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/writer/EncodedValueWriter;->writeEncodedValue(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public writeBoolean(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    iget-object p0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    const/16 v0, 0x1f

    invoke-virtual {p0, v0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeEncodedValueHeader(II)V

    return-void
.end method

.method public writeByte(B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    iget-object p0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeEncodedInt(II)V

    return-void
.end method

.method public writeChar(C)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 117
    iget-object p0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    const/4 v0, 0x3

    invoke-virtual {p0, v0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeEncodedUint(II)V

    return-void
.end method

.method public writeDouble(D)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 121
    iget-object p0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    const/16 v0, 0x11

    invoke-virtual {p0, v0, p1, p2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeEncodedDouble(ID)V

    return-void
.end method

.method protected abstract writeEncodedValue(Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TEncodedValue;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public writeEnum(Lorg/jf/dexlib2/iface/reference/FieldReference;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TFieldRefKey;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 125
    iget-object v0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->fieldSection:Lorg/jf/dexlib2/writer/FieldSection;

    invoke-interface {p0, p1}, Lorg/jf/dexlib2/writer/FieldSection;->getItemIndex(Ljava/lang/Object;)I

    move-result p0

    const/16 p1, 0x1b

    invoke-virtual {v0, p1, p0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeEncodedUint(II)V

    return-void
.end method

.method public writeField(Lorg/jf/dexlib2/iface/reference/FieldReference;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TFieldRefKey;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 129
    iget-object v0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->fieldSection:Lorg/jf/dexlib2/writer/FieldSection;

    invoke-interface {p0, p1}, Lorg/jf/dexlib2/writer/FieldSection;->getItemIndex(Ljava/lang/Object;)I

    move-result p0

    const/16 p1, 0x19

    invoke-virtual {v0, p1, p0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeEncodedUint(II)V

    return-void
.end method

.method public writeFloat(F)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 133
    iget-object p0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    const/16 v0, 0x10

    invoke-virtual {p0, v0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeEncodedFloat(IF)V

    return-void
.end method

.method public writeInt(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 137
    iget-object p0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    const/4 v0, 0x4

    invoke-virtual {p0, v0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeEncodedInt(II)V

    return-void
.end method

.method public writeLong(J)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 141
    iget-object p0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    const/4 v0, 0x6

    invoke-virtual {p0, v0, p1, p2}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeEncodedLong(IJ)V

    return-void
.end method

.method public writeMethod(Lorg/jf/dexlib2/iface/reference/MethodReference;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TMethodRefKey;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 145
    iget-object v0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->methodSection:Lorg/jf/dexlib2/writer/MethodSection;

    invoke-interface {p0, p1}, Lorg/jf/dexlib2/writer/MethodSection;->getItemIndex(Ljava/lang/Object;)I

    move-result p0

    const/16 p1, 0x1a

    invoke-virtual {v0, p1, p0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeEncodedUint(II)V

    return-void
.end method

.method public writeMethodHandle(Lorg/jf/dexlib2/iface/reference/MethodHandleReference;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TMethodHandleKey;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 169
    iget-object v0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->methodHandleSection:Lorg/jf/dexlib2/writer/MethodHandleSection;

    invoke-interface {p0, p1}, Lorg/jf/dexlib2/writer/MethodHandleSection;->getItemIndex(Ljava/lang/Object;)I

    move-result p0

    const/16 p1, 0x16

    invoke-virtual {v0, p1, p0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeEncodedUint(II)V

    return-void
.end method

.method public writeMethodType(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TProtoRefKey;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 165
    iget-object v0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->protoSection:Lorg/jf/dexlib2/writer/ProtoSection;

    invoke-interface {p0, p1}, Lorg/jf/dexlib2/writer/ProtoSection;->getItemIndex(Ljava/lang/Object;)I

    move-result p0

    const/16 p1, 0x15

    invoke-virtual {v0, p1, p0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeEncodedUint(II)V

    return-void
.end method

.method public writeNull()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 149
    iget-object p0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    const/16 v0, 0x1e

    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/writer/DexDataWriter;->write(I)V

    return-void
.end method

.method public writeShort(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 153
    iget-object p0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeEncodedInt(II)V

    return-void
.end method

.method public writeString(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TStringKey;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 157
    iget-object v0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->stringSection:Lorg/jf/dexlib2/writer/StringSection;

    invoke-interface {p0, p1}, Lorg/jf/dexlib2/writer/StringSection;->getItemIndex(Ljava/lang/Object;)I

    move-result p0

    const/16 p1, 0x17

    invoke-virtual {v0, p1, p0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeEncodedUint(II)V

    return-void
.end method

.method public writeType(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TTypeKey;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 161
    iget-object v0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->writer:Lorg/jf/dexlib2/writer/DexDataWriter;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/EncodedValueWriter;->typeSection:Lorg/jf/dexlib2/writer/TypeSection;

    invoke-interface {p0, p1}, Lorg/jf/dexlib2/writer/TypeSection;->getItemIndex(Ljava/lang/Object;)I

    move-result p0

    const/16 p1, 0x18

    invoke-virtual {v0, p1, p0}, Lorg/jf/dexlib2/writer/DexDataWriter;->writeEncodedUint(II)V

    return-void
.end method
