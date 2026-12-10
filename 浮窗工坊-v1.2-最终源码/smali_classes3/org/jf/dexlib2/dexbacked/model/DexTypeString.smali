.class public Lorg/jf/dexlib2/dexbacked/model/DexTypeString;
.super Ljava/lang/Object;
.source "DexTypeString.java"


# instance fields
.field private final dexString:Lorg/jf/dexlib2/dexbacked/model/DexString;

.field private final index:I


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/dexbacked/model/DexString;I)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/model/DexTypeString;->dexString:Lorg/jf/dexlib2/dexbacked/model/DexString;

    .line 24
    iput p2, p0, Lorg/jf/dexlib2/dexbacked/model/DexTypeString;->index:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 44
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 47
    check-cast p1, Lorg/jf/dexlib2/dexbacked/model/DexTypeString;

    .line 48
    iget v2, p0, Lorg/jf/dexlib2/dexbacked/model/DexTypeString;->index:I

    iget v3, p1, Lorg/jf/dexlib2/dexbacked/model/DexTypeString;->index:I

    if-ne v2, v3, :cond_1

    .line 49
    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/model/DexTypeString;->getDexString()Lorg/jf/dexlib2/dexbacked/model/DexString;

    move-result-object p1

    invoke-virtual {p1}, Lorg/jf/dexlib2/dexbacked/model/DexString;->getStringSection()Lorg/jf/dexlib2/dexbacked/model/DexStringSection;

    move-result-object p1

    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/model/DexTypeString;->dexString:Lorg/jf/dexlib2/dexbacked/model/DexString;

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/model/DexString;->getStringSection()Lorg/jf/dexlib2/dexbacked/model/DexStringSection;

    move-result-object p0

    if-ne p1, p0, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method getDexString()Lorg/jf/dexlib2/dexbacked/model/DexString;
    .locals 0

    .line 27
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/model/DexTypeString;->dexString:Lorg/jf/dexlib2/dexbacked/model/DexString;

    return-object p0
.end method

.method public getIndex()I
    .locals 0

    .line 30
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/model/DexTypeString;->index:I

    return p0
.end method

.method public getValue()Ljava/lang/String;
    .locals 0

    .line 33
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/model/DexTypeString;->dexString:Lorg/jf/dexlib2/dexbacked/model/DexString;

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/model/DexString;->getValue()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 53
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/model/DexTypeString;->index:I

    return p0
.end method

.method public setValue(Ljava/lang/String;)V
    .locals 0

    .line 36
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/model/DexTypeString;->dexString:Lorg/jf/dexlib2/dexbacked/model/DexString;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/model/DexString;->setValue(Ljava/lang/String;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 57
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/model/DexTypeString;->index:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/model/DexTypeString;->getValue()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
