.class public Lorg/antlr/runtime/tree/TreeWizard$TreePattern;
.super Lorg/antlr/runtime/tree/CommonTree;
.source "TreeWizard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/antlr/runtime/tree/TreeWizard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TreePattern"
.end annotation


# instance fields
.field public hasTextArg:Z

.field public label:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/antlr/runtime/Token;)V
    .locals 0

    .line 77
    invoke-direct {p0, p1}, Lorg/antlr/runtime/tree/CommonTree;-><init>(Lorg/antlr/runtime/Token;)V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 81
    iget-object v0, p0, Lorg/antlr/runtime/tree/TreeWizard$TreePattern;->label:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 82
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "%"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/antlr/runtime/tree/TreeWizard$TreePattern;->label:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-super {p0}, Lorg/antlr/runtime/tree/CommonTree;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 85
    :cond_0
    invoke-super {p0}, Lorg/antlr/runtime/tree/CommonTree;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
