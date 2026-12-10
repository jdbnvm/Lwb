.class public Lcom/reandroid/common/DiagnosticMessage$StringMessage;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/reandroid/common/DiagnosticMessage;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/common/DiagnosticMessage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "StringMessage"
.end annotation


# instance fields
.field private final message:Ljava/lang/String;

.field private final source:Lcom/reandroid/common/Origin;

.field private final tag:Ljava/lang/String;

.field private final type:Lcom/reandroid/common/DiagnosticMessage$Type;


# direct methods
.method public constructor <init>(Lcom/reandroid/common/DiagnosticMessage$Type;Lcom/reandroid/common/Origin;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/common/DiagnosticMessage$StringMessage;->type:Lcom/reandroid/common/DiagnosticMessage$Type;

    iput-object p2, p0, Lcom/reandroid/common/DiagnosticMessage$StringMessage;->source:Lcom/reandroid/common/Origin;

    iput-object p3, p0, Lcom/reandroid/common/DiagnosticMessage$StringMessage;->tag:Ljava/lang/String;

    iput-object p4, p0, Lcom/reandroid/common/DiagnosticMessage$StringMessage;->message:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/common/DiagnosticMessage$Type;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, v0, p2}, Lcom/reandroid/common/DiagnosticMessage$StringMessage;-><init>(Lcom/reandroid/common/DiagnosticMessage$Type;Lcom/reandroid/common/Origin;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/common/DiagnosticMessage$Type;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2, p3}, Lcom/reandroid/common/DiagnosticMessage$StringMessage;-><init>(Lcom/reandroid/common/DiagnosticMessage$Type;Lcom/reandroid/common/Origin;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getMessage()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/common/DiagnosticMessage$StringMessage;->message:Ljava/lang/String;

    return-object p0
.end method

.method public getSource()Lcom/reandroid/common/Origin;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/common/DiagnosticMessage$StringMessage;->source:Lcom/reandroid/common/Origin;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/common/DiagnosticMessage$StringMessage;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/common/DiagnosticMessage$StringMessage;->type()Lcom/reandroid/common/DiagnosticMessage$Type;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/common/DiagnosticMessage$Type;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/reandroid/common/DiagnosticMessage$StringMessage;->getTag()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/common/DiagnosticMessage$StringMessage;->getSource()Lcom/reandroid/common/Origin;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/common/DiagnosticMessage$StringMessage;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public type()Lcom/reandroid/common/DiagnosticMessage$Type;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/common/DiagnosticMessage$StringMessage;->type:Lcom/reandroid/common/DiagnosticMessage$Type;

    return-object p0
.end method
