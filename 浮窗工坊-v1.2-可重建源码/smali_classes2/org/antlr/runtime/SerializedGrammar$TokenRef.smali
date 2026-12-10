.class public Lorg/antlr/runtime/SerializedGrammar$TokenRef;
.super Lorg/antlr/runtime/SerializedGrammar$Node;
.source "SerializedGrammar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/antlr/runtime/SerializedGrammar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "TokenRef"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/antlr/runtime/SerializedGrammar;

.field ttype:I


# direct methods
.method public constructor <init>(Lorg/antlr/runtime/SerializedGrammar;I)V
    .locals 0

    .line 86
    iput-object p1, p0, Lorg/antlr/runtime/SerializedGrammar$TokenRef;->this$0:Lorg/antlr/runtime/SerializedGrammar;

    invoke-direct {p0, p1}, Lorg/antlr/runtime/SerializedGrammar$Node;-><init>(Lorg/antlr/runtime/SerializedGrammar;)V

    iput p2, p0, Lorg/antlr/runtime/SerializedGrammar$TokenRef;->ttype:I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 0

    .line 88
    iget p0, p0, Lorg/antlr/runtime/SerializedGrammar$TokenRef;->ttype:I

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
