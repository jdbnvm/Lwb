.class public Lcom/reandroid/dex/dalvik/DalvikMethodParameters$Data;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/reandroid/dex/program/AccessibleItem;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/dalvik/DalvikMethodParameters;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Data"
.end annotation


# instance fields
.field private final dalvikMethodParameters:Lcom/reandroid/dex/dalvik/DalvikMethodParameters;

.field private final methodParameter:Lcom/reandroid/dex/program/MethodParameter;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/dalvik/DalvikMethodParameters;Lcom/reandroid/dex/program/MethodParameter;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/dalvik/DalvikMethodParameters$Data;->dalvikMethodParameters:Lcom/reandroid/dex/dalvik/DalvikMethodParameters;

    iput-object p2, p0, Lcom/reandroid/dex/dalvik/DalvikMethodParameters$Data;->methodParameter:Lcom/reandroid/dex/program/MethodParameter;

    return-void
.end method


# virtual methods
.method public getAccessFlagsValue()I
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/dalvik/DalvikMethodParameters$Data;->dalvikMethodParameters:Lcom/reandroid/dex/dalvik/DalvikMethodParameters;

    iget-object p0, p0, Lcom/reandroid/dex/dalvik/DalvikMethodParameters$Data;->methodParameter:Lcom/reandroid/dex/program/MethodParameter;

    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodParameter;->getDefinitionIndex()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->getAccessFlags(I)I

    move-result p0

    return p0
.end method

.method public getElementType()Ljava/lang/annotation/ElementType;
    .locals 0

    sget-object p0, Ljava/lang/annotation/ElementType;->PARAMETER:Ljava/lang/annotation/ElementType;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/dalvik/DalvikMethodParameters$Data;->dalvikMethodParameters:Lcom/reandroid/dex/dalvik/DalvikMethodParameters;

    iget-object p0, p0, Lcom/reandroid/dex/dalvik/DalvikMethodParameters$Data;->methodParameter:Lcom/reandroid/dex/program/MethodParameter;

    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodParameter;->getDefinitionIndex()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->getName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public setAccessFlagsValue(I)V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/dalvik/DalvikMethodParameters$Data;->dalvikMethodParameters:Lcom/reandroid/dex/dalvik/DalvikMethodParameters;

    iget-object p0, p0, Lcom/reandroid/dex/dalvik/DalvikMethodParameters$Data;->methodParameter:Lcom/reandroid/dex/program/MethodParameter;

    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodParameter;->getDefinitionIndex()I

    move-result p0

    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->setAccessFlags(II)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/reandroid/dex/dalvik/DalvikMethodParameters$Data;->dalvikMethodParameters:Lcom/reandroid/dex/dalvik/DalvikMethodParameters;

    iget-object p0, p0, Lcom/reandroid/dex/dalvik/DalvikMethodParameters$Data;->methodParameter:Lcom/reandroid/dex/program/MethodParameter;

    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodParameter;->getDefinitionIndex()I

    move-result p0

    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters;->setName(ILjava/lang/String;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters$Data;->getModifiers()Ljava/util/Iterator;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/dex/common/Modifier;->toString(Ljava/util/Iterator;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/reandroid/dex/dalvik/DalvikMethodParameters$Data;->methodParameter:Lcom/reandroid/dex/program/MethodParameter;

    invoke-interface {v1}, Lcom/reandroid/dex/program/MethodParameter;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/reandroid/dex/key/TypeKey;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikMethodParameters$Data;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
