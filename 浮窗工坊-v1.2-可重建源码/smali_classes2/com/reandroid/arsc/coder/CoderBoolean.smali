.class public Lcom/reandroid/arsc/coder/CoderBoolean;
.super Lcom/reandroid/arsc/coder/Coder;
.source "CoderBoolean.java"


# static fields
.field public static final INS:Lcom/reandroid/arsc/coder/CoderBoolean;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 48
    new-instance v0, Lcom/reandroid/arsc/coder/CoderBoolean;

    invoke-direct {v0}, Lcom/reandroid/arsc/coder/CoderBoolean;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/coder/CoderBoolean;->INS:Lcom/reandroid/arsc/coder/CoderBoolean;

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

    const/16 p0, 0x66

    if-eq p1, p0, :cond_0

    const/16 p0, 0x74

    if-eq p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public decode(I)Ljava/lang/String;
    .locals 0

    if-nez p1, :cond_0

    .line 36
    const-string p0, "false"

    return-object p0

    :cond_0
    const-string p0, "true"

    return-object p0
.end method

.method public encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 1

    .line 25
    const-string p0, "true"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, -0x1

    goto :goto_0

    .line 27
    :cond_0
    const-string p0, "false"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x0

    .line 32
    :goto_0
    new-instance p1, Lcom/reandroid/arsc/coder/EncodeResult;

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->BOOLEAN:Lcom/reandroid/arsc/value/ValueType;

    invoke-direct {p1, v0, p0}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object p1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getValueType()Lcom/reandroid/arsc/value/ValueType;
    .locals 0

    .line 41
    sget-object p0, Lcom/reandroid/arsc/value/ValueType;->BOOLEAN:Lcom/reandroid/arsc/value/ValueType;

    return-object p0
.end method
