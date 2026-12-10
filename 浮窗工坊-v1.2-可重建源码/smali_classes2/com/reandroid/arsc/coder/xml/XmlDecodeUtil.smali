.class public Lcom/reandroid/arsc/coder/xml/XmlDecodeUtil;
.super Ljava/lang/Object;
.source "XmlDecodeUtil.java"


# static fields
.field static final INDENT_BAG:I = 0x4

.field static final INDENT_ENTRY:I = 0x2

.field static final INDENT_ROOT:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bagIndent(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x4

    .line 28
    invoke-static {p0, v0}, Lcom/reandroid/arsc/coder/xml/XmlDecodeUtil;->writeTagIndent(Lorg/xmlpull/v1/XmlSerializer;I)V

    return-void
.end method

.method public static entryIndent(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    .line 31
    invoke-static {p0, v0}, Lcom/reandroid/arsc/coder/xml/XmlDecodeUtil;->writeTagIndent(Lorg/xmlpull/v1/XmlSerializer;I)V

    return-void
.end method

.method public static rootIndent(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 25
    invoke-static {p0, v0}, Lcom/reandroid/arsc/coder/xml/XmlDecodeUtil;->writeTagIndent(Lorg/xmlpull/v1/XmlSerializer;I)V

    return-void
.end method

.method public static writeTagIndent(Lorg/xmlpull/v1/XmlSerializer;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-gez p1, :cond_0

    return-void

    .line 37
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_1

    const/16 v2, 0x20

    .line 40
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 42
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method
