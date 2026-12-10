.class public Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;
.super Lorg/jf/dexlib2/base/reference/BaseCallSiteReference;
.source "BuilderCallSiteReference.java"

# interfaces
.implements Lorg/jf/dexlib2/writer/builder/BuilderReference;


# instance fields
.field final encodedCallSite:Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;

.field index:I

.field final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;)V
    .locals 1

    .line 56
    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseCallSiteReference;-><init>()V

    const/4 v0, -0x1

    .line 54
    iput v0, p0, Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;->index:I

    .line 57
    iput-object p1, p0, Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;->name:Ljava/lang/String;

    .line 58
    iput-object p2, p0, Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;->encodedCallSite:Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;

    return-void
.end method


# virtual methods
.method public getExtraArguments()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;",
            ">;"
        }
    .end annotation

    .line 88
    iget-object v0, p0, Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;->encodedCallSite:Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;

    iget-object v0, v0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;->elements:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x3

    if-gt v0, v1, :cond_0

    .line 89
    invoke-static {}, Lorg/jf/util/collection/EmptyList;->of()Lorg/jf/util/collection/EmptyList;

    move-result-object p0

    return-object p0

    .line 91
    :cond_0
    iget-object v0, p0, Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;->encodedCallSite:Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;

    iget-object v0, v0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;->elements:Ljava/util/List;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;->encodedCallSite:Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;->elements:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    invoke-interface {v0, v1, p0}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getIndex()I
    .locals 0

    .line 96
    iget p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;->index:I

    return p0
.end method

.method public bridge synthetic getMethodHandle()Lorg/jf/dexlib2/iface/reference/MethodHandleReference;
    .locals 0

    .line 48
    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;->getMethodHandle()Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;

    move-result-object p0

    return-object p0
.end method

.method public getMethodHandle()Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;
    .locals 1

    .line 70
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;->encodedCallSite:Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;->elements:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodHandleEncodedValue;

    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodHandleEncodedValue;->getValue()Lorg/jf/dexlib2/writer/builder/BuilderMethodHandleReference;

    move-result-object p0

    return-object p0
.end method

.method public getMethodName()Ljava/lang/String;
    .locals 1

    .line 76
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;->encodedCallSite:Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;->elements:Ljava/util/List;

    const/4 v0, 0x1

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/iface/value/StringEncodedValue;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/value/StringEncodedValue;->getValue()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getMethodProto()Lorg/jf/dexlib2/iface/reference/MethodProtoReference;
    .locals 0

    .line 48
    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;->getMethodProto()Lorg/jf/dexlib2/writer/builder/BuilderMethodProtoReference;

    move-result-object p0

    return-object p0
.end method

.method public getMethodProto()Lorg/jf/dexlib2/writer/builder/BuilderMethodProtoReference;
    .locals 1

    .line 82
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;->encodedCallSite:Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;->elements:Ljava/util/List;

    const/4 v0, 0x2

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodTypeEncodedValue;

    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodTypeEncodedValue;->getValue()Lorg/jf/dexlib2/writer/builder/BuilderMethodProtoReference;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 64
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;->name:Ljava/lang/String;

    return-object p0
.end method

.method public setIndex(I)V
    .locals 0

    .line 101
    iput p1, p0, Lorg/jf/dexlib2/writer/builder/BuilderCallSiteReference;->index:I

    return-void
.end method
