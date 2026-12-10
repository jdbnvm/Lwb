.class public Lcom/reandroid/dex/smali/SmaliWriterSetting;
.super Ljava/lang/Object;
.source "SmaliWriterSetting.java"


# instance fields
.field private classCommentList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/reandroid/dex/smali/formatters/ClassComment;",
            ">;"
        }
    .end annotation
.end field

.field private commentUnicodeStrings:Z

.field private enableComments:Z

.field private localRegistersCount:Z

.field private maximumCommentLines:I

.field private methodCommentList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/reandroid/dex/smali/formatters/MethodComment;",
            ">;"
        }
    .end annotation
.end field

.field private resourceIdComment:Lcom/reandroid/dex/smali/formatters/ResourceIdComment;

.field private sequentialLabel:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 43
    iput-boolean v0, p0, Lcom/reandroid/dex/smali/SmaliWriterSetting;->sequentialLabel:Z

    const/4 v1, 0x0

    .line 44
    iput-boolean v1, p0, Lcom/reandroid/dex/smali/SmaliWriterSetting;->commentUnicodeStrings:Z

    .line 45
    iput-boolean v0, p0, Lcom/reandroid/dex/smali/SmaliWriterSetting;->localRegistersCount:Z

    .line 46
    iput-boolean v0, p0, Lcom/reandroid/dex/smali/SmaliWriterSetting;->enableComments:Z

    const/16 v0, 0x1f4

    .line 47
    iput v0, p0, Lcom/reandroid/dex/smali/SmaliWriterSetting;->maximumCommentLines:I

    return-void
.end method


