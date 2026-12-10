.class public Lcom/reandroid/xml/XMLPath;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/function/Predicate;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/xml/XMLPath$InvalidPathException;,
        Lcom/reandroid/xml/XMLPath$CombinedPath;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Predicate<",
        "Lcom/reandroid/xml/base/NamedNode;",
        ">;"
    }
.end annotation


# static fields
.field public static final ANY_ELEMENT_PATH:Ljava/lang/String;

.field public static final ANY_NAME:Ljava/lang/String;

.field public static final TYPE_ATTRIBUTE:I

.field public static final TYPE_ELEMENT:I

.field private static final TYPE_UNKNOWN:I


# instance fields
.field private final name:Ljava/lang/String;

.field private final nameId:I

.field private final parent:Lcom/reandroid/xml/XMLPath;

.field private final type:I

.field private final value:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, -0x1

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/xml/XMLPath;->TYPE_UNKNOWN:I

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/xml/XMLPath;->TYPE_ELEMENT:I

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/xml/XMLPath;->TYPE_ATTRIBUTE:I

    const-string v0, "*"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/xml/XMLPath;->ANY_NAME:Ljava/lang/String;

    const-string v0, "**"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/xml/XMLPath;->ANY_ELEMENT_PATH:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;II)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/xml/XMLPath$InvalidPathException;
        }
    .end annotation

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/reandroid/xml/XMLPath;-><init>(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;IILjava/lang/Object;)V

    return-void
.end method

