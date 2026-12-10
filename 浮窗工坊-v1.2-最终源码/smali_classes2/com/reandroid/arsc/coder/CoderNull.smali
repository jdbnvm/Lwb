.class public Lcom/reandroid/arsc/coder/CoderNull;
.super Lcom/reandroid/arsc/coder/Coder;
.source "CoderNull.java"


# static fields
.field public static final INS:Lcom/reandroid/arsc/coder/CoderNull;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 47
    new-instance v0, Lcom/reandroid/arsc/coder/CoderNull;

    invoke-direct {v0}, Lcom/reandroid/arsc/coder/CoderNull;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/coder/CoderNull;->INS:Lcom/reandroid/arsc/coder/CoderNull;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/reandroid/arsc/coder/Coder;-><init>()V

    return-void
.end method


# virtual methods
.method canStartWith(C)Z
    .locals 0

    const/16 p0, 0x40

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public decode(I)Ljava/lang/String;
    .locals 0

    if-nez p1, :cond_0

    .line 34
    const-string p0, "@null"

    return-object p0

    :cond_0
    const-string p0, "@empty"

    return-object p0
.end method

.method public encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 1

    .line 23
    const-string p0, "@null"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 24
    new-instance p0, Lcom/reandroid/arsc/coder/EncodeResult;

    sget-object p1, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object p0

    .line 26
    :cond_0
    const-string p0, "@empty"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 27
    new-instance p0, Lcom/reandroid/arsc/coder/EncodeResult;

    sget-object p1, Lcom/reandroid/arsc/value/ValueType;->NULL:Lcom/reandroid/arsc/value/ValueType;

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getValueType()Lcom/reandroid/arsc/value/ValueType;
    .locals 0

    .line 39
    sget-object p0, Lcom/reandroid/arsc/value/ValueType;->NULL:Lcom/reandroid/arsc/value/ValueType;

    return-object p0
.end method
