.class Lorg/jf/baksmali/BaksmaliOptions$1;
.super Lorg/xml/sax/helpers/DefaultHandler;
.source "BaksmaliOptions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/baksmali/BaksmaliOptions;->loadResourceIds(Ljava/util/Map;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/baksmali/BaksmaliOptions;

.field final synthetic val$prefix:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/jf/baksmali/BaksmaliOptions;Ljava/lang/String;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lorg/jf/baksmali/BaksmaliOptions$1;->this$0:Lorg/jf/baksmali/BaksmaliOptions;

    iput-object p2, p0, Lorg/jf/baksmali/BaksmaliOptions$1;->val$prefix:Ljava/lang/String;

    invoke-direct {p0}, Lorg/xml/sax/helpers/DefaultHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    .line 119
    const-string p1, "public"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 120
    const-string p1, "type"

    invoke-interface {p4, p1}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 121
    const-string p2, "name"

    invoke-interface {p4, p2}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/16 p3, 0x2e

    const/16 v0, 0x5f

    invoke-virtual {p2, p3, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p2

    .line 122
    const-string p3, "id"

    invoke-interface {p4, p3}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Ljava/lang/Integer;->decode(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p3

    .line 123
    iget-object p4, p0, Lorg/jf/baksmali/BaksmaliOptions$1;->val$prefix:Ljava/lang/String;

    filled-new-array {p4, p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 124
    const-string p2, "%s.%s.%s"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 125
    iget-object p0, p0, Lorg/jf/baksmali/BaksmaliOptions$1;->this$0:Lorg/jf/baksmali/BaksmaliOptions;

    iget-object p0, p0, Lorg/jf/baksmali/BaksmaliOptions;->resourceIds:Ljava/util/Map;

    invoke-interface {p0, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method
