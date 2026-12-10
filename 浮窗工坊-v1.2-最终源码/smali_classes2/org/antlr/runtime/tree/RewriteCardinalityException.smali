.class public Lorg/antlr/runtime/tree/RewriteCardinalityException;
.super Ljava/lang/RuntimeException;
.source "RewriteCardinalityException.java"


# instance fields
.field public elementDescription:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    .line 38
    iput-object p1, p0, Lorg/antlr/runtime/tree/RewriteCardinalityException;->elementDescription:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getMessage()Ljava/lang/String;
    .locals 0

    .line 43
    iget-object p0, p0, Lorg/antlr/runtime/tree/RewriteCardinalityException;->elementDescription:Ljava/lang/String;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method