# virtual methods
.method public addClassComment(Lcom/reandroid/dex/smali/formatters/ClassComment;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 173
    iget-object v0, p0, Lcom/reandroid/dex/smali/SmaliWriterSetting;->classCommentList:Ljava/util/List;

    if-nez v0, :cond_0

    .line 175
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    .line 176
    iput-object v0, p0, Lcom/reandroid/dex/smali/SmaliWriterSetting;->classCommentList:Ljava/util/List;

    .line 178
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 179
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public addClassComments(Lcom/reandroid/dex/model/DexClassRepository;)V
    .locals 1

    .line 183
    new-instance v0, Lcom/reandroid/dex/smali/formatters/ClassComment$ClassExtendComment;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/smali/formatters/ClassComment$ClassExtendComment;-><init>(Lcom/reandroid/dex/model/DexClassRepository;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->addClassComment(Lcom/reandroid/dex/smali/formatters/ClassComment;)V

    .line 184
    new-instance v0, Lcom/reandroid/dex/smali/formatters/ClassComment$ClassImplementComment;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/smali/formatters/ClassComment$ClassImplementComment;-><init>(Lcom/reandroid/dex/model/DexClassRepository;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->addClassComment(Lcom/reandroid/dex/smali/formatters/ClassComment;)V

    return-void
.end method

.method public addMethodComment(Lcom/reandroid/dex/smali/formatters/MethodComment;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 136
    iget-object v0, p0, Lcom/reandroid/dex/smali/SmaliWriterSetting;->methodCommentList:Ljava/util/List;

    if-nez v0, :cond_0

    .line 138
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    .line 139
    iput-object v0, p0, Lcom/reandroid/dex/smali/SmaliWriterSetting;->methodCommentList:Ljava/util/List;

    .line 141
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 142
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public addMethodComments(Lcom/reandroid/dex/model/DexClassRepository;)V
    .locals 1

    .line 146
    new-instance v0, Lcom/reandroid/dex/smali/formatters/MethodComment$MethodOverrideComment;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/smali/formatters/MethodComment$MethodOverrideComment;-><init>(Lcom/reandroid/dex/model/DexClassRepository;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->addMethodComment(Lcom/reandroid/dex/smali/formatters/MethodComment;)V

    .line 147
    new-instance v0, Lcom/reandroid/dex/smali/formatters/MethodComment$MethodImplementComment;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/smali/formatters/MethodComment$MethodImplementComment;-><init>(Lcom/reandroid/dex/model/DexClassRepository;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->addMethodComment(Lcom/reandroid/dex/smali/formatters/MethodComment;)V

    return-void
.end method

.method public clearClassComments()V
    .locals 0

    .line 164
    iget-object p0, p0, Lcom/reandroid/dex/smali/SmaliWriterSetting;->classCommentList:Ljava/util/List;

    if-eqz p0, :cond_0

    .line 166
    invoke-interface {p0}, Ljava/util/List;->clear()V

    :cond_0
    return-void
.end method

.method public clearMethodComments()V
    .locals 0

    .line 127
    iget-object p0, p0, Lcom/reandroid/dex/smali/SmaliWriterSetting;->methodCommentList:Ljava/util/List;

    if-eqz p0, :cond_0

    .line 129
    invoke-interface {p0}, Ljava/util/List;->clear()V

    :cond_0
    return-void
.end method

.method public getClassCommentList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/smali/formatters/ClassComment;",
            ">;"
        }
    .end annotation

    .line 161
    iget-object p0, p0, Lcom/reandroid/dex/smali/SmaliWriterSetting;->classCommentList:Ljava/util/List;

    return-object p0
.end method

.method public getMaximumCommentLines()I
    .locals 0

    .line 79
    iget p0, p0, Lcom/reandroid/dex/smali/SmaliWriterSetting;->maximumCommentLines:I

    return p0
.end method

.method public getMethodCommentList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/reandroid/dex/smali/formatters/MethodComment;",
            ">;"
        }
    .end annotation

    .line 124
    iget-object p0, p0, Lcom/reandroid/dex/smali/SmaliWriterSetting;->methodCommentList:Ljava/util/List;

    return-object p0
.end method

.method public getResourceIdComment()Lcom/reandroid/dex/smali/formatters/ResourceIdComment;
    .locals 0

    .line 104
    iget-object p0, p0, Lcom/reandroid/dex/smali/SmaliWriterSetting;->resourceIdComment:Lcom/reandroid/dex/smali/formatters/ResourceIdComment;

    return-object p0
.end method

.method public isCommentUnicodeStrings()Z
    .locals 0

    .line 65
    iget-boolean p0, p0, Lcom/reandroid/dex/smali/SmaliWriterSetting;->commentUnicodeStrings:Z

    return p0
.end method

.method public isEnableComments()Z
    .locals 0

    .line 58
    iget-boolean p0, p0, Lcom/reandroid/dex/smali/SmaliWriterSetting;->enableComments:Z

    return p0
.end method

.method public isLocalRegistersCount()Z
    .locals 0

    .line 72
    iget-boolean p0, p0, Lcom/reandroid/dex/smali/SmaliWriterSetting;->localRegistersCount:Z

    return p0
.end method

.method public isSequentialLabel()Z
    .locals 0

    .line 51
    iget-boolean p0, p0, Lcom/reandroid/dex/smali/SmaliWriterSetting;->sequentialLabel:Z

    return p0
.end method

.method public setCommentUnicodeStrings(Z)V
    .locals 0

    .line 68
    iput-boolean p1, p0, Lcom/reandroid/dex/smali/SmaliWriterSetting;->commentUnicodeStrings:Z

    return-void
.end method

.method public setEnableComments(Z)V
    .locals 0

    .line 61
    iput-boolean p1, p0, Lcom/reandroid/dex/smali/SmaliWriterSetting;->enableComments:Z

    return-void
.end method

.method public setLocalRegistersCount(Z)V
    .locals 0

    .line 75
    iput-boolean p1, p0, Lcom/reandroid/dex/smali/SmaliWriterSetting;->localRegistersCount:Z

    return-void
.end method

.method public setMaximumCommentLines(I)V
    .locals 0

    .line 88
    iput p1, p0, Lcom/reandroid/dex/smali/SmaliWriterSetting;->maximumCommentLines:I

    return-void
.end method

.method public setResourceIdComment(Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 0

    .line 110
    invoke-static {p1}, Lcom/reandroid/dex/smali/formatters/ResourceIdComment;->of(Lcom/reandroid/arsc/chunk/PackageBlock;)Lcom/reandroid/dex/smali/formatters/ResourceIdComment;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->setResourceIdComment(Lcom/reandroid/dex/smali/formatters/ResourceIdComment;)V

    return-void
.end method

.method public setResourceIdComment(Lcom/reandroid/dex/smali/formatters/ResourceIdComment;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lcom/reandroid/dex/smali/SmaliWriterSetting;->resourceIdComment:Lcom/reandroid/dex/smali/formatters/ResourceIdComment;

    return-void
.end method

.method public setSequentialLabel(Z)V
    .locals 0

    .line 54
    iput-boolean p1, p0, Lcom/reandroid/dex/smali/SmaliWriterSetting;->sequentialLabel:Z

    return-void
.end method

.method public writeClassComment(Lcom/reandroid/dex/smali/SmaliWriter;Lcom/reandroid/dex/key/TypeKey;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 150
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->isEnableComments()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 151
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->getClassCommentList()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 153
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/formatters/ClassComment;

    .line 154
    invoke-interface {v0, p1, p2}, Lcom/reandroid/dex/smali/formatters/ClassComment;->writeComment(Lcom/reandroid/dex/smali/SmaliWriter;Lcom/reandroid/dex/key/TypeKey;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public writeMethodComment(Lcom/reandroid/dex/smali/SmaliWriter;Lcom/reandroid/dex/key/MethodKey;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 114
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->isEnableComments()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->getMethodCommentList()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 117
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/formatters/MethodComment;

    .line 118
    invoke-interface {v0, p1, p2}, Lcom/reandroid/dex/smali/formatters/MethodComment;->writeComment(Lcom/reandroid/dex/smali/SmaliWriter;Lcom/reandroid/dex/key/MethodKey;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public writeResourceIdComment(Lcom/reandroid/dex/smali/SmaliWriter;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->getResourceIdComment()Lcom/reandroid/dex/smali/formatters/ResourceIdComment;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 100
    invoke-interface {p0, p1, p2}, Lcom/reandroid/dex/smali/formatters/ResourceIdComment;->writeComment(Lcom/reandroid/dex/smali/SmaliWriter;I)V

    :cond_0
    return-void
.end method

.method public writeResourceIdComment(Lcom/reandroid/dex/smali/SmaliWriter;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliWriterSetting;->getResourceIdComment()Lcom/reandroid/dex/smali/formatters/ResourceIdComment;

    move-result-object p0

    if-eqz p0, :cond_0

    long-to-int p2, p2

    .line 94
    invoke-interface {p0, p1, p2}, Lcom/reandroid/dex/smali/formatters/ResourceIdComment;->writeComment(Lcom/reandroid/dex/smali/SmaliWriter;I)V

    :cond_0
    return-void
.end method
