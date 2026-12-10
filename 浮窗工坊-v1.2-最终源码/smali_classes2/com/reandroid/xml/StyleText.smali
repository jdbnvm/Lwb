.class public Lcom/reandroid/xml/StyleText;
.super Lcom/reandroid/xml/XMLText;
.source "StyleText.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    const-string v0, ""

    invoke-direct {p0, v0}, Lcom/reandroid/xml/XMLText;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getLength()I
    .locals 0

    .line 31
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleText;->getTextLength()I

    move-result p0

    return p0
.end method

.method public getTextLength()I
    .locals 0

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/xml/StyleText;->getText()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 37
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isIndent()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method writeStyledText(Ljava/lang/Appendable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 27
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/StyleText;->getText(Z)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    return-void
.end method
