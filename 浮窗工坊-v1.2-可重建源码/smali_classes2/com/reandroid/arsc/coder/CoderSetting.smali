.class public Lcom/reandroid/arsc/coder/CoderSetting;
.super Ljava/lang/Object;
.source "CoderSetting.java"


# instance fields
.field private logger:Lcom/reandroid/arsc/coder/xml/XmlCoderLogger;

.field private stringDecoder:Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Lcom/reandroid/arsc/coder/xml/RawXmlStringDecoder;

    invoke-direct {v0}, Lcom/reandroid/arsc/coder/xml/RawXmlStringDecoder;-><init>()V

    iput-object v0, p0, Lcom/reandroid/arsc/coder/CoderSetting;->stringDecoder:Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;

    return-void
.end method


# virtual methods
.method public getLogger()Lcom/reandroid/arsc/coder/xml/XmlCoderLogger;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/reandroid/arsc/coder/CoderSetting;->logger:Lcom/reandroid/arsc/coder/xml/XmlCoderLogger;

    return-object p0
.end method

.method public getStringDecoder()Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/reandroid/arsc/coder/CoderSetting;->stringDecoder:Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;

    return-object p0
.end method

.method public isAapt()Z
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/reandroid/arsc/coder/CoderSetting;->stringDecoder:Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;

    instance-of p0, p0, Lcom/reandroid/arsc/coder/xml/AaptXmlStringDecoder;

    return p0
.end method

.method public setLogger(Lcom/reandroid/arsc/coder/xml/XmlCoderLogger;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/reandroid/arsc/coder/CoderSetting;->logger:Lcom/reandroid/arsc/coder/xml/XmlCoderLogger;

    return-void
.end method

.method public setStringDecoder(Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 39
    iput-object p1, p0, Lcom/reandroid/arsc/coder/CoderSetting;->stringDecoder:Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;

    return-void

    .line 37
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null XmlStringDecoder"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
