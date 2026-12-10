.class public Lcom/reandroid/dex/smali/model/SmaliValueAnnotation;
.super Lcom/reandroid/dex/smali/model/SmaliValue;
.source "SmaliValueAnnotation.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliRegion;


# instance fields
.field private value:Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValue;-><init>()V

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueAnnotation;->getValue()Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;)Z

    return-void
.end method

.method public getKey()Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 0

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueAnnotation;->getValue()Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->getKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueAnnotation;->getKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreateValue()Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;
    .locals 1

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueAnnotation;->getValue()Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;

    move-result-object v0

    if-nez v0, :cond_0

    .line 55
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;-><init>()V

    .line 56
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliValueAnnotation;->setValue(Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;)V

    :cond_0
    return-object v0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    .line 69
    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->SUB_ANNOTATION:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method public getValue()Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliValueAnnotation;->value:Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;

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

    .line 73
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->ANNOTATION:Lcom/reandroid/dex/value/DexValueType;

    return-object p0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 82
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;-><init>()V

    const/4 v1, 0x0

    .line 83
    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->setVisibility(Lcom/reandroid/dex/common/AnnotationVisibility;)V

    .line 84
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliValueAnnotation;->setValue(Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;)V

    .line 85
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueAnnotation;->getOrCreateValue()Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setValue(Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliValueAnnotation;->value:Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;

    if-eqz p1, :cond_0

    .line 63
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    :cond_0
    return-void
.end method
