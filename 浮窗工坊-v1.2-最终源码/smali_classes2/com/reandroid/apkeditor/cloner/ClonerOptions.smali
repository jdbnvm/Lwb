.class public Lcom/reandroid/apkeditor/cloner/ClonerOptions;
.super Lcom/reandroid/apkeditor/Options;
.source "ClonerOptions.java"


# annotations
.annotation runtime Lcom/reandroid/jcommand/annotations/CommandOptions;
    alternates = {
        "clone"
    }
    description = "Clones application (NOT Implemented)"
    examples = {
        "[Basic]\n  java -jar APKEditor.jar p -i input.apk -o output.apk"
    }
    name = "c"
.end annotation


# instance fields
.field public appIcon:Ljava/lang/String;
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "Application icon. File path of app icon(s)."
        name = "-app-icon"
    .end annotation
.end field

.field public appName:Ljava/lang/String;
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "Application name"
        name = "-app-name"
    .end annotation
.end field

.field public keepAuth:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "Do not rename authorities as per package. \n  *Applies only when option -package used."
        name = "-keep-auth"
    .end annotation
.end field

.field public packageName:Ljava/lang/String;
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "Package name"
        name = "-package"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/reandroid/apkeditor/Options;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic newCommandExecutor()Lcom/reandroid/apkeditor/CommandExecutor;
    .locals 0

    .line 23
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/cloner/ClonerOptions;->newCommandExecutor()Lcom/reandroid/apkeditor/cloner/Cloner;

    move-result-object p0

    return-object p0
.end method

.method public newCommandExecutor()Lcom/reandroid/apkeditor/cloner/Cloner;
    .locals 1

    .line 50
    new-instance v0, Lcom/reandroid/apkeditor/cloner/Cloner;

    invoke-direct {v0, p0}, Lcom/reandroid/apkeditor/cloner/Cloner;-><init>(Lcom/reandroid/apkeditor/cloner/ClonerOptions;)V

    return-object v0
.end method
