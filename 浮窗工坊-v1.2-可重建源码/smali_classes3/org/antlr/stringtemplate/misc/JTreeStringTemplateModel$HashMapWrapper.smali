.class Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$HashMapWrapper;
.super Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;
.source "JTreeStringTemplateModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "HashMapWrapper"
.end annotation


# instance fields
.field table:Ljava/util/HashMap;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 277
    invoke-direct {p0}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;-><init>()V

    .line 278
    check-cast p1, Ljava/util/HashMap;

    iput-object p1, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$HashMapWrapper;->table:Ljava/util/HashMap;

    return-void
.end method

.method private getTableAsListOfKeys()Ljava/util/List;
    .locals 2

    .line 305
    iget-object p0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$HashMapWrapper;->table:Ljava/util/HashMap;

    if-nez p0, :cond_0

    .line 306
    new-instance p0, Ljava/util/LinkedList;

    invoke-direct {p0}, Ljava/util/LinkedList;-><init>()V

    return-object p0

    .line 308
    :cond_0
    invoke-virtual {p0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object p0

    .line 309
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 310
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 311
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 312
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method


# virtual methods
.method public getChild(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 0

    .line 284
    invoke-direct {p0}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$HashMapWrapper;->getTableAsListOfKeys()Ljava/util/List;

    move-result-object p1

    .line 285
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 286
    iget-object p0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$HashMapWrapper;->table:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 287
    invoke-static {p0}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->wrap(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 288
    new-instance p2, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$MapEntryWrapper;

    invoke-direct {p2, p1, p0}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$MapEntryWrapper;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p2
.end method

.method public getChildCount(Ljava/lang/Object;)I
    .locals 0

    .line 291
    invoke-direct {p0}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$HashMapWrapper;->getTableAsListOfKeys()Ljava/util/List;

    move-result-object p0

    .line 292
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getIndexOfChild(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 295
    invoke-direct {p0}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$HashMapWrapper;->getTableAsListOfKeys()Ljava/util/List;

    move-result-object p0

    .line 296
    invoke-interface {p0, p2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public getWrappedObject()Ljava/lang/Object;
    .locals 0

    .line 281
    iget-object p0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$HashMapWrapper;->table:Ljava/util/HashMap;

    return-object p0
.end method

.method public isLeaf(Ljava/lang/Object;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 302
    const-string p0, "attributes"

    return-object p0
.end method
