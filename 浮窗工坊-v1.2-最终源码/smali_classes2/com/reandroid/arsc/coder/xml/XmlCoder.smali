.class public Lcom/reandroid/arsc/coder/xml/XmlCoder;
.super Ljava/lang/Object;
.source "XmlCoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;,
        Lcom/reandroid/arsc/coder/xml/XmlCoder$BagRootAttribute;,
        Lcom/reandroid/arsc/coder/xml/XmlCoder$BagChild;,
        Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;
    }
.end annotation


# static fields
.field static final ATTR_formats:Ljava/lang/String; = "formats"

.field static final ATTR_name:Ljava/lang/String; = "name"

.field static final ATTR_parent:Ljava/lang/String; = "parent"

.field static final ATTR_quantity:Ljava/lang/String; = "quantity"

.field static final ATTR_type:Ljava/lang/String; = "type"

.field static final ATTR_value:Ljava/lang/String; = "value"

.field static final TAG_item:Ljava/lang/String; = "item"

.field private static sInstance:Lcom/reandroid/arsc/coder/xml/XmlCoder;


# instance fields
.field public final VALUES_XML:Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;

.field private setting:Lcom/reandroid/arsc/coder/CoderSetting;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-instance v0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;-><init>(Lcom/reandroid/arsc/coder/xml/XmlCoder;)V

    iput-object v0, p0, Lcom/reandroid/arsc/coder/xml/XmlCoder;->VALUES_XML:Lcom/reandroid/arsc/coder/xml/XmlCoder$ValuesXml;

    return-void
.end method

.method public static getInstance()Lcom/reandroid/arsc/coder/xml/XmlCoder;
    .locals 2

    .line 830
    sget-object v0, Lcom/reandroid/arsc/coder/xml/XmlCoder;->sInstance:Lcom/reandroid/arsc/coder/xml/XmlCoder;

    if-eqz v0, :cond_0

    return-object v0

    .line 833
    :cond_0
    const-class v0, Lcom/reandroid/arsc/coder/xml/XmlCoder;

    monitor-enter v0

    .line 834
    :try_start_0
    sget-object v1, Lcom/reandroid/arsc/coder/xml/XmlCoder;->sInstance:Lcom/reandroid/arsc/coder/xml/XmlCoder;

    if-nez v1, :cond_1

    .line 835
    new-instance v1, Lcom/reandroid/arsc/coder/xml/XmlCoder;

    invoke-direct {v1}, Lcom/reandroid/arsc/coder/xml/XmlCoder;-><init>()V

    sput-object v1, Lcom/reandroid/arsc/coder/xml/XmlCoder;->sInstance:Lcom/reandroid/arsc/coder/xml/XmlCoder;

    .line 837
    :cond_1
    monitor-exit v0

    return-object v1

    .line 838
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :catchall_0
    move-exception v1

    goto :goto_0
.end method


# virtual methods
.method public getLogger()Lcom/reandroid/arsc/coder/xml/XmlCoderLogger;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/xml/XmlCoder;->getSetting()Lcom/reandroid/arsc/coder/CoderSetting;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/CoderSetting;->getLogger()Lcom/reandroid/arsc/coder/xml/XmlCoderLogger;

    move-result-object p0

    return-object p0
.end method

.method public getSetting()Lcom/reandroid/arsc/coder/CoderSetting;
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/reandroid/arsc/coder/xml/XmlCoder;->setting:Lcom/reandroid/arsc/coder/CoderSetting;

    if-nez v0, :cond_0

    .line 69
    new-instance v0, Lcom/reandroid/arsc/coder/CoderSetting;

    invoke-direct {v0}, Lcom/reandroid/arsc/coder/CoderSetting;-><init>()V

    .line 70
    iput-object v0, p0, Lcom/reandroid/arsc/coder/xml/XmlCoder;->setting:Lcom/reandroid/arsc/coder/CoderSetting;

    :cond_0
    return-object v0
.end method

.method public getStringDecoder()Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;
    .locals 0

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/xml/XmlCoder;->getSetting()Lcom/reandroid/arsc/coder/CoderSetting;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/CoderSetting;->getStringDecoder()Lcom/reandroid/arsc/coder/xml/XmlStringDecoder;

    move-result-object p0

    return-object p0
.end method

.method public setLogger(Lcom/reandroid/arsc/coder/xml/XmlCoderLogger;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/xml/XmlCoder;->getSetting()Lcom/reandroid/arsc/coder/CoderSetting;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/coder/CoderSetting;->setLogger(Lcom/reandroid/arsc/coder/xml/XmlCoderLogger;)V

    return-void
.end method

.method public setSetting(Lcom/reandroid/arsc/coder/CoderSetting;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/reandroid/arsc/coder/xml/XmlCoder;->setting:Lcom/reandroid/arsc/coder/CoderSetting;

    return-void
.end method
