.class public Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;
.super Lorg/jf/dexlib2/base/reference/BaseCallSiteReference;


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

    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseCallSiteReference;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteOffset:I

    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    iput p2, p0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIndex:I

    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getCallSiteSection()Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object p1

    invoke-virtual {p1, p2}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;->getOffset(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIdOffset:I

    return-void
.end method

.method private getCallSiteIterator()Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;
    .locals 1

    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->getCallSiteOffset()I

    move-result p0

    invoke-static {v0, p0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->newOrEmpty(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;I)Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;

    move-result-object p0

    return-object p0
.end method

.method private getCallSiteOffset()I
    .locals 2

    iget v0, p0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteOffset:I

    if-gez v0, :cond_0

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

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->getCallSiteIterator()Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getItemCount()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_1

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getItemCount()I

    move-result v1

    if-eq v1, v2, :cond_0

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->skipNext()V

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->skipNext()V

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->skipNext()V

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getNextOrNull()Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object v1

    :goto_0
    if-eqz v1, :cond_0

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getNextOrNull()Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object v1

    goto :goto_0

    :cond_0
    return-object v0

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

    iget p0, p0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIndex:I

    return p0
.end method

.method public getMethodHandle()Lorg/jf/dexlib2/iface/reference/MethodHandleReference;
    .locals 3

    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->getCallSiteIterator()Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getItemCount()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_1

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getNextOrNull()Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object v0

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v1

    const/16 v2, 0x16

    if-ne v1, v2, :cond_0

    check-cast v0, Lorg/jf/dexlib2/iface/value/MethodHandleEncodedValue;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/value/MethodHandleEncodedValue;->getValue()Lorg/jf/dexlib2/iface/reference/MethodHandleReference;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v1, Lorg/jf/util/ExceptionWithContext;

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

    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->getCallSiteIterator()Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getItemCount()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_1

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->skipNext()V

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getNextOrNull()Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object v0

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v1

    const/16 v2, 0x17

    if-ne v1, v2, :cond_0

    check-cast v0, Lorg/jf/dexlib2/iface/value/StringEncodedValue;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/value/StringEncodedValue;->getValue()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v1, Lorg/jf/util/ExceptionWithContext;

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

    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->getCallSiteIterator()Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getItemCount()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_1

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->skipNext()V

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->skipNext()V

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getNextOrNull()Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object v0

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v1

    const/16 v2, 0x15

    if-ne v1, v2, :cond_0

    check-cast v0, Lorg/jf/dexlib2/iface/value/MethodTypeEncodedValue;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/value/MethodTypeEncodedValue;->getValue()Lorg/jf/dexlib2/iface/reference/MethodProtoReference;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v1, Lorg/jf/util/ExceptionWithContext;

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

    iget v0, p0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIndex:I

    if-ltz v0, :cond_0

    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getCallSiteSection()Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    return-void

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
