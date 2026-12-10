.class public Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;
.super Lorg/jf/dexlib2/base/reference/BaseCallSiteReference;
.source "DexBackedCallSiteReference.java"


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field public final callSiteIdOffset:I

.field public final callSiteIndex:I

.field private callSiteOffset:I

.field public final dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;I)V
    .locals 1

    .line 57
    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseCallSiteReference;-><init>()V

    const/4 v0, -0x1

    .line 55
    iput v0, p0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteOffset:I

    .line 58
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    .line 59
    iput p2, p0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIndex:I

    .line 60
    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getCallSiteSection()Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object p1

    invoke-virtual {p1, p2}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;->getOffset(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIdOffset:I

    return-void
.end method

.method private getCallSiteIterator()Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;
    .locals 1

    .line 156
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->getCallSiteOffset()I

    move-result p0

    invoke-static {v0, p0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->newOrEmpty(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;I)Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;

    move-result-object p0

    return-object p0
.end method

.method private getCallSiteOffset()I
    .locals 2

    .line 160
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteOffset:I

    if-gez v0, :cond_0

    .line 161
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIdOffset:I

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v0

    iput v0, p0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteOffset:I

    :cond_0
    return v0
.end method


# virtual methods
.method public getExtraArguments()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/iface/value/EncodedValue;",
            ">;"
        }
    .end annotation

    .line 133
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 135
    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->getCallSiteIterator()Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;

    move-result-object p0

    .line 136
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getItemCount()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_1

    .line 139
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getItemCount()I

    move-result v1

    if-eq v1, v2, :cond_0

    .line 143
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->skipNext()V

    .line 144
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->skipNext()V

    .line 145
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->skipNext()V

    .line 147
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getNextOrNull()Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object v1

    :goto_0
    if-eqz v1, :cond_0

    .line 149
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 150
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getNextOrNull()Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object v1

    goto :goto_0

    :cond_0
    return-object v0

    .line 137
    :cond_1
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "Invalid call site item: must contain at least 3 entries."

    invoke-direct {p0, v1, v0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method public getIndex()I
    .locals 0

    .line 70
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIndex:I

    return p0
.end method

.method public getMethodHandle()Lorg/jf/dexlib2/iface/reference/MethodHandleReference;
    .locals 3

    .line 76
    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->getCallSiteIterator()Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;

    move-result-object v0

    .line 77
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getItemCount()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_1

    .line 81
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getNextOrNull()Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object v0

    .line 83
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v1

    const/16 v2, 0x16

    if-ne v1, v2, :cond_0

    .line 88
    check-cast v0, Lorg/jf/dexlib2/iface/value/MethodHandleEncodedValue;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/value/MethodHandleEncodedValue;->getValue()Lorg/jf/dexlib2/iface/reference/MethodHandleReference;

    move-result-object p0

    return-object p0

    .line 84
    :cond_0
    new-instance v1, Lorg/jf/util/ExceptionWithContext;

    .line 86
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIndex:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid encoded value type (%d) for the first item in call site %d"

    invoke-direct {v1, v0, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v1

    .line 78
    :cond_1
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "Invalid call site item: must contain at least 3 entries."

    invoke-direct {p0, v1, v0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method public getMethodName()Ljava/lang/String;
    .locals 3

    .line 94
    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->getCallSiteIterator()Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;

    move-result-object v0

    .line 95
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getItemCount()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_1

    .line 99
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->skipNext()V

    .line 100
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getNextOrNull()Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object v0

    .line 102
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v1

    const/16 v2, 0x17

    if-ne v1, v2, :cond_0

    .line 107
    check-cast v0, Lorg/jf/dexlib2/iface/value/StringEncodedValue;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/value/StringEncodedValue;->getValue()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 103
    :cond_0
    new-instance v1, Lorg/jf/util/ExceptionWithContext;

    .line 105
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIndex:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid encoded value type (%d) for the second item in call site %d"

    invoke-direct {v1, v0, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v1

    .line 96
    :cond_1
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "Invalid call site item: must contain at least 3 entries."

    invoke-direct {p0, v1, v0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method public getMethodProto()Lorg/jf/dexlib2/iface/reference/MethodProtoReference;
    .locals 3

    .line 113
    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->getCallSiteIterator()Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;

    move-result-object v0

    .line 114
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getItemCount()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_1

    .line 118
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->skipNext()V

    .line 119
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->skipNext()V

    .line 120
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getNextOrNull()Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object v0

    .line 122
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v1

    const/16 v2, 0x15

    if-ne v1, v2, :cond_0

    .line 127
    check-cast v0, Lorg/jf/dexlib2/iface/value/MethodTypeEncodedValue;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/value/MethodTypeEncodedValue;->getValue()Lorg/jf/dexlib2/iface/reference/MethodProtoReference;

    move-result-object p0

    return-object p0

    .line 123
    :cond_0
    new-instance v1, Lorg/jf/util/ExceptionWithContext;

    .line 125
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIndex:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid encoded value type (%d) for the second item in call site %d"

    invoke-direct {v1, v0, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v1

    .line 115
    :cond_1
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "Invalid call site item: must contain at least 3 entries."

    invoke-direct {p0, v1, v0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 66
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIndex:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "call_site_%d"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public validateReference()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jf/dexlib2/iface/reference/Reference$InvalidReferenceException;
        }
    .end annotation

    .line 168
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIndex:I

    if-ltz v0, :cond_0

    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getCallSiteSection()Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    return-void

    .line 169
    :cond_0
    new-instance v0, Lorg/jf/dexlib2/iface/reference/Reference$InvalidReferenceException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "callsite@"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIndex:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/iface/reference/Reference$InvalidReferenceException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
