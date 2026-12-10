.class public Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;
.super Lcom/reandroid/arsc/item/ShortItem;
.source "ResXmlAttributePosition.java"


# static fields
.field public static final TYPE_CLASS:I

.field public static final TYPE_ID:I

.field public static final TYPE_STYLE:I


# instance fields
.field private mAttribute:Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

.field private final type:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 170
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->TYPE_ID:I

    const/4 v0, 0x1

    .line 171
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->TYPE_CLASS:I

    const/4 v0, 0x2

    .line 172
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->TYPE_STYLE:I

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/reandroid/arsc/item/ShortItem;-><init>()V

    .line 28
    iput p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->type:I

    return-void
.end method

.method private computePosition(Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 2

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->type()I

    move-result p0

    .line 62
    sget v0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->TYPE_ID:I

    if-ne p0, v0, :cond_0

    .line 63
    sget p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->ATTRIBUTE_RESOURCE_ID_id:I

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    return-object p0

    .line 65
    :cond_0
    sget v0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->TYPE_CLASS:I

    if-ne p0, v0, :cond_1

    .line 66
    sget-object p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->ATTRIBUTE_NAME_CLASS:Ljava/lang/String;

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->searchAttributeByName(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    return-object p0

    .line 68
    :cond_1
    sget v0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->TYPE_STYLE:I

    if-ne p0, v0, :cond_2

    .line 69
    sget-object p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->ATTRIBUTE_NAME_STYLE:Ljava/lang/String;

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->searchAttributeByName(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    return-object p0

    .line 71
    :cond_2
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown position type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private fixName(Ljava/lang/String;)V
    .locals 1

    .line 135
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->mAttribute:Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    if-eqz p0, :cond_0

    .line 136
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 137
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setName(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;
    .locals 1

    .line 119
    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;

    if-eqz p0, :cond_0

    .line 121
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlStartElement;->getResXmlAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object p0

    return-object p0

    .line 123
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/ObjectsUtil;->getNull()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    return-object p0
.end method

.method public static getPositionType(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)I
    .locals 2

    .line 154
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v0

    if-eqz v0, :cond_0

    .line 156
    sget p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->ATTRIBUTE_RESOURCE_ID_id:I

    if-ne v0, p0, :cond_2

    .line 157
    sget p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->TYPE_ID:I

    return p0

    .line 160
    :cond_0
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->ATTRIBUTE_NAME_CLASS:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 161
    sget p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->TYPE_CLASS:I

    return p0

    .line 163
    :cond_1
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->ATTRIBUTE_NAME_STYLE:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 164
    sget p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->TYPE_STYLE:I

    return p0

    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method private static isInvalidAttribute(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z
    .locals 1

    if-eqz p0, :cond_0

    .line 150
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->isNull()Z

    move-result v0

    if-nez v0, :cond_0

    .line 151
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->isUndefined()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private pullAttribute(Z)V
    .locals 3

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->getPosition()I

    move-result v0

    const/4 v1, 0x0

    if-ltz v0, :cond_2

    .line 103
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 105
    invoke-virtual {v2, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    :cond_0
    if-eqz p1, :cond_2

    if-nez v1, :cond_2

    if-nez v2, :cond_1

    .line 109
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Unable to find attributes array, could be removed or uninitialized element"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 112
    :cond_1
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Position "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " out of range, for "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 113
    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 116
    :cond_2
    iput-object v1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->mAttribute:Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    return-void
.end method

.method private writePosition(I)V
    .locals 2

    const/4 v0, -0x1

    if-lt p1, v0, :cond_0

    const v0, 0xfffe

    if-gt p1, v0, :cond_0

    add-int/lit8 p1, p1, 0x1

    .line 97
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->set(I)V

    return-void

    .line 94
    :cond_0
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Attribute position "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " out of range, must be between -1 to 65534"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public clear()V
    .locals 1

    const/4 v0, 0x0

    .line 75
    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->mAttribute:Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    const/4 v0, -0x1

    .line 76
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->writePosition(I)V

    return-void
.end method

.method public computePosition()V
    .locals 1

    .line 54
    invoke-direct {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->getAttributeArray()Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 56
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->computePosition(Lcom/reandroid/arsc/chunk/xml/ResXmlAttributeArray;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 58
    :goto_0
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->setAttribute(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)V

    return-void
.end method

.method fixName()V
    .locals 2

    .line 127
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->type()I

    move-result v0

    .line 128
    sget v1, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->TYPE_CLASS:I

    if-ne v0, v1, :cond_0

    .line 129
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->ATTRIBUTE_NAME_CLASS:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->fixName(Ljava/lang/String;)V

    return-void

    .line 130
    :cond_0
    sget v1, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->TYPE_STYLE:I

    if-ne v0, v1, :cond_1

    .line 131
    sget-object v0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->ATTRIBUTE_NAME_STYLE:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->fixName(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public getAttribute()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->mAttribute:Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    return-object p0
.end method

.method public getPosition()I
    .locals 0

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->get()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    return p0
.end method

.method linkAttribute()V
    .locals 1

    const/4 v0, 0x0

    .line 89
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->pullAttribute(Z)V

    return-void
.end method

.method public refresh()V
    .locals 2

    .line 80
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->mAttribute:Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    .line 81
    invoke-static {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->isInvalidAttribute(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->clear()V

    return-void

    .line 84
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getIndex()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->writePosition(I)V

    return-void
.end method

.method public setAttribute(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->mAttribute:Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    if-eqz p1, :cond_0

    .line 46
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getIndex()I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    .line 50
    :goto_0
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->writePosition(I)V

    return-void
.end method

.method public setPosition(I)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->writePosition(I)V

    const/4 p1, 0x1

    .line 36
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->pullAttribute(Z)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 146
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->getPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->mAttribute:Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public type()I
    .locals 0

    .line 142
    iget p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlAttributePosition;->type:I

    return p0
.end method
