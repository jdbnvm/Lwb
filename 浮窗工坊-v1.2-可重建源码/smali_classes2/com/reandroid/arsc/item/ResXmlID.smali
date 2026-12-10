.class public Lcom/reandroid/arsc/item/ResXmlID;
.super Lcom/reandroid/arsc/item/IntegerItem;
.source "ResXmlID.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/item/IntegerItem;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/arsc/item/ResXmlID;",
        ">;"
    }
.end annotation


# static fields
.field public static final CREATOR:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/arsc/item/ResXmlID;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mReferencedList:Ljava/lang/Object;

.field private mResXmlString:Lcom/reandroid/arsc/item/ResXmlString;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 121
    new-instance v0, Lcom/reandroid/arsc/item/ResXmlID$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/ResXmlID$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/item/ResXmlID;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    return-void
.end method


# virtual methods
.method public addReference(Lcom/reandroid/arsc/item/ReferenceItem;)V
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/reandroid/arsc/item/ResXmlID;->mReferencedList:Ljava/lang/Object;

    invoke-static {v0, p1}, Lcom/reandroid/utils/HashSetStore;->add(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/arsc/item/ResXmlID;->mReferencedList:Ljava/lang/Object;

    return-void
.end method

.method public compareTo(Lcom/reandroid/arsc/item/ResXmlID;)I
    .locals 3

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    const/4 v0, 0x0

    if-ne p1, p0, :cond_1

    return v0

    .line 92
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlID;->getResXmlString()Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p0

    .line 93
    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ResXmlID;->getResXmlString()Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p1

    const/4 v1, 0x1

    if-nez p0, :cond_2

    move v2, v1

    goto :goto_0

    :cond_2
    move v2, v0

    :goto_0
    if-eqz p1, :cond_3

    move v1, v0

    .line 94
    :cond_3
    invoke-static {v2, v1}, Lcom/reandroid/utils/CompareUtil;->compare(ZZ)I

    move-result v1

    if-eqz v1, :cond_4

    return v1

    :cond_4
    if-eqz p0, :cond_5

    if-eqz p1, :cond_5

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->getIndex()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/item/ResXmlString;->getIndex()I

    move-result p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0

    :cond_5
    return v0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 26
    check-cast p1, Lcom/reandroid/arsc/item/ResXmlID;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ResXmlID;->compareTo(Lcom/reandroid/arsc/item/ResXmlID;)I

    move-result p0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlID;->getResXmlString()Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 64
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->getHtml()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getReferenceCount()I
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/reandroid/arsc/item/ResXmlID;->mReferencedList:Ljava/lang/Object;

    invoke-static {p0}, Lcom/reandroid/utils/HashSetStore;->size(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public getResXmlString()Lcom/reandroid/arsc/item/ResXmlString;
    .locals 1

    .line 67
    iget-object p0, p0, Lcom/reandroid/arsc/item/ResXmlID;->mResXmlString:Lcom/reandroid/arsc/item/ResXmlString;

    if-eqz p0, :cond_0

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlString;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public hasReference()Z
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/reandroid/arsc/item/ResXmlID;->mReferencedList:Ljava/lang/Object;

    invoke-static {p0}, Lcom/reandroid/utils/HashSetStore;->isEmpty(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public hasReference(Lcom/reandroid/arsc/base/Block;)Z
    .locals 2

    if-eqz p1, :cond_1

    .line 49
    iget-object p0, p0, Lcom/reandroid/arsc/item/ResXmlID;->mReferencedList:Ljava/lang/Object;

    invoke-static {p0}, Lcom/reandroid/utils/HashSetStore;->iterator(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p0

    .line 50
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 51
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/item/ReferenceItem;

    .line 52
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/reandroid/arsc/item/ReferenceItem;->getReferredParent(Ljava/lang/Class;)Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    if-ne v0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public isEmpty()Z
    .locals 2

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlID;->getResXmlString()Lcom/reandroid/arsc/item/ResXmlString;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 82
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlID;->get()I

    move-result p0

    if-nez p0, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public removeReference(Lcom/reandroid/arsc/item/ReferenceItem;)V
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/reandroid/arsc/item/ResXmlID;->mReferencedList:Ljava/lang/Object;

    invoke-static {v0, p1}, Lcom/reandroid/utils/HashSetStore;->remove(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/reandroid/arsc/item/ResXmlID;->mReferencedList:Ljava/lang/Object;

    return-void
.end method

.method setResXmlStringInternal(Lcom/reandroid/arsc/item/ResXmlString;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/reandroid/arsc/item/ResXmlID;->mResXmlString:Lcom/reandroid/arsc/item/ResXmlString;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "USED-BY="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 107
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlID;->getReferenceCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7b

    .line 108
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 109
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlID;->getName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 111
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 113
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlID;->getIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :goto_0
    const/16 v1, 0x3a

    .line 115
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 116
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ResXmlID;->get()I

    move-result p0

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    .line 117
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 118
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
