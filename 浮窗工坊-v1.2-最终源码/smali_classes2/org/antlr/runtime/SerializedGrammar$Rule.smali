.class public Lorg/antlr/runtime/SerializedGrammar$Rule;
.super Ljava/lang/Object;
.source "SerializedGrammar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/antlr/runtime/SerializedGrammar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "Rule"
.end annotation


# instance fields
.field block:Lorg/antlr/runtime/SerializedGrammar$Block;

.field name:Ljava/lang/String;

.field final synthetic this$0:Lorg/antlr/runtime/SerializedGrammar;


# direct methods
.method public constructor <init>(Lorg/antlr/runtime/SerializedGrammar;Ljava/lang/String;Lorg/antlr/runtime/SerializedGrammar$Block;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lorg/antlr/runtime/SerializedGrammar$Rule;->this$0:Lorg/antlr/runtime/SerializedGrammar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p2, p0, Lorg/antlr/runtime/SerializedGrammar$Rule;->name:Ljava/lang/String;

    .line 52
    iput-object p3, p0, Lorg/antlr/runtime/SerializedGrammar$Rule;->block:Lorg/antlr/runtime/SerializedGrammar$Block;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lorg/antlr/runtime/SerializedGrammar$Rule;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lorg/antlr/runtime/SerializedGrammar$Rule;->block:Lorg/antlr/runtime/SerializedGrammar$Block;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
