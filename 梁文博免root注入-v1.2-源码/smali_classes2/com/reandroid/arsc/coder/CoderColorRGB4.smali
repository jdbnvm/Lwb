.class public Lcom/reandroid/arsc/coder/CoderColorRGB4;
.super Lcom/reandroid/arsc/coder/CoderColor;


# static fields
.field public static final INS:Lcom/reandroid/arsc/coder/CoderColorRGB4;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/reandroid/arsc/coder/CoderColorRGB4;

    invoke-direct {v0}, Lcom/reandroid/arsc/coder/CoderColorRGB4;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/coder/CoderColorRGB4;->INS:Lcom/reandroid/arsc/coder/CoderColorRGB4;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/coder/CoderColor;-><init>(I)V

    return-void
.end method


# virtual methods
.method public getValueType()Lcom/reandroid/arsc/value/ValueType;
    .locals 0

    sget-object p0, Lcom/reandroid/arsc/value/ValueType;->COLOR_RGB4:Lcom/reandroid/arsc/value/ValueType;

    return-object p0
.end method
