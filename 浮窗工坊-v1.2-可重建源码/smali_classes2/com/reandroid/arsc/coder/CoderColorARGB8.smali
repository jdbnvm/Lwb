.class public Lcom/reandroid/arsc/coder/CoderColorARGB8;
.super Lcom/reandroid/arsc/coder/CoderColor;
.source "CoderColorARGB8.java"


# static fields
.field public static final INS:Lcom/reandroid/arsc/coder/CoderColorARGB8;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    new-instance v0, Lcom/reandroid/arsc/coder/CoderColorARGB8;

    invoke-direct {v0}, Lcom/reandroid/arsc/coder/CoderColorARGB8;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/coder/CoderColorARGB8;->INS:Lcom/reandroid/arsc/coder/CoderColorARGB8;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x9

    .line 22
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/coder/CoderColor;-><init>(I)V

    return-void
.end method


# virtual methods
.method public getValueType()Lcom/reandroid/arsc/value/ValueType;
    .locals 0

    .line 27
    sget-object p0, Lcom/reandroid/arsc/value/ValueType;->COLOR_ARGB8:Lcom/reandroid/arsc/value/ValueType;

    return-object p0
.end method
