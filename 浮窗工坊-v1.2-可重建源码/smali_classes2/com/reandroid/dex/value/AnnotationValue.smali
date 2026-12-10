.class public Lcom/reandroid/dex/value/AnnotationValue;
.super Lcom/reandroid/dex/value/DexValueBlock;
.source "AnnotationValue.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/value/DexValueBlock<",
        "Lcom/reandroid/dex/data/AnnotationItem;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 12
    new-instance v0, Lcom/reandroid/dex/data/AnnotationItem;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/reandroid/dex/data/AnnotationItem;-><init>(Z)V

    sget-object v1, Lcom/reandroid/dex/value/DexValueType;->ANNOTATION:Lcom/reandroid/dex/value/DexValueType;

    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/value/DexValueBlock;-><init>(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/dex/value/DexValueType;)V

    return-void
.end method


# virtual methods
.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliValue;)V
    .locals 0

    .line 43
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliValueAnnotation;

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/dex/value/AnnotationValue;->get()Lcom/reandroid/dex/data/AnnotationItem;

    move-result-object p0

    .line 45
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliValueAnnotation;->getValue()Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationItem;->fromSmali(Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;)V

    return-void
.end method

.method public get()Lcom/reandroid/dex/data/AnnotationItem;
    .locals 0

    .line 15
    invoke-virtual {p0}, Lcom/reandroid/dex/value/AnnotationValue;->getValueContainer()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/data/AnnotationItem;

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 0

    .line 18
    invoke-virtual {p0}, Lcom/reandroid/dex/value/AnnotationValue;->get()Lcom/reandroid/dex/data/AnnotationItem;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationItem;->getKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 9
    invoke-virtual {p0}, Lcom/reandroid/dex/value/AnnotationValue;->getKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public getValueType()Lcom/reandroid/dex/value/DexValueType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/value/DexValueType<",
            "*>;"
        }
    .end annotation

    .line 28
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->ANNOTATION:Lcom/reandroid/dex/value/DexValueType;

    return-object p0
.end method

.method public merge(Lcom/reandroid/dex/value/DexValueBlock;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;)V"
        }
    .end annotation

    .line 33
    invoke-super {p0, p1}, Lcom/reandroid/dex/value/DexValueBlock;->merge(Lcom/reandroid/dex/value/DexValueBlock;)V

    .line 34
    check-cast p1, Lcom/reandroid/dex/value/AnnotationValue;

    .line 35
    invoke-virtual {p1}, Lcom/reandroid/dex/value/AnnotationValue;->get()Lcom/reandroid/dex/data/AnnotationItem;

    move-result-object p1

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/dex/value/AnnotationValue;->get()Lcom/reandroid/dex/data/AnnotationItem;

    move-result-object p0

    .line 37
    invoke-virtual {p1}, Lcom/reandroid/dex/data/AnnotationItem;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/AnnotationItem;->setType(Lcom/reandroid/dex/key/TypeKey;)V

    .line 38
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationItem;->merge(Lcom/reandroid/dex/data/AnnotationItem;)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 23
    invoke-virtual {p0}, Lcom/reandroid/dex/value/AnnotationValue;->get()Lcom/reandroid/dex/data/AnnotationItem;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/AnnotationItem;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method
