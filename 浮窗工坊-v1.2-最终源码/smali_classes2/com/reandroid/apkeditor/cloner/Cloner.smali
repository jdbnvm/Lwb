.class public Lcom/reandroid/apkeditor/cloner/Cloner;
.super Lcom/reandroid/apkeditor/CommandExecutor;
.source "Cloner.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/apkeditor/CommandExecutor<",
        "Lcom/reandroid/apkeditor/cloner/ClonerOptions;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/apkeditor/cloner/ClonerOptions;)V
    .locals 1

    .line 25
    const-string v0, "[CLONE] "

    invoke-direct {p0, p1, v0}, Lcom/reandroid/apkeditor/CommandExecutor;-><init>(Lcom/reandroid/apkeditor/Options;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public runCommand()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 29
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "This feature not implemented, follow updates on: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/reandroid/apkeditor/APKEditor;->getRepo()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/apkeditor/cloner/Cloner;->logWarn(Ljava/lang/String;)V

    return-void
.end method
