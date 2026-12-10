.class public Lorg/jf/dexlib2/writer/builder/BuilderStringReference;
.super Lorg/jf/dexlib2/base/reference/BaseStringReference;

# interfaces
.implements Lorg/jf/dexlib2/writer/builder/BuilderReference;


# instance fields
.field index:I

.field final string:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseStringReference;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lorg/jf/dexlib2/writer/builder/BuilderStringReference;->index:I

    iput-object p1, p0, Lorg/jf/dexlib2/writer/builder/BuilderStringReference;->string:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getIndex()I
    .locals 0

    iget p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderStringReference;->index:I

    return p0
.end method

.method public getString()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderStringReference;->string:Ljava/lang/String;

    return-object p0
.end method

.method public setIndex(I)V
    .locals 0

    iput p1, p0, Lorg/jf/dexlib2/writer/builder/BuilderStringReference;->index:I

    return-void
.end method
