.class public Lcom/reandroid/xml/XMLDebugStringBuilder;
.super Ljava/lang/Object;


# static fields
.field private static final MAX_INDENT:I = 0xa

.field private static final STRING_LIMIT:I = 0x12c


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addIndent(Ljava/lang/StringBuilder;)Ljava/lang/String;
    .locals 3

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    const/4 v2, 0x1

    if-le v0, v2, :cond_1

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_1
    const/16 v2, 0xa

    if-ge v0, v2, :cond_2

    const/16 v0, 0x20

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2
    return-object v1
.end method

.method private static appendDocDeclaration(Ljava/lang/StringBuilder;Lcom/reandroid/xml/XMLDocType;)V
    .locals 1

    invoke-static {p0}, Lcom/reandroid/xml/XMLDebugStringBuilder;->limitReached(Ljava/lang/StringBuilder;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "<!DOCTYPE "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLDocType;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ">\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method private static appendDocument(Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;Lcom/reandroid/xml/XMLDocument;)V
    .locals 3

    invoke-static {p1}, Lcom/reandroid/xml/XMLDebugStringBuilder;->limitReached(Ljava/lang/StringBuilder;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    invoke-static {p0}, Lcom/reandroid/xml/XMLDebugStringBuilder;->addIndent(Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/xml/XMLDocument;->getDeclaration()Lcom/reandroid/xml/XMLDocDeclaration;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/xml/XMLDocDeclaration;->isValid()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Lcom/reandroid/xml/XMLDocDeclaration;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    invoke-virtual {p2}, Lcom/reandroid/xml/XMLDocument;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {p1}, Lcom/reandroid/xml/XMLDebugStringBuilder;->limitReached(Ljava/lang/StringBuilder;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/xml/XMLNode;

    invoke-static {p0, p1, v0}, Lcom/reandroid/xml/XMLDebugStringBuilder;->appendNode(Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;Lcom/reandroid/xml/XMLNode;)V

    move v0, v1

    goto :goto_0

    :cond_2
    invoke-static {p0}, Lcom/reandroid/xml/XMLDebugStringBuilder;->subIndent(Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p0

    if-eqz v0, :cond_3

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    return-void
.end method

.method private static appendElement(Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;Lcom/reandroid/xml/XMLElement;)V
    .locals 8

    invoke-static {p1}, Lcom/reandroid/xml/XMLDebugStringBuilder;->limitReached(Ljava/lang/StringBuilder;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/reandroid/xml/XMLDebugStringBuilder;->addIndent(Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x3c

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Lcom/reandroid/xml/XMLElement;->getName(Z)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    const-string v1, "null"

    :cond_1
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/reandroid/xml/XMLElement;->getAttributes()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-static {p1}, Lcom/reandroid/xml/XMLDebugStringBuilder;->limitReached(Ljava/lang/StringBuilder;)Z

    move-result v3

    if-nez v3, :cond_2

    const/16 v3, 0x20

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_2
    invoke-virtual {p2}, Lcom/reandroid/xml/XMLElement;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/16 v6, 0x3e

    if-eqz v5, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/reandroid/xml/XMLNode;

    if-nez v3, :cond_3

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v3, v0

    move v4, v3

    :cond_3
    if-eqz v4, :cond_4

    instance-of v4, v5, Lcom/reandroid/xml/XMLText;

    :cond_4
    invoke-static {p1}, Lcom/reandroid/xml/XMLDebugStringBuilder;->limitReached(Ljava/lang/StringBuilder;)Z

    move-result v7

    if-nez v7, :cond_5

    invoke-static {p0, p1, v5}, Lcom/reandroid/xml/XMLDebugStringBuilder;->appendNode(Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;Lcom/reandroid/xml/XMLNode;)V

    goto :goto_1

    :cond_5
    invoke-static {p0}, Lcom/reandroid/xml/XMLDebugStringBuilder;->subIndent(Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2}, Lcom/reandroid/xml/XMLElement;->isVoidHtml()Z

    move-result p2

    if-nez p2, :cond_8

    if-eqz v3, :cond_7

    if-nez v4, :cond_6

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    const-string p0, "</"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void

    :cond_7
    const-string p0, "/>"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    :cond_8
    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void
.end method

.method private static appendNode(Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;Lcom/reandroid/xml/XMLNode;)V
    .locals 1

    invoke-static {p1}, Lcom/reandroid/xml/XMLDebugStringBuilder;->limitReached(Ljava/lang/StringBuilder;)Z

    move-result v0

    if-nez v0, :cond_4

    instance-of v0, p2, Lcom/reandroid/xml/XMLDocument;

    if-eqz v0, :cond_0

    check-cast p2, Lcom/reandroid/xml/XMLDocument;

    invoke-static {p0, p1, p2}, Lcom/reandroid/xml/XMLDebugStringBuilder;->appendDocument(Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;Lcom/reandroid/xml/XMLDocument;)V

    return-void

    :cond_0
    instance-of v0, p2, Lcom/reandroid/xml/XMLElement;

    if-eqz v0, :cond_1

    check-cast p2, Lcom/reandroid/xml/XMLElement;

    invoke-static {p0, p1, p2}, Lcom/reandroid/xml/XMLDebugStringBuilder;->appendElement(Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;Lcom/reandroid/xml/XMLElement;)V

    return-void

    :cond_1
    instance-of p0, p2, Lcom/reandroid/xml/XMLText;

    if-eqz p0, :cond_2

    check-cast p2, Lcom/reandroid/xml/XMLText;

    invoke-static {p1, p2}, Lcom/reandroid/xml/XMLDebugStringBuilder;->appendText(Ljava/lang/StringBuilder;Lcom/reandroid/xml/XMLText;)V

    return-void

    :cond_2
    instance-of p0, p2, Lcom/reandroid/xml/XMLDocType;

    if-eqz p0, :cond_3

    check-cast p2, Lcom/reandroid/xml/XMLDocType;

    invoke-static {p1, p2}, Lcom/reandroid/xml/XMLDebugStringBuilder;->appendDocDeclaration(Ljava/lang/StringBuilder;Lcom/reandroid/xml/XMLDocType;)V

    return-void

    :cond_3
    if-eqz p2, :cond_4

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :cond_4
    return-void
.end method

.method private static appendText(Ljava/lang/StringBuilder;Lcom/reandroid/xml/XMLText;)V
    .locals 3

    invoke-static {p0}, Lcom/reandroid/xml/XMLDebugStringBuilder;->limitReached(Ljava/lang/StringBuilder;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLText;->getText()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, "null"

    :cond_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    rsub-int v0, v0, 0x12c

    if-gtz v0, :cond_2

    :cond_1
    return-void

    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " ..."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_3
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public static build(Lcom/reandroid/xml/XMLNode;)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0, v1, p0}, Lcom/reandroid/xml/XMLDebugStringBuilder;->appendNode(Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;Lcom/reandroid/xml/XMLNode;)V

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static limitReached(Ljava/lang/StringBuilder;)Z
    .locals 1

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    const/16 v0, 0x12c

    if-lt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static subIndent(Ljava/lang/StringBuilder;)Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    :cond_1
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
