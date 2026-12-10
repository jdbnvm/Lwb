.class public Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;
.super Lorg/jf/dexlib2/base/reference/BaseTypeReference;
.source "BuilderTypeReference.java"

# interfaces
.implements Lorg/jf/dexlib2/writer/builder/BuilderReference;


# instance fields
.field index:I

.field final stringReference:Lorg/jf/dexlib2/writer/builder/BuilderStringReference;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/writer/builder/BuilderStringReference;)V
    .locals 1

    .line 43
    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseTypeReference;-><init>()V

    const/4 v0, -0x1

    .line 41
    iput v0, p0, Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;->index:I

    .line 44
    iput-object p1, p0, Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;->stringReference:Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    return-void
.end method


# virtual methods
.method public getIndex()I
    .locals 0

    .line 55
    iget p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;->index:I

    return p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    .line 50
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;->stringReference:Lorg/jf/dexlib2/writer/builder/BuilderStringReference;

    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderStringReference;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public setIndex(I)V
    .locals 0

    .line 60
    iput p1, p0, Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;->index:I

    return-void
.end method
