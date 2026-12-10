.class public Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;
.super Ljava/lang/Object;
.source "TypeNameMap.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/apkeditor/refactor/TypeNameMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TypeName"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;",
        ">;"
    }
.end annotation


# instance fields
.field private final name:Ljava/lang/String;

.field private final packageTypeId:I


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 1

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, -0x10000

    and-int/2addr p1, v0

    .line 83
    iput p1, p0, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;->packageTypeId:I

    .line 84
    iput-object p2, p0, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;->name:Ljava/lang/String;

    return-void
.end method

.method public static fromXMLElement(Lcom/reandroid/xml/XMLElement;)Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;
    .locals 2

    .line 117
    const-string v0, "id"

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLElement;->getAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/apkeditor/refactor/TypeNameMap;->access$000(Ljava/lang/String;)I

    move-result v0

    .line 118
    const-string v1, "name"

    invoke-virtual {p0, v1}, Lcom/reandroid/xml/XMLElement;->getAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 119
    new-instance v1, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;

    invoke-direct {v1, v0, p0}, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;-><init>(ILjava/lang/String;)V

    return-object v1
.end method


# virtual methods
.method public compareTo(Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;)I
    .locals 0

    .line 124
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;->getPackageTypeId()I

    move-result p0

    shr-int/lit8 p0, p0, 0x10

    invoke-virtual {p1}, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;->getPackageTypeId()I

    move-result p1

    shr-int/lit8 p1, p1, 0x10

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 79
    check-cast p1, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;

    invoke-virtual {p0, p1}, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;->compareTo(Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;)I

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

    .line 104
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 105
    check-cast p1, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;

    .line 106
    iget p0, p0, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;->packageTypeId:I

    iget p1, p1, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;->packageTypeId:I

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public getHexId()Ljava/lang/String;
    .locals 1

    .line 93
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;->getPackageTypeId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "0x%08x"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 99
    iget-object p0, p0, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getPackageTypeId()I
    .locals 0

    .line 96
    iget p0, p0, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;->packageTypeId:I

    return p0
.end method

.method public hashCode()I
    .locals 0

    .line 110
    iget p0, p0, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;->packageTypeId:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 114
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;->getHexId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toXMLElement()Lcom/reandroid/xml/XMLElement;
    .locals 3

    .line 87
    new-instance v0, Lcom/reandroid/xml/XMLElement;

    const-string v1, "type"

    invoke-direct {v0, v1}, Lcom/reandroid/xml/XMLElement;-><init>(Ljava/lang/String;)V

    .line 88
    const-string v1, "id"

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;->getHexId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/reandroid/xml/XMLElement;->setAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLAttribute;

    .line 89
    const-string v1, "name"

    invoke-virtual {p0}, Lcom/reandroid/apkeditor/refactor/TypeNameMap$TypeName;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lcom/reandroid/xml/XMLElement;->setAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/xml/XMLAttribute;

    return-object v0
.end method
