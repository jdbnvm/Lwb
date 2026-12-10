.class public Lorg/jf/dexlib2/builder/debug/BuilderSetSourceFile;
.super Lorg/jf/dexlib2/builder/BuilderDebugItem;
.source "BuilderSetSourceFile.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/debug/SetSourceFile;


# instance fields
.field private final sourceFile:Lorg/jf/dexlib2/iface/reference/StringReference;


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/iface/reference/StringReference;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lorg/jf/dexlib2/builder/BuilderDebugItem;-><init>()V

    .line 46
    iput-object p1, p0, Lorg/jf/dexlib2/builder/debug/BuilderSetSourceFile;->sourceFile:Lorg/jf/dexlib2/iface/reference/StringReference;

    return-void
.end method


# virtual methods
.method public getDebugItemType()I
    .locals 0

    const/16 p0, 0x9

    return p0
.end method

.method public getSourceFile()Ljava/lang/String;
    .locals 0

    .line 55
    iget-object p0, p0, Lorg/jf/dexlib2/builder/debug/BuilderSetSourceFile;->sourceFile:Lorg/jf/dexlib2/iface/reference/StringReference;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/StringReference;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSourceFileReference()Lorg/jf/dexlib2/iface/reference/StringReference;
    .locals 0

    .line 61
    iget-object p0, p0, Lorg/jf/dexlib2/builder/debug/BuilderSetSourceFile;->sourceFile:Lorg/jf/dexlib2/iface/reference/StringReference;

    return-object p0
.end method
