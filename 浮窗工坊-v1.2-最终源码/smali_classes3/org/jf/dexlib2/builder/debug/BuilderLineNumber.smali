.class public Lorg/jf/dexlib2/builder/debug/BuilderLineNumber;
.super Lorg/jf/dexlib2/builder/BuilderDebugItem;
.source "BuilderLineNumber.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/debug/LineNumber;


# instance fields
.field private final lineNumber:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lorg/jf/dexlib2/builder/BuilderDebugItem;-><init>()V

    .line 42
    iput p1, p0, Lorg/jf/dexlib2/builder/debug/BuilderLineNumber;->lineNumber:I

    return-void
.end method


# virtual methods
.method public getDebugItemType()I
    .locals 0

    const/16 p0, 0xa

    return p0
.end method

.method public getLineNumber()I
    .locals 0

    .line 46
    iget p0, p0, Lorg/jf/dexlib2/builder/debug/BuilderLineNumber;->lineNumber:I

    return p0
.end method
