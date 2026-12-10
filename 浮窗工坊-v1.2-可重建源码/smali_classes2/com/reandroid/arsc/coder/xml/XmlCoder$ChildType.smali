.class final enum Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;
.super Ljava/lang/Enum;
.source "XmlCoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/coder/xml/XmlCoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "ChildType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

.field public static final enum ARRAY:Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

.field public static final enum ATTR:Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

.field public static final enum PLURAL:Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

.field public static final enum STYLE:Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 787
    new-instance v0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

    const-string v1, "ATTR"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;->ATTR:Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

    .line 788
    new-instance v1, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

    const-string v2, "ARRAY"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;->ARRAY:Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

    .line 789
    new-instance v2, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

    const-string v3, "PLURAL"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;->PLURAL:Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

    .line 790
    new-instance v3, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

    const-string v4, "STYLE"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;->STYLE:Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

    .line 786
    filled-new-array {v0, v1, v2, v3}, [Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;->$VALUES:[Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 786
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static getType(Lcom/reandroid/arsc/value/Entry;)Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;
    .locals 1

    .line 815
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getResTableMapEntry()Lcom/reandroid/arsc/value/ResTableMapEntry;

    move-result-object p0

    .line 816
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->isAttr()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 817
    sget-object p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;->ATTR:Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

    return-object p0

    .line 819
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->isArray()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 820
    sget-object p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;->ARRAY:Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

    return-object p0

    .line 822
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->isPlural()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 823
    sget-object p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;->PLURAL:Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

    return-object p0

    .line 825
    :cond_2
    sget-object p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;->STYLE:Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

    return-object p0
.end method

.method public static getType(Lcom/reandroid/xml/XMLElement;)Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;
    .locals 2

    const/4 v0, 0x0

    .line 792
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLElement;->getName(Z)Ljava/lang/String;

    move-result-object v0

    .line 793
    invoke-static {v0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->fromBagTypeName(Ljava/lang/String;)Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 794
    sget-object p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;->ATTR:Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

    return-object p0

    .line 796
    :cond_0
    const-string v1, "item"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return-object p0

    .line 799
    :cond_1
    const-string v0, "name"

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLElement;->getAttribute(Ljava/lang/String;)Lcom/reandroid/xml/XMLAttribute;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 800
    sget-object p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;->STYLE:Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

    return-object p0

    .line 802
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLElement;->getAttributeCount()I

    move-result v0

    if-eqz v0, :cond_5

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    .line 803
    const-string v0, "type"

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLElement;->getAttribute(Ljava/lang/String;)Lcom/reandroid/xml/XMLAttribute;

    move-result-object v0

    if-nez v0, :cond_5

    .line 807
    :cond_3
    const-string v0, "quantity"

    .line 808
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLElement;->getAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 807
    invoke-static {p0}, Lcom/reandroid/arsc/value/AttributeType;->fromName(Ljava/lang/String;)Lcom/reandroid/arsc/value/AttributeType;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 809
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/AttributeType;->isPlural()Z

    move-result p0

    if-eqz p0, :cond_4

    .line 810
    sget-object p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;->PLURAL:Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

    return-object p0

    .line 812
    :cond_4
    sget-object p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;->STYLE:Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

    return-object p0

    .line 804
    :cond_5
    sget-object p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;->ARRAY:Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;
    .locals 1

    .line 786
    const-class v0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

    return-object p0
.end method

.method public static values()[Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;
    .locals 1

    .line 786
    sget-object v0, Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;->$VALUES:[Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

    invoke-virtual {v0}, [Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/arsc/coder/xml/XmlCoder$ChildType;

    return-object v0
.end method
