.class public Lcom/reandroid/apkeditor/OptionsWithFramework;
.super Lcom/reandroid/apkeditor/Options;
.source "OptionsWithFramework.java"


# instance fields
.field public frameworkVersion:Ljava/lang/Integer;
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "framework_version_number"
        name = "-framework-version"
    .end annotation
.end field

.field public final frameworks:Ljava/util/List;
    .annotation runtime Lcom/reandroid/jcommand/annotations/OptionArg;
        description = "path_of_framework"
        name = "-framework"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Lcom/reandroid/apkeditor/Options;-><init>()V

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/reandroid/apkeditor/OptionsWithFramework;->frameworks:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getFrameworks()[Ljava/io/File;
    .locals 1

    .line 43
    iget-object p0, p0, Lcom/reandroid/apkeditor/OptionsWithFramework;->frameworks:Ljava/util/List;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/io/File;

    invoke-interface {p0, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/io/File;

    return-object p0
.end method

.method public validateFrameworkFiles()V
    .locals 4

    .line 46
    iget-object v0, p0, Lcom/reandroid/apkeditor/OptionsWithFramework;->frameworks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 47
    invoke-virtual {p0, v1, v2, v3}, Lcom/reandroid/apkeditor/OptionsWithFramework;->validateInputFile(Ljava/io/File;ZZ)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public validateValues()V
    .locals 0

    .line 38
    invoke-super {p0}, Lcom/reandroid/apkeditor/Options;->validateValues()V

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/apkeditor/OptionsWithFramework;->validateFrameworkFiles()V

    return-void
.end method
