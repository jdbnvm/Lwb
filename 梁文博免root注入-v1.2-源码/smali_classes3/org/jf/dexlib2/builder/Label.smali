.class public Lorg/jf/dexlib2/builder/Label;
.super Lorg/jf/dexlib2/builder/ItemWithLocation;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lorg/jf/dexlib2/builder/ItemWithLocation;-><init>()V

    return-void
.end method

.method constructor <init>(Lorg/jf/dexlib2/builder/MethodLocation;)V
    .locals 0

    invoke-direct {p0}, Lorg/jf/dexlib2/builder/ItemWithLocation;-><init>()V

    iput-object p1, p0, Lorg/jf/dexlib2/builder/Label;->location:Lorg/jf/dexlib2/builder/MethodLocation;

    return-void
.end method


# virtual methods
.method public getCodeAddress()I
    .locals 0

    invoke-virtual {p0}, Lorg/jf/dexlib2/builder/Label;->getLocation()Lorg/jf/dexlib2/builder/MethodLocation;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jf/dexlib2/builder/MethodLocation;->getCodeAddress()I

    move-result p0

    return p0
.end method

.method public getLocation()Lorg/jf/dexlib2/builder/MethodLocation;
    .locals 1

    iget-object v0, p0, Lorg/jf/dexlib2/builder/Label;->location:Lorg/jf/dexlib2/builder/MethodLocation;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lorg/jf/dexlib2/builder/Label;->location:Lorg/jf/dexlib2/builder/MethodLocation;

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot get the location of a label that hasn\'t been placed yet."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