.method constructor <init>(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;IILjava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/xml/XMLPath$InvalidPathException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/xml/XMLPath;->parent:Lcom/reandroid/xml/XMLPath;

    iput-object p2, p0, Lcom/reandroid/xml/XMLPath;->name:Ljava/lang/String;

    iput p3, p0, Lcom/reandroid/xml/XMLPath;->nameId:I

    iput p4, p0, Lcom/reandroid/xml/XMLPath;->type:I

    iput-object p5, p0, Lcom/reandroid/xml/XMLPath;->value:Ljava/lang/Object;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLPath;->type()I

    move-result p0

    sget p1, Lcom/reandroid/xml/XMLPath;->TYPE_ATTRIBUTE:I

    if-ne p0, p1, :cond_0

    new-instance p0, Lcom/reandroid/xml/XMLPath$InvalidPathException;

    const-string p1, "Attribute can not have child"

    invoke-direct {p0, p1}, Lcom/reandroid/xml/XMLPath$InvalidPathException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    return-void
.end method

.method private constructor <init>(Lcom/reandroid/xml/base/NamedNode;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-interface {p1}, Lcom/reandroid/xml/base/NamedNode;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/reandroid/xml/XMLPath;->name:Ljava/lang/String;

    sget v0, Lcom/reandroid/xml/XMLPath;->TYPE_UNKNOWN:I

    instance-of v1, p1, Lcom/reandroid/xml/base/Attribute;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    sget v0, Lcom/reandroid/xml/XMLPath;->TYPE_ATTRIBUTE:I

    check-cast p1, Lcom/reandroid/xml/base/Attribute;

    invoke-interface {p1}, Lcom/reandroid/xml/base/Attribute;->getParentNode()Lcom/reandroid/xml/base/Element;

    move-result-object v1

    invoke-interface {p1}, Lcom/reandroid/xml/base/Attribute;->getNameId()I

    move-result p1

    goto :goto_1

    :cond_0
    instance-of v1, p1, Lcom/reandroid/xml/base/Element;

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    sget v0, Lcom/reandroid/xml/XMLPath;->TYPE_ELEMENT:I

    check-cast p1, Lcom/reandroid/xml/base/Element;

    invoke-interface {p1}, Lcom/reandroid/xml/base/Element;->getParentNode()Lcom/reandroid/xml/base/Node;

    move-result-object p1

    instance-of v1, p1, Lcom/reandroid/xml/base/Element;

    if-eqz v1, :cond_1

    move-object v1, p1

    check-cast v1, Lcom/reandroid/xml/base/Element;

    goto :goto_0

    :cond_1
    move-object v1, v2

    :goto_0
    move p1, v3

    :goto_1
    if-eqz v1, :cond_2

    new-instance v3, Lcom/reandroid/xml/XMLPath;

    invoke-direct {v3, v1}, Lcom/reandroid/xml/XMLPath;-><init>(Lcom/reandroid/xml/base/NamedNode;)V

    goto :goto_2

    :cond_2
    move-object v3, v2

    :goto_2
    iput-object v3, p0, Lcom/reandroid/xml/XMLPath;->parent:Lcom/reandroid/xml/XMLPath;

    iput v0, p0, Lcom/reandroid/xml/XMLPath;->type:I

    iput p1, p0, Lcom/reandroid/xml/XMLPath;->nameId:I

    iput-object v2, p0, Lcom/reandroid/xml/XMLPath;->value:Ljava/lang/Object;

    return-void
.end method

.method public static compile(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/xml/XMLPath$InvalidPathException;
        }
    .end annotation

    invoke-static {p0, p1}, Lcom/reandroid/xml/XMLPath;->parse(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    return-object p0
.end method

.method public static compile(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/xml/XMLPath$InvalidPathException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-static {v0, p0}, Lcom/reandroid/xml/XMLPath;->parse(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    return-object p0
.end method

.method private static containsIllegalChars(Ljava/lang/String;)Z
    .locals 1

    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_0

    const/16 v0, 0x3b

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    if-gez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private static decodeNameId(Ljava/lang/String;)I
    .locals 4

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x40

    if-eq v1, v2, :cond_0

    return v0

    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :try_start_0
    invoke-static {p0}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    long-to-int p0, v0

    return p0

    :catch_0
    move-exception v0

    new-instance v1, Lcom/reandroid/xml/XMLPath$InvalidPathException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid name id: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Lcom/reandroid/xml/XMLPath$InvalidPathException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method static decodeValue(Ljava/lang/String;)Ljava/lang/Object;
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    return-object v0

    :cond_1
    const/4 v2, 0x1

    if-le v1, v2, :cond_2

    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x22

    if-ne v3, v4, :cond_2

    sub-int/2addr v1, v2

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const-string v1, "true"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    :cond_3
    const-string v1, "false"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0

    :cond_4
    const-string v1, "f"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    :try_start_0
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object v0

    :cond_5
    const-string v1, "0x"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    :try_start_1
    invoke-static {p0}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Long;->intValue()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    return-object p0

    :catch_1
    :cond_6
    return-object v0
.end method

.method static encodeId(I)Ljava/lang/String;
    .locals 4

    int-to-long v0, p0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "@0x"

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static encodeValue(Ljava/lang/StringBuilder;Ljava/lang/Object;)V
    .locals 1

    if-eqz p1, :cond_3

    const/16 v0, 0x3d

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    return-void

    :cond_0
    instance-of v0, p1, Ljava/lang/Float;

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p1, 0x66

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void

    :cond_1
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_2

    const/16 v0, 0x22

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void

    :cond_2
    instance-of v0, p1, Ljava/lang/Number;

    if-eqz v0, :cond_3

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :cond_3
    return-void
.end method

.method private static getParentNode(Lcom/reandroid/xml/base/NamedNode;)Lcom/reandroid/xml/base/NamedNode;
    .locals 2

    instance-of v0, p0, Lcom/reandroid/xml/base/Element;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    check-cast p0, Lcom/reandroid/xml/base/Element;

    invoke-interface {p0}, Lcom/reandroid/xml/base/Element;->getParentNode()Lcom/reandroid/xml/base/Node;

    move-result-object p0

    instance-of v0, p0, Lcom/reandroid/xml/base/Element;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/reandroid/xml/base/NamedNode;

    return-object p0

    :cond_0
    return-object v1

    :cond_1
    instance-of v0, p0, Lcom/reandroid/xml/base/Attribute;

    if-eqz v0, :cond_2

    check-cast p0, Lcom/reandroid/xml/base/Attribute;

    invoke-interface {p0}, Lcom/reandroid/xml/base/Attribute;->getParentNode()Lcom/reandroid/xml/base/Element;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v1
.end method

.method private static getSeparator(I)Ljava/lang/String;
    .locals 1

    sget v0, Lcom/reandroid/xml/XMLPath;->TYPE_ATTRIBUTE:I

    if-ne p0, v0, :cond_0

    const-string p0, ";"

    return-object p0

    :cond_0
    const-string p0, "/"

    return-object p0
.end method

.method public static newElement(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/xml/XMLPath$InvalidPathException;
        }
    .end annotation

    invoke-static {p0}, Lcom/reandroid/xml/XMLPath;->validateSimpleName(Ljava/lang/String;)V

    new-instance v0, Lcom/reandroid/xml/XMLPath;

    sget v4, Lcom/reandroid/xml/XMLPath;->TYPE_ELEMENT:I

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v3, 0x0

    move-object v2, p0

    invoke-direct/range {v0 .. v5}, Lcom/reandroid/xml/XMLPath;-><init>(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;IILjava/lang/Object;)V

    return-object v0
.end method

.method public static of(Lcom/reandroid/xml/base/NamedNode;)Lcom/reandroid/xml/XMLPath;
    .locals 1

    new-instance v0, Lcom/reandroid/xml/XMLPath;

    invoke-direct {v0, p0}, Lcom/reandroid/xml/XMLPath;-><init>(Lcom/reandroid/xml/base/NamedNode;)V

    return-object v0
.end method

.method private static parse(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/xml/XMLPath$InvalidPathException;
        }
    .end annotation

    sget v0, Lcom/reandroid/xml/XMLPath;->TYPE_ATTRIBUTE:I

    const/16 v1, 0x3b

    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-gez v1, :cond_0

    const/16 v0, 0x2f

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    sget v0, Lcom/reandroid/xml/XMLPath;->TYPE_ELEMENT:I

    :cond_0
    move v6, v0

    if-ltz v1, :cond_7

    add-int/lit8 v0, v1, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/4 v8, 0x0

    if-lez v1, :cond_1

    invoke-virtual {p1, v8, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/xml/XMLPath;->parse(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    :cond_1
    move-object v3, p0

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lcom/reandroid/xml/XMLPath;->isAttribute()Z

    move-result p0

    if-eqz p0, :cond_2

    new-instance p0, Lcom/reandroid/xml/XMLPath$InvalidPathException;

    const-string p1, "Attribute can not have child"

    invoke-direct {p0, p1}, Lcom/reandroid/xml/XMLPath$InvalidPathException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    const/16 p0, 0x7c

    invoke-virtual {v0, p0}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    const/4 v1, 0x0

    const/16 v9, 0x3d

    if-lez p1, :cond_5

    invoke-static {v0, p0}, Lcom/reandroid/utils/StringsUtil;->split(Ljava/lang/String;C)[Ljava/lang/String;

    move-result-object p0

    array-length p1, p0

    new-array v0, p1, [Lcom/reandroid/xml/XMLPath;

    move v10, v8

    :goto_0
    if-ge v10, p1, :cond_4

    aget-object v2, p0, v10

    invoke-virtual {v2, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-lez v4, :cond_3

    add-int/lit8 v5, v4, 0x1

    invoke-virtual {v2, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v8, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_3
    move-object v5, v1

    :goto_1
    move-object v4, v2

    new-instance v2, Lcom/reandroid/xml/XMLPath;

    move-object v7, v5

    invoke-static {v4}, Lcom/reandroid/xml/XMLPath;->decodeNameId(Ljava/lang/String;)I

    move-result v5

    invoke-static {v7}, Lcom/reandroid/xml/XMLPath;->decodeValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-direct/range {v2 .. v7}, Lcom/reandroid/xml/XMLPath;-><init>(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;IILjava/lang/Object;)V

    aput-object v2, v0, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_4
    invoke-static {v0}, Lcom/reandroid/xml/XMLPath$CombinedPath;->combined([Lcom/reandroid/xml/XMLPath;)Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    return-object p0

    :cond_5
    invoke-virtual {v0, v9}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    if-lez p0, :cond_6

    add-int/lit8 p1, p0, 0x1

    invoke-virtual {v0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v8, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_6
    move-object v4, v0

    new-instance v2, Lcom/reandroid/xml/XMLPath;

    invoke-static {v4}, Lcom/reandroid/xml/XMLPath;->decodeNameId(Ljava/lang/String;)I

    move-result v5

    invoke-static {v1}, Lcom/reandroid/xml/XMLPath;->decodeValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-direct/range {v2 .. v7}, Lcom/reandroid/xml/XMLPath;-><init>(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;IILjava/lang/Object;)V

    return-object v2

    :cond_7
    new-instance p0, Lcom/reandroid/xml/XMLPath$InvalidPathException;

    const-string p1, "Name should start with / or ;"

    invoke-direct {p0, p1}, Lcom/reandroid/xml/XMLPath$InvalidPathException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private search(Ljava/util/Iterator;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/xml/base/NamedNode;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/xml/base/NamedNode;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->containsAnyElementPath()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Lcom/reandroid/xml/XMLPath$1;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/xml/XMLPath$1;-><init>(Lcom/reandroid/xml/XMLPath;Ljava/util/Iterator;)V

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->isAttribute()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Lcom/reandroid/xml/XMLPath$2;

    invoke-direct {p1, p0, v0}, Lcom/reandroid/xml/XMLPath$2;-><init>(Lcom/reandroid/xml/XMLPath;Ljava/util/Iterator;)V

    move-object v0, p1

    :cond_0
    invoke-static {v0, p0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->depth()I

    move-result v0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lcom/reandroid/xml/XMLPath;->search(Ljava/util/Iterator;II)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method private search(Ljava/util/Iterator;II)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/xml/base/NamedNode;",
            ">;II)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/xml/base/NamedNode;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/reandroid/xml/XMLPath$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2}, Lcom/reandroid/xml/XMLPath$$ExternalSyntheticLambda0;-><init>(Lcom/reandroid/xml/XMLPath;I)V

    invoke-static {p1, v0}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object p1

    if-eq p2, p3, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    sub-int/2addr p2, v0

    if-ne p2, p3, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->isAttribute()Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    const/4 v0, 0x0

    :cond_1
    new-instance v1, Lcom/reandroid/xml/XMLPath$3;

    invoke-direct {v1, p0, p1, v0}, Lcom/reandroid/xml/XMLPath$3;-><init>(Lcom/reandroid/xml/XMLPath;Ljava/util/Iterator;Z)V

    invoke-direct {p0, v1, p2, p3}, Lcom/reandroid/xml/XMLPath;->search(Ljava/util/Iterator;II)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    :cond_2
    return-object p1
.end method

.method private static typeOf(Lcom/reandroid/xml/base/NamedNode;)I
    .locals 1

    instance-of v0, p0, Lcom/reandroid/xml/base/Attribute;

    if-eqz v0, :cond_0

    sget p0, Lcom/reandroid/xml/XMLPath;->TYPE_ATTRIBUTE:I

    return p0

    :cond_0
    instance-of p0, p0, Lcom/reandroid/xml/base/Element;

    if-eqz p0, :cond_1

    sget p0, Lcom/reandroid/xml/XMLPath;->TYPE_ELEMENT:I

    return p0

    :cond_1
    sget p0, Lcom/reandroid/xml/XMLPath;->TYPE_UNKNOWN:I

    return p0
.end method

.method private static validateSimpleName(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/xml/XMLPath$InvalidPathException;
        }
    .end annotation

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/reandroid/xml/XMLPath;->containsIllegalChars(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/reandroid/xml/XMLPath$InvalidPathException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Name contains illegal characters: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/xml/XMLPath$InvalidPathException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance p0, Lcom/reandroid/xml/XMLPath$InvalidPathException;

    const-string v0, "Empty name"

    invoke-direct {p0, v0}, Lcom/reandroid/xml/XMLPath$InvalidPathException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Lcom/reandroid/xml/XMLPath$InvalidPathException;

    const-string v0, "Null name"

    invoke-direct {p0, v0}, Lcom/reandroid/xml/XMLPath$InvalidPathException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public alternate(I)Lcom/reandroid/xml/XMLPath;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/xml/XMLPath$InvalidPathException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/xml/XMLPath;

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getParent()Lcom/reandroid/xml/XMLPath;

    move-result-object v1

    invoke-static {p1}, Lcom/reandroid/xml/XMLPath;->encodeId(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->type()I

    move-result v4

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getValue()Ljava/lang/Object;

    move-result-object v5

    move v3, p1

    invoke-direct/range {v0 .. v5}, Lcom/reandroid/xml/XMLPath;-><init>(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;IILjava/lang/Object;)V

    filled-new-array {p0, v0}, [Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/xml/XMLPath$CombinedPath;->combined([Lcom/reandroid/xml/XMLPath;)Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    return-object p0
.end method

.method public alternate(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/xml/XMLPath$InvalidPathException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/xml/XMLPath;

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getParent()Lcom/reandroid/xml/XMLPath;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->type()I

    move-result v4

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getValue()Ljava/lang/Object;

    move-result-object v5

    const/4 v3, 0x0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/reandroid/xml/XMLPath;-><init>(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;IILjava/lang/Object;)V

    filled-new-array {p0, v0}, [Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/xml/XMLPath$CombinedPath;->combined([Lcom/reandroid/xml/XMLPath;)Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    return-object p0
.end method

.method public alternateValue(Ljava/lang/Object;)Lcom/reandroid/xml/XMLPath;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/xml/XMLPath$InvalidPathException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object p0

    :cond_0
    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLPath;->value(Ljava/lang/Object;)Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLPath;->value(Ljava/lang/Object;)Lcom/reandroid/xml/XMLPath;

    move-result-object p1

    filled-new-array {p0, p1}, [Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/xml/XMLPath$CombinedPath;->combined([Lcom/reandroid/xml/XMLPath;)Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    return-object p0
.end method

.method public attribute(I)Lcom/reandroid/xml/XMLPath;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/xml/XMLPath$InvalidPathException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/xml/XMLPath;

    invoke-static {p1}, Lcom/reandroid/xml/XMLPath;->encodeId(I)Ljava/lang/String;

    move-result-object v2

    sget v4, Lcom/reandroid/xml/XMLPath;->TYPE_ATTRIBUTE:I

    const/4 v5, 0x0

    move-object v1, p0

    move v3, p1

    invoke-direct/range {v0 .. v5}, Lcom/reandroid/xml/XMLPath;-><init>(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;IILjava/lang/Object;)V

    return-object v0
.end method

.method public attribute(ILjava/lang/String;)Lcom/reandroid/xml/XMLPath;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/xml/XMLPath$InvalidPathException;
        }
    .end annotation

    new-instance v0, Lcom/reandroid/xml/XMLPath;

    invoke-static {p1}, Lcom/reandroid/xml/XMLPath;->encodeId(I)Ljava/lang/String;

    move-result-object v2

    sget v4, Lcom/reandroid/xml/XMLPath;->TYPE_ATTRIBUTE:I

    move-object v1, p0

    move v3, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/reandroid/xml/XMLPath;-><init>(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;IILjava/lang/Object;)V

    return-object v0
.end method

.method public attribute(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/xml/XMLPath$InvalidPathException;
        }
    .end annotation

    invoke-static {p1}, Lcom/reandroid/xml/XMLPath;->validateSimpleName(Ljava/lang/String;)V

    new-instance v0, Lcom/reandroid/xml/XMLPath;

    sget v4, Lcom/reandroid/xml/XMLPath;->TYPE_ATTRIBUTE:I

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/reandroid/xml/XMLPath;-><init>(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;IILjava/lang/Object;)V

    return-object v0
.end method

.method public attribute(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/xml/XMLPath$InvalidPathException;
        }
    .end annotation

    invoke-static {p1}, Lcom/reandroid/xml/XMLPath;->validateSimpleName(Ljava/lang/String;)V

    new-instance v0, Lcom/reandroid/xml/XMLPath;

    const/4 v3, 0x0

    sget v4, Lcom/reandroid/xml/XMLPath;->TYPE_ATTRIBUTE:I

    move-object v1, p0

    move-object v2, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/reandroid/xml/XMLPath;-><init>(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;IILjava/lang/Object;)V

    return-object v0
.end method

.method public changeName(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/xml/XMLPath$InvalidPathException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    invoke-static {p1}, Lcom/reandroid/xml/XMLPath;->validateSimpleName(Ljava/lang/String;)V

    new-instance v1, Lcom/reandroid/xml/XMLPath;

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getParent()Lcom/reandroid/xml/XMLPath;

    move-result-object v2

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getNameId()I

    move-result v4

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->type()I

    move-result v5

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getValue()Ljava/lang/Object;

    move-result-object v6

    move-object v3, p1

    invoke-direct/range {v1 .. v6}, Lcom/reandroid/xml/XMLPath;-><init>(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;IILjava/lang/Object;)V

    return-object v1
.end method

.method public changeNameId(I)Lcom/reandroid/xml/XMLPath;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/xml/XMLPath$InvalidPathException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getNameId()I

    move-result v0

    if-ne p1, v0, :cond_0

    return-object p0

    :cond_0
    new-instance v1, Lcom/reandroid/xml/XMLPath;

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getParent()Lcom/reandroid/xml/XMLPath;

    move-result-object v2

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->type()I

    move-result v5

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getValue()Ljava/lang/Object;

    move-result-object v6

    move v4, p1

    invoke-direct/range {v1 .. v6}, Lcom/reandroid/xml/XMLPath;-><init>(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;IILjava/lang/Object;)V

    return-object v1
.end method

.method public clearNameId()Lcom/reandroid/xml/XMLPath;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/xml/XMLPath$InvalidPathException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLPath;->changeNameId(I)Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    return-object p0
.end method

.method protected compareName(Lcom/reandroid/xml/XMLPath;)I
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getNameId()I

    move-result v0

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLPath;->getNameId()I

    move-result v1

    if-eqz v0, :cond_1

    if-nez v1, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0

    :cond_1
    if-eqz v1, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLPath;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public contains(Lcom/reandroid/xml/base/Document;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/xml/base/Document<",
            "*>;)Z"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLPath;->findFirst(Lcom/reandroid/xml/base/Document;)Lcom/reandroid/xml/base/NamedNode;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public containsAnyElementPath()Z
    .locals 1

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->isAnyElementPath()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getParent()Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public containsAnyNae()Z
    .locals 1

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->isAnyName()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getParent()Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public containsAnyPathOrName()Z
    .locals 1

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->isAnyElementPath()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->isAnyName()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getParent()Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public depth()I
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getParent()Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getParent()Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public element(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/xml/XMLPath$InvalidPathException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->isAttribute()Z

    move-result v0

    if-nez v0, :cond_3

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x3b

    if-eq v0, v1, :cond_1

    const/16 v1, 0x2f

    if-eq v0, v1, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_0
    invoke-static {p0, p1}, Lcom/reandroid/xml/XMLPath;->parse(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance p0, Lcom/reandroid/xml/XMLPath$InvalidPathException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid element name: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/xml/XMLPath$InvalidPathException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Lcom/reandroid/xml/XMLPath$InvalidPathException;

    const-string p1, "Name can not be empty"

    invoke-direct {p0, p1}, Lcom/reandroid/xml/XMLPath$InvalidPathException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    new-instance p0, Lcom/reandroid/xml/XMLPath$InvalidPathException;

    const-string p1, "Attribute can not have child element"

    invoke-direct {p0, p1}, Lcom/reandroid/xml/XMLPath$InvalidPathException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/reandroid/xml/XMLPath;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/reandroid/xml/XMLPath;

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getNameId()I

    move-result v1

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLPath;->getNameId()I

    move-result v3

    if-ne v1, v3, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->type()I

    move-result v1

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLPath;->type()I

    move-result v3

    if-ne v1, v3, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getParent()Lcom/reandroid/xml/XMLPath;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLPath;->getParent()Lcom/reandroid/xml/XMLPath;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLPath;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getValue()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLPath;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method protected equalsName(Lcom/reandroid/xml/XMLPath;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    :cond_1
    instance-of v2, p0, Lcom/reandroid/xml/XMLPath$CombinedPath;

    if-nez v2, :cond_2

    instance-of v2, p1, Lcom/reandroid/xml/XMLPath$CombinedPath;

    if-eqz v2, :cond_2

    invoke-virtual {p1, p0}, Lcom/reandroid/xml/XMLPath;->equalsName(Lcom/reandroid/xml/XMLPath;)Z

    move-result p0

    return p0

    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->type()I

    move-result v2

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLPath;->type()I

    move-result v3

    if-eq v2, v3, :cond_3

    return v0

    :cond_3
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLPath;->equalsValue(Lcom/reandroid/xml/XMLPath;)Z

    move-result v2

    if-nez v2, :cond_4

    return v0

    :cond_4
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getNameId()I

    move-result v2

    if-eqz v2, :cond_6

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLPath;->getNameId()I

    move-result p0

    if-ne v2, p0, :cond_5

    return v1

    :cond_5
    return v0

    :cond_6
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLPath;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method protected equalsValue(Lcom/reandroid/xml/XMLPath;)Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getValue()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLPath;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public find(Lcom/reandroid/xml/base/Document;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/reandroid/xml/base/NamedNode;",
            ">(",
            "Lcom/reandroid/xml/base/Document<",
            "*>;)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    if-nez p1, :cond_0

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-interface {p1}, Lcom/reandroid/xml/base/Document;->getDocumentElement()Lcom/reandroid/xml/base/Element;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLPath;->find(Lcom/reandroid/xml/base/Element;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public find(Lcom/reandroid/xml/base/Element;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/reandroid/xml/base/NamedNode;",
            ">(",
            "Lcom/reandroid/xml/base/Element<",
            "*>;)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    if-nez p1, :cond_0

    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->isAttribute()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getParent()Lcom/reandroid/xml/XMLPath;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-interface {p1}, Lcom/reandroid/xml/base/Element;->getAttributes()Ljava/util/Iterator;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLPath;->findAll(Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-static {p1}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLPath;->findAll(Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public findAll(Ljava/util/Iterator;)Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E::",
            "Lcom/reandroid/xml/base/NamedNode;",
            "T::",
            "Lcom/reandroid/xml/base/NamedNode;",
            ">(",
            "Ljava/util/Iterator<",
            "TE;>;)",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    invoke-static {p1}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Iterator;

    invoke-direct {p0, p1}, Lcom/reandroid/xml/XMLPath;->search(Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Iterator;

    return-object p0
.end method

.method public findFirst(Lcom/reandroid/xml/base/Document;)Lcom/reandroid/xml/base/NamedNode;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/reandroid/xml/base/NamedNode;",
            ">(",
            "Lcom/reandroid/xml/base/Document<",
            "*>;)TT;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLPath;->find(Lcom/reandroid/xml/base/Document;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->getFirst(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/xml/base/NamedNode;

    return-object p0
.end method

.method public findFirst(Lcom/reandroid/xml/base/Element;)Lcom/reandroid/xml/base/NamedNode;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/reandroid/xml/base/NamedNode;",
            ">(",
            "Lcom/reandroid/xml/base/Element<",
            "*>;)TT;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLPath;->find(Lcom/reandroid/xml/base/Element;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->getFirst(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/xml/base/NamedNode;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/xml/XMLPath;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getNameId()I
    .locals 0

    iget p0, p0, Lcom/reandroid/xml/XMLPath;->nameId:I

    return p0
.end method

.method public getParent()Lcom/reandroid/xml/XMLPath;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/xml/XMLPath;->parent:Lcom/reandroid/xml/XMLPath;

    return-object p0
.end method

.method public getPath(I)Lcom/reandroid/xml/XMLPath;
    .locals 1

    const/4 v0, 0x0

    :goto_0
    if-eq v0, p1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getParent()Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-object p0
.end method

.method public getPath()Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object v1, p0

    :goto_0
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/reandroid/xml/XMLPath;->getNameId()I

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    invoke-static {v2}, Lcom/reandroid/xml/XMLPath;->encodeId(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_0
    invoke-virtual {v1}, Lcom/reandroid/xml/XMLPath;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    invoke-virtual {v1}, Lcom/reandroid/xml/XMLPath;->type()I

    move-result v2

    invoke-static {v2}, Lcom/reandroid/xml/XMLPath;->getSeparator(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/reandroid/xml/XMLPath;->getParent()Lcom/reandroid/xml/XMLPath;

    move-result-object v1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getValue()Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/xml/XMLPath;->encodeValue(Ljava/lang/StringBuilder;Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getValue()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/xml/XMLPath;->value:Ljava/lang/Object;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getNameId()I

    move-result v0

    add-int/lit8 v0, v0, 0x1f

    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->type()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getParent()Lcom/reandroid/xml/XMLPath;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getValue()Ljava/lang/Object;

    move-result-object p0

    invoke-static {v1, v2, p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public isAnyElementPath()Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->isElement()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/reandroid/xml/XMLPath;->ANY_ELEMENT_PATH:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isAnyName()Z
    .locals 1

    sget-object v0, Lcom/reandroid/xml/XMLPath;->ANY_NAME:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public isAttribute()Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->type()I

    move-result p0

    sget v0, Lcom/reandroid/xml/XMLPath;->TYPE_ATTRIBUTE:I

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isElement()Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->type()I

    move-result p0

    sget v0, Lcom/reandroid/xml/XMLPath;->TYPE_ELEMENT:I

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method synthetic lambda$search$0$com-reandroid-xml-XMLPath(ILcom/reandroid/xml/base/NamedNode;)Z
    .locals 0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/xml/XMLPath;->matchesName(ILcom/reandroid/xml/base/NamedNode;)Z

    move-result p0

    return p0
.end method

.method public list(Lcom/reandroid/xml/base/Document;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/reandroid/xml/base/NamedNode;",
            ">(",
            "Lcom/reandroid/xml/base/Document<",
            "*>;)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLPath;->find(Lcom/reandroid/xml/base/Document;)Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method protected matchesName(ILcom/reandroid/xml/base/NamedNode;)Z
    .locals 1

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLPath;->getPath(I)Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0, p2}, Lcom/reandroid/xml/XMLPath;->matchesName(Lcom/reandroid/xml/base/NamedNode;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method protected matchesName(Lcom/reandroid/xml/base/NamedNode;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->type()I

    move-result v1

    invoke-static {p1}, Lcom/reandroid/xml/XMLPath;->typeOf(Lcom/reandroid/xml/base/NamedNode;)I

    move-result v2

    if-ne v1, v2, :cond_4

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLPath;->matchesValue(Lcom/reandroid/xml/base/NamedNode;)Z

    move-result v1

    if-nez v1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getName()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/reandroid/xml/XMLPath;->ANY_NAME:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLPath;->matchesValue(Lcom/reandroid/xml/base/NamedNode;)Z

    move-result p0

    return p0

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getNameId()I

    move-result p0

    if-eqz p0, :cond_3

    instance-of v2, p1, Lcom/reandroid/xml/base/Attribute;

    if-eqz v2, :cond_3

    check-cast p1, Lcom/reandroid/xml/base/Attribute;

    invoke-interface {p1}, Lcom/reandroid/xml/base/Attribute;->getNameId()I

    move-result p1

    if-ne p0, p1, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    return v0

    :cond_3
    invoke-interface {p1}, Lcom/reandroid/xml/base/NamedNode;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_4
    return v0
.end method

.method protected matchesValue(Lcom/reandroid/xml/base/NamedNode;)Z
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getValue()Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    instance-of v0, p1, Lcom/reandroid/xml/base/Attribute;

    if-eqz v0, :cond_1

    check-cast p1, Lcom/reandroid/xml/base/Attribute;

    invoke-interface {p1}, Lcom/reandroid/xml/base/Attribute;->getValueAsEncoded()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public parse(Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/xml/XMLPath$InvalidPathException;
        }
    .end annotation

    invoke-static {p0, p1}, Lcom/reandroid/xml/XMLPath;->parse(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;)Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    return-object p0
.end method

.method public test(Lcom/reandroid/xml/base/NamedNode;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->isAnyElementPath()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_4

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getParent()Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    if-nez p0, :cond_1

    return v2

    :cond_1
    :goto_0
    if-eqz p1, :cond_3

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLPath;->test(Lcom/reandroid/xml/base/NamedNode;)Z

    move-result v1

    if-eqz v1, :cond_2

    return v2

    :cond_2
    invoke-static {p1}, Lcom/reandroid/xml/XMLPath;->getParentNode(Lcom/reandroid/xml/base/NamedNode;)Lcom/reandroid/xml/base/NamedNode;

    move-result-object p1

    goto :goto_0

    :cond_3
    return v0

    :cond_4
    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLPath;->matchesName(Lcom/reandroid/xml/base/NamedNode;)Z

    move-result v1

    if-nez v1, :cond_5

    return v0

    :cond_5
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getParent()Lcom/reandroid/xml/XMLPath;

    move-result-object p0

    if-eqz p0, :cond_6

    invoke-static {p1}, Lcom/reandroid/xml/XMLPath;->getParentNode(Lcom/reandroid/xml/base/NamedNode;)Lcom/reandroid/xml/base/NamedNode;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLPath;->test(Lcom/reandroid/xml/base/NamedNode;)Z

    move-result p0

    return p0

    :cond_6
    return v2
.end method

.method public bridge synthetic test(Ljava/lang/Object;)Z
    .locals 0

    check-cast p1, Lcom/reandroid/xml/base/NamedNode;

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLPath;->test(Lcom/reandroid/xml/base/NamedNode;)Z

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getPath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public type()I
    .locals 0

    iget p0, p0, Lcom/reandroid/xml/XMLPath;->type:I

    return p0
.end method

.method public value(Ljava/lang/Object;)Lcom/reandroid/xml/XMLPath;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/reandroid/xml/XMLPath$InvalidPathException;
        }
    .end annotation

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->isAttribute()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance p1, Lcom/reandroid/xml/XMLPath$InvalidPathException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Can not add value on non attribute path: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lcom/reandroid/xml/XMLPath$InvalidPathException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p0

    :cond_1
    new-instance v1, Lcom/reandroid/xml/XMLPath;

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getParent()Lcom/reandroid/xml/XMLPath;

    move-result-object v2

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->getNameId()I

    move-result v4

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLPath;->type()I

    move-result v5

    move-object v6, p1

    invoke-direct/range {v1 .. v6}, Lcom/reandroid/xml/XMLPath;-><init>(Lcom/reandroid/xml/XMLPath;Ljava/lang/String;IILjava/lang/Object;)V

    return-object v1
.end method
