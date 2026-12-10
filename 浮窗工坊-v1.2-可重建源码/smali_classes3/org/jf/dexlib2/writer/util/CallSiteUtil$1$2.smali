.class Lorg/jf/dexlib2/writer/util/CallSiteUtil$1$2;
.super Lorg/jf/dexlib2/base/value/BaseMethodTypeEncodedValue;
.source "CallSiteUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/writer/util/CallSiteUtil$1;->getValue()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/dexlib2/writer/util/CallSiteUtil$1;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/writer/util/CallSiteUtil$1;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lorg/jf/dexlib2/writer/util/CallSiteUtil$1$2;->this$0:Lorg/jf/dexlib2/writer/util/CallSiteUtil$1;

    invoke-direct {p0}, Lorg/jf/dexlib2/base/value/BaseMethodTypeEncodedValue;-><init>()V

    return-void
.end method


# virtual methods
.method public getValue()Lorg/jf/dexlib2/iface/reference/MethodProtoReference;
    .locals 0

    .line 68
    iget-object p0, p0, Lorg/jf/dexlib2/writer/util/CallSiteUtil$1$2;->this$0:Lorg/jf/dexlib2/writer/util/CallSiteUtil$1;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/util/CallSiteUtil$1;->val$callSiteReference:Lorg/jf/dexlib2/iface/reference/CallSiteReference;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/CallSiteReference;->getMethodProto()Lorg/jf/dexlib2/iface/reference/MethodProtoReference;

    move-result-object p0

    return-object p0
.end method
