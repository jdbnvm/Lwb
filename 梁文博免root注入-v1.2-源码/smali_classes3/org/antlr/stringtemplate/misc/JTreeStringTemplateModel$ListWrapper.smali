.class Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$ListWrapper;
.super Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ListWrapper"
.end annotation


# instance fields
.field v:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 1

    invoke-direct {p0}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$ListWrapper;->v:Ljava/util/List;

    check-cast p1, Ljava/util/List;

    iput-object p1, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$ListWrapper;->v:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getChild(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$ListWrapper;->v:Ljava/util/List;

    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getChildCount(Ljava/lang/Object;)I
    .locals 0

    iget-object p0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$ListWrapper;->v:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getIndexOfChild(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    instance-of p1, p2, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;

    if-eqz p1, :cond_0

    check-cast p2, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;

    invoke-virtual {p2}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;->getWrappedObject()Ljava/lang/Object;

    move-result-object p2

    :cond_0
    iget-object p0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$ListWrapper;->v:Ljava/util/List;

    invoke-interface {p0, p2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public getWrappedObject()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$ListWrapper;->v:Ljava/util/List;

    return-object p0
.end method

.method public isLeaf(Ljava/lang/Object;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
