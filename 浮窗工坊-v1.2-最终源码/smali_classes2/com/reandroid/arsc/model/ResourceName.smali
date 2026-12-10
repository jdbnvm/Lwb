.class public Lcom/reandroid/arsc/model/ResourceName;
.super Ljava/lang/Object;
.source "ResourceName.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/arsc/model/ResourceName;",
        ">;"
    }
.end annotation


# instance fields
.field private final name:Ljava/lang/String;

.field private packageName:Ljava/lang/String;

.field private final type:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 35
    invoke-direct {p0, v0, p1, p2}, Lcom/reandroid/arsc/model/ResourceName;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/reandroid/arsc/model/ResourceName;->packageName:Ljava/lang/String;

    .line 31
    iput-object p2, p0, Lcom/reandroid/arsc/model/ResourceName;->type:Ljava/lang/String;

    .line 32
    iput-object p3, p0, Lcom/reandroid/arsc/model/ResourceName;->name:Ljava/lang/String;

    return-void
.end method

.method public static from(Lcom/reandroid/arsc/coder/ReferenceString;)Lcom/reandroid/arsc/model/ResourceName;
    .locals 3

    if-eqz p0, :cond_0

    .line 134
    new-instance v0, Lcom/reandroid/arsc/model/ResourceName;

    iget-object v1, p0, Lcom/reandroid/arsc/coder/ReferenceString;->packageName:Ljava/lang/String;

    iget-object v2, p0, Lcom/reandroid/arsc/coder/ReferenceString;->type:Ljava/lang/String;

    iget-object p0, p0, Lcom/reandroid/arsc/coder/ReferenceString;->name:Ljava/lang/String;

    invoke-direct {v0, v1, v2, p0}, Lcom/reandroid/arsc/model/ResourceName;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parse(Ljava/lang/String;)Lcom/reandroid/arsc/model/ResourceName;
    .locals 0

    .line 130
    invoke-static {p0}, Lcom/reandroid/arsc/coder/ReferenceString;->parseReference(Ljava/lang/String;)Lcom/reandroid/arsc/coder/ReferenceString;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/model/ResourceName;->from(Lcom/reandroid/arsc/coder/ReferenceString;)Lcom/reandroid/arsc/model/ResourceName;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public buildReference(Ljava/lang/Boolean;Z)Ljava/lang/String;
    .locals 1

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p1, :cond_1

    .line 71
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x3f

    .line 72
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const/16 p1, 0x40

    .line 74
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    :goto_0
    if-eqz p2, :cond_2

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 80
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x3a

    .line 81
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 84
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceName;->getType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x2f

    .line 85
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceName;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public buildReference(ZLjava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    if-eqz p2, :cond_0

    if-eqz v0, :cond_0

    .line 65
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 66
    :goto_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/model/ResourceName;->buildReference(Ljava/lang/Boolean;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public compareTo(Lcom/reandroid/arsc/model/ResourceName;)I
    .locals 2

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 95
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v0

    if-nez v0, :cond_1

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceName;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceName;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v0

    :cond_1
    if-nez v0, :cond_2

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceName;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceName;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0

    :cond_2
    return v0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 23
    check-cast p1, Lcom/reandroid/arsc/model/ResourceName;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/model/ResourceName;->compareTo(Lcom/reandroid/arsc/model/ResourceName;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 109
    :cond_0
    instance-of v1, p1, Lcom/reandroid/arsc/model/ResourceName;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 112
    :cond_1
    check-cast p1, Lcom/reandroid/arsc/model/ResourceName;

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 114
    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    if-eqz v1, :cond_2

    if-eqz v3, :cond_2

    .line 115
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    .line 118
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceName;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceName;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 119
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceName;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/model/ResourceName;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    return v0

    :cond_3
    return v2
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/reandroid/arsc/model/ResourceName;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/reandroid/arsc/model/ResourceName;->packageName:Ljava/lang/String;

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/reandroid/arsc/model/ResourceName;->type:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    .line 123
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceName;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceName;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public matchesPackageName(Ljava/lang/String;)Z
    .locals 1

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/arsc/model/ResourceName;->getPackageName()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 49
    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 52
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public setPackageName(Ljava/lang/String;)V
    .locals 1

    .line 42
    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    .line 45
    :cond_0
    iput-object p1, p0, Lcom/reandroid/arsc/model/ResourceName;->packageName:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    .line 127
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/arsc/model/ResourceName;->buildReference(Ljava/lang/Boolean;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
