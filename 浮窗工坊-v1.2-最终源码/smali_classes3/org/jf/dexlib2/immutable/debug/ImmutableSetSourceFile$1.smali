.class Lorg/jf/dexlib2/immutable/debug/ImmutableSetSourceFile$1;
.super Lorg/jf/dexlib2/base/reference/BaseStringReference;
.source "ImmutableSetSourceFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/immutable/debug/ImmutableSetSourceFile;->getSourceFileReference()Lorg/jf/dexlib2/iface/reference/StringReference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/dexlib2/immutable/debug/ImmutableSetSourceFile;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/immutable/debug/ImmutableSetSourceFile;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableSetSourceFile$1;->this$0:Lorg/jf/dexlib2/immutable/debug/ImmutableSetSourceFile;

    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseStringReference;-><init>()V

    return-void
.end method


# virtual methods
.method public getString()Ljava/lang/String;
    .locals 0

    .line 70
    iget-object p0, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableSetSourceFile$1;->this$0:Lorg/jf/dexlib2/immutable/debug/ImmutableSetSourceFile;

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableSetSourceFile;->sourceFile:Ljava/lang/String;

    return-object p0
.end method
