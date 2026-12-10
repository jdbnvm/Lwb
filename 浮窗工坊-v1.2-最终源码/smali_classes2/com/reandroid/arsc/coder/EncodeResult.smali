.class public Lcom/reandroid/arsc/coder/EncodeResult;
.super Ljava/lang/Object;
.source "EncodeResult.java"


# static fields
.field public static final RESOURCE_NOT_FOUND:Lcom/reandroid/arsc/coder/EncodeResult;


# instance fields
.field private final error:Ljava/lang/String;

.field public final value:I

.field public final valueType:Lcom/reandroid/arsc/value/ValueType;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 76
    new-instance v0, Lcom/reandroid/arsc/coder/EncodeResult;

    const-string v1, "RESOURCE NOT FOUND"

    invoke-direct {v0, v1}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/arsc/coder/EncodeResult;->RESOURCE_NOT_FOUND:Lcom/reandroid/arsc/coder/EncodeResult;

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/arsc/value/ValueType;I)V
    .locals 1

    const/4 v0, 0x0

    .line 34
    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Lcom/reandroid/arsc/value/ValueType;ILjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/arsc/value/ValueType;ILjava/lang/String;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/reandroid/arsc/coder/EncodeResult;->valueType:Lcom/reandroid/arsc/value/ValueType;

    .line 30
    iput p2, p0, Lcom/reandroid/arsc/coder/EncodeResult;->value:I

    .line 31
    iput-object p3, p0, Lcom/reandroid/arsc/coder/EncodeResult;->error:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 37
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->NULL:Lcom/reandroid/arsc/value/ValueType;

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1, p1}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Lcom/reandroid/arsc/value/ValueType;ILjava/lang/String;)V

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

    if-eqz p1, :cond_3

    .line 50
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_3

    .line 53
    check-cast p1, Lcom/reandroid/arsc/coder/EncodeResult;

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/EncodeResult;->getError()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 56
    invoke-virtual {p1}, Lcom/reandroid/arsc/coder/EncodeResult;->getError()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 58
    :cond_1
    invoke-virtual {p1}, Lcom/reandroid/arsc/coder/EncodeResult;->getError()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    return v1

    .line 61
    :cond_2
    iget v2, p0, Lcom/reandroid/arsc/coder/EncodeResult;->value:I

    iget v3, p1, Lcom/reandroid/arsc/coder/EncodeResult;->value:I

    if-ne v2, v3, :cond_3

    iget-object p0, p0, Lcom/reandroid/arsc/coder/EncodeResult;->valueType:Lcom/reandroid/arsc/value/ValueType;

    iget-object p1, p1, Lcom/reandroid/arsc/coder/EncodeResult;->valueType:Lcom/reandroid/arsc/value/ValueType;

    if-ne p0, p1, :cond_3

    return v0

    :cond_3
    return v1
.end method

.method public getError()Ljava/lang/String;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/reandroid/arsc/coder/EncodeResult;->error:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 2

    .line 65
    iget-object v0, p0, Lcom/reandroid/arsc/coder/EncodeResult;->valueType:Lcom/reandroid/arsc/value/ValueType;

    iget v1, p0, Lcom/reandroid/arsc/coder/EncodeResult;->value:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/EncodeResult;->getError()Ljava/lang/String;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isError()Z
    .locals 0

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/EncodeResult;->getError()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/EncodeResult;->getError()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 73
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/reandroid/arsc/coder/EncodeResult;->valueType:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p0, p0, Lcom/reandroid/arsc/coder/EncodeResult;->value:I

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
