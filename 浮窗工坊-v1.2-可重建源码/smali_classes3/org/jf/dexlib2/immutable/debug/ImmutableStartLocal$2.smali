.class Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal$2;
.super Lorg/jf/dexlib2/base/reference/BaseTypeReference;
.source "ImmutableStartLocal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;->getTypeReference()Lorg/jf/dexlib2/iface/reference/TypeReference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal$2;->this$0:Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;

    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseTypeReference;-><init>()V

    return-void
.end method


# virtual methods
.method public getType()Ljava/lang/String;
    .locals 0

    .line 93
    iget-object p0, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal$2;->this$0:Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;

    iget-object p0, p0, Lorg/jf/dexlib2/immutable/debug/ImmutableStartLocal;->type:Ljava/lang/String;

    return-object p0
.end method
