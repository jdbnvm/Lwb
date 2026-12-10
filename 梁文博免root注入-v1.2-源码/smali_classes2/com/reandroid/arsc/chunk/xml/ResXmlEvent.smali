.class public Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;
.super Ljava/lang/Object;


# static fields
.field public static final CDSECT:I

.field public static final COMMENT:I

.field public static final DOCDECL:I

.field public static final END_DOCUMENT:I

.field public static final END_TAG:I

.field public static final ENTITY_REF:I

.field public static final IGNORABLE_WHITESPACE:I

.field public static final PROCESSING_INSTRUCTION:I

.field public static final START_DOCUMENT:I

.field public static final START_TAG:I

.field public static final TEXT:I


# instance fields
.field private final type:I

.field private final xmlNode:Lcom/reandroid/arsc/chunk/xml/ResXmlNode;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->START_DOCUMENT:I

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->END_DOCUMENT:I

    const/4 v0, 0x2

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->START_TAG:I

    const/4 v0, 0x3

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->END_TAG:I

    const/4 v0, 0x4

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->TEXT:I

    const/4 v0, 0x5

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->CDSECT:I

    const/4 v0, 0x6

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->ENTITY_REF:I

    const/4 v0, 0x7

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->IGNORABLE_WHITESPACE:I

    const/16 v0, 0x8

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->PROCESSING_INSTRUCTION:I

    const/16 v0, 0x9

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->COMMENT:I

    const/16 v0, 0xa

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->DOCDECL:I

    return-void
.end method

.method public constructor <init>(ILcom/reandroid/arsc/chunk/xml/ResXmlNode;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->type:I

    iput-object p2, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->xmlNode:Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    return-void
.end method

.method public static comment(Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;)Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->getComment()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$3;

    sget v1, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->COMMENT:I

    invoke-direct {v0, v1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$3;-><init>(ILcom/reandroid/arsc/chunk/xml/ResXmlNode;)V

    return-object v0
.end method

.method public static endComment(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getEndComment()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$2;

    sget v1, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->COMMENT:I

    invoke-direct {v0, v1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$2;-><init>(ILcom/reandroid/arsc/chunk/xml/ResXmlNode;)V

    return-object v0
.end method

.method public static endDocument(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;)Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;
    .locals 2

    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$8;

    sget v1, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->END_DOCUMENT:I

    invoke-direct {v0, v1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$8;-><init>(ILcom/reandroid/arsc/chunk/xml/ResXmlNode;)V

    return-object v0
.end method

.method public static endTag(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;
    .locals 2

    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$5;

    sget v1, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->END_TAG:I

    invoke-direct {v0, v1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$5;-><init>(ILcom/reandroid/arsc/chunk/xml/ResXmlNode;)V

    return-object v0
.end method

.method public static startComment(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getStartComment()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$1;

    sget v1, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->COMMENT:I

    invoke-direct {v0, v1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$1;-><init>(ILcom/reandroid/arsc/chunk/xml/ResXmlNode;)V

    return-object v0
.end method

.method public static startDocument(Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;)Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;
    .locals 2

    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$7;

    sget v1, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->START_DOCUMENT:I

    invoke-direct {v0, v1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$7;-><init>(ILcom/reandroid/arsc/chunk/xml/ResXmlNode;)V

    return-object v0
.end method

.method public static startTag(Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;
    .locals 2

    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$4;

    sget v1, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->START_TAG:I

    invoke-direct {v0, v1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$4;-><init>(ILcom/reandroid/arsc/chunk/xml/ResXmlNode;)V

    return-object v0
.end method

.method public static text(Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;)Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->isIndent()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$6;

    sget v1, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->TEXT:I

    invoke-direct {v0, v1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent$6;-><init>(ILcom/reandroid/arsc/chunk/xml/ResXmlNode;)V

    return-object v0
.end method


# virtual methods
.method public getDepth()I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->getXmlNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->getDepth()I

    move-result p0

    return p0
.end method

.method public getEventName()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->getType()I

    move-result p0

    sget-object v0, Lorg/xmlpull/v1/XmlPullParser;->TYPES:[Ljava/lang/String;

    if-ltz p0, :cond_0

    array-length v1, v0

    if-ge p0, v1, :cond_0

    aget-object p0, v0, p0

    return-object p0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unknown-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getLineNumber()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getText()Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getType()I
    .locals 0

    iget p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->type:I

    return p0
.end method

.method public getXmlNode()Lcom/reandroid/arsc/chunk/xml/ResXmlNode;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->xmlNode:Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->getText()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x64

    if-le v1, v2, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ..."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;->getEventName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " {"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "} "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
