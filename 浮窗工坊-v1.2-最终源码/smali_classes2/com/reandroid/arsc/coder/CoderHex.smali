.class public Lcom/reandroid/arsc/coder/CoderHex;
.super Lcom/reandroid/arsc/coder/Coder;
.source "CoderHex.java"


# static fields
.field public static final INS:Lcom/reandroid/arsc/coder/CoderHex;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 56
    new-instance v0, Lcom/reandroid/arsc/coder/CoderHex;

    invoke-direct {v0}, Lcom/reandroid/arsc/coder/CoderHex;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/coder/CoderHex;->INS:Lcom/reandroid/arsc/coder/CoderHex;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/reandroid/arsc/coder/Coder;-><init>()V

    return-void
.end method


# virtual methods
.method canStartWith(C)Z
    .locals 0

    const/16 p0, 0x30

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public decode(I)Ljava/lang/String;
    .locals 0

    .line 45
    invoke-static {p1}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 2

    .line 25
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    const/4 v0, 0x3

    const/4 v1, 0x0

    if-lt p0, v0, :cond_3

    const/16 v0, 0xa

    if-gt p0, v0, :cond_3

    const/4 p0, 0x1

    .line 29
    invoke-virtual {p1, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v0, 0x78

    if-eq p0, v0, :cond_1

    const/16 v0, 0x58

    if-eq p0, v0, :cond_0

    return-object v1

    .line 34
    :cond_0
    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->toLowercase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 36
    :cond_1
    invoke-static {p1}, Lcom/reandroid/arsc/coder/CoderHex;->parseHex(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    if-nez p0, :cond_2

    return-object v1

    .line 40
    :cond_2
    new-instance p1, Lcom/reandroid/arsc/coder/EncodeResult;

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->HEX:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-direct {p1, v0, p0}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object p1

    :cond_3
    return-object v1
.end method

.method public getValueType()Lcom/reandroid/arsc/value/ValueType;
    .locals 0

    .line 49
    sget-object p0, Lcom/reandroid/arsc/value/ValueType;->HEX:Lcom/reandroid/arsc/value/ValueType;

    return-object p0
.end method
