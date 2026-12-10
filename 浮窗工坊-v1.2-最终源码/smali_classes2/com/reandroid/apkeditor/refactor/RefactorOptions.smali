.class public Lcom/reandroid/apkeditor/refactor/RefactorOptions;
.super Lcom/reandroid/apkeditor/Options;
.source "RefactorOptions.java"


# annotations
.annotation runtime Lcom/reandroid/jcommand/annotations/CommandOptions;
    alternates = {
        "refactor"
    }
    description = "refactor_description"
    examples = {
        "refactor_example_1"
    }
    name = "x"
.end annotation


# instance fields
.field public cleanMeta:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "clean_meta"
        flag = true
        name = "-clean-meta"
    .end annotation
.end field

.field public fixTypeNames:Z
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "refactor_fix_types"
        flag = true
        name = "-fix-types"
    .end annotation
.end field

.field public publicXml:Ljava/io/File;
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "refactor_public_xml"
        name = "-public-xml"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Lcom/reandroid/apkeditor/Options;-><init>()V

    return-void
.end method

.method private validatePublicXml()V
    .locals 3

    .line 58
    iget-object v0, p0, Lcom/reandroid/apkeditor/refactor/RefactorOptions;->publicXml:Ljava/io/File;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 60
    invoke-virtual {p0, v0, v1, v2}, Lcom/reandroid/apkeditor/refactor/RefactorOptions;->validateInputFile(Ljava/io/File;ZZ)V

    :cond_0
    return-void
.end method


# virtual methods
.method public generateOutputFromInput(Ljava/io/File;)Ljava/io/File;
    .locals 1

    .line 66
    const-string v0, "_refactored.apk"

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/apkeditor/refactor/RefactorOptions;->generateOutputFromInput(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newCommandExecutor()Lcom/reandroid/apkeditor/CommandExecutor;
    .locals 0

    .line 24
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/refactor/RefactorOptions;->newCommandExecutor()Lcom/reandroid/apkeditor/refactor/Refactor;

    move-result-object p0

    return-object p0
.end method

.method public newCommandExecutor()Lcom/reandroid/apkeditor/refactor/Refactor;
    .locals 1

    .line 48
    new-instance v0, Lcom/reandroid/apkeditor/refactor/Refactor;

    invoke-direct {v0, p0}, Lcom/reandroid/apkeditor/refactor/Refactor;-><init>(Lcom/reandroid/apkeditor/refactor/RefactorOptions;)V

    return-object v0
.end method

.method public validateValues()V
    .locals 0

    .line 53
    invoke-super {p0}, Lcom/reandroid/apkeditor/Options;->validateValues()V

    .line 54
    invoke-direct {p0}, Lcom/reandroid/apkeditor/refactor/RefactorOptions;->validatePublicXml()V

    return-void
.end method
