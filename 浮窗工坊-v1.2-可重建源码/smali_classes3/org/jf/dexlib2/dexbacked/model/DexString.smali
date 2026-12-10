.class public Lorg/jf/dexlib2/dexbacked/model/DexString;
.super Ljava/lang/Object;
.source "DexString.java"


# instance fields
.field private final index:I

.field private final stringSection:Lorg/jf/dexlib2/dexbacked/model/DexStringSection;

.field private value:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/dexbacked/model/DexStringSection;ILjava/lang/String;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/model/DexString;->stringSection:Lorg/jf/dexlib2/dexbacked/model/DexStringSection;

    .line 25
    iput p2, p0, Lorg/jf/dexlib2/dexbacked/model/DexString;->index:I

    .line 26
    iput-object p3, p0, Lorg/jf/dexlib2/dexbacked/model/DexString;->value:Ljava/lang/String;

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

    .line 47
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 50
    check-cast p1, Lorg/jf/dexlib2/dexbacked/model/DexString;

    .line 51
    iget v2, p0, Lorg/jf/dexlib2/dexbacked/model/DexString;->index:I

    iget v3, p1, Lorg/jf/dexlib2/dexbacked/model/DexString;->index:I

    if-ne v2, v3, :cond_1

    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/model/DexString;->stringSection:Lorg/jf/dexlib2/dexbacked/model/DexStringSection;

    iget-object p1, p1, Lorg/jf/dexlib2/dexbacked/model/DexString;->stringSection:Lorg/jf/dexlib2/dexbacked/model/DexStringSection;

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public getIndex()I
    .locals 0

    .line 33
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/model/DexString;->index:I

    return p0
.end method

.method getStringSection()Lorg/jf/dexlib2/dexbacked/model/DexStringSection;
    .locals 0

    .line 30
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/model/DexString;->stringSection:Lorg/jf/dexlib2/dexbacked/model/DexStringSection;

    return-object p0
.end method

.method public getValue()Ljava/lang/String;
    .locals 0

    .line 36
    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/model/DexString;->value:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 55
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/model/DexString;->index:I

    return p0
.end method

.method public setValue(Ljava/lang/String;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/model/DexString;->value:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/model/DexString;->index:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/model/DexString;->value:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
