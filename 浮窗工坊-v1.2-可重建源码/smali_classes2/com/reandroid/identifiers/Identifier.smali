.class public Lcom/reandroid/identifiers/Identifier;
.super Ljava/lang/Object;
.source "Identifier.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/identifiers/Identifier;",
        ">;"
    }
.end annotation


# static fields
.field public static final CASE_INSENSITIVE_FS:Z

.field static final XML_ATTRIBUTE_ID:Ljava/lang/String; = "id"

.field static final XML_ATTRIBUTE_NAME:Ljava/lang/String; = "name"

.field static final XML_ATTRIBUTE_PACKAGE:Ljava/lang/String; = "package"

.field static final XML_ATTRIBUTE_TYPE:Ljava/lang/String; = "type"

.field static final XML_TAG_PUBLIC:Ljava/lang/String; = "public"

.field static final XML_TAG_RESOURCES:Ljava/lang/String; = "resources"


# instance fields
.field private id:I

.field private mParent:Lcom/reandroid/identifiers/Identifier;

.field private mTag:Ljava/lang/Object;

.field private name:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 105
    new-instance v0, Ljava/io/File;

    const-string v1, "ABC"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    const-string v2, "abc"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 106
    invoke-virtual {v0, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/reandroid/identifiers/Identifier;->CASE_INSENSITIVE_FS:Z

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput p1, p0, Lcom/reandroid/identifiers/Identifier;->id:I

    .line 30
    iput-object p2, p0, Lcom/reandroid/identifiers/Identifier;->name:Ljava/lang/String;

    return-void
.end method

.method public static isAapt()Z
    .locals 1

    .line 95
    invoke-static {}, Lcom/reandroid/arsc/coder/xml/XmlCoder;->getInstance()Lcom/reandroid/arsc/coder/xml/XmlCoder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/coder/xml/XmlCoder;->getSetting()Lcom/reandroid/arsc/coder/CoderSetting;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/coder/CoderSetting;->isAapt()Z

    move-result v0

    return v0
.end method


# virtual methods
.method public compareTo(Lcom/reandroid/identifiers/Identifier;)I
    .locals 2

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/identifiers/Identifier;->getUniqueId()J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/reandroid/identifiers/Identifier;->getUniqueId()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 23
    check-cast p1, Lcom/reandroid/identifiers/Identifier;

    invoke-virtual {p0, p1}, Lcom/reandroid/identifiers/Identifier;->compareTo(Lcom/reandroid/identifiers/Identifier;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 78
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 81
    check-cast p1, Lcom/reandroid/identifiers/Identifier;

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/identifiers/Identifier;->getUniqueId()J

    move-result-wide v2

    invoke-virtual {p1}, Lcom/reandroid/identifiers/Identifier;->getUniqueId()J

    move-result-wide p0

    cmp-long p0, v2, p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public getHexId()Ljava/lang/String;
    .locals 0

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/identifiers/Identifier;->getId()I

    move-result p0

    int-to-byte p0, p0

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHex2(B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getId()I
    .locals 0

    .line 41
    iget p0, p0, Lcom/reandroid/identifiers/Identifier;->id:I

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/reandroid/identifiers/Identifier;->name:Ljava/lang/String;

    return-object p0
.end method

.method getParent()Lcom/reandroid/identifiers/Identifier;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/reandroid/identifiers/Identifier;->mParent:Lcom/reandroid/identifiers/Identifier;

    return-object p0
.end method

.method public getTag()Ljava/lang/Object;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/reandroid/identifiers/Identifier;->mTag:Ljava/lang/Object;

    return-object p0
.end method

.method getUniqueId()J
    .locals 2

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/identifiers/Identifier;->getId()I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public hashCode()I
    .locals 2

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/identifiers/Identifier;->getUniqueId()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result p0

    return p0
.end method

.method public setId(I)V
    .locals 0

    .line 44
    iput p1, p0, Lcom/reandroid/identifiers/Identifier;->id:I

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/reandroid/identifiers/Identifier;->name:Ljava/lang/String;

    return-void
.end method

.method setParent(Lcom/reandroid/identifiers/Identifier;)V
    .locals 0

    if-ne p1, p0, :cond_0

    return-void

    .line 59
    :cond_0
    iput-object p1, p0, Lcom/reandroid/identifiers/Identifier;->mParent:Lcom/reandroid/identifiers/Identifier;

    return-void
.end method

.method public setTag(Ljava/lang/Object;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/reandroid/identifiers/Identifier;->mTag:Ljava/lang/Object;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/identifiers/Identifier;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/identifiers/Identifier;->getHexId()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
