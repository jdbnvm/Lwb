.class Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$MapEntryWrapper;
.super Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;
.source "JTreeStringTemplateModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "MapEntryWrapper"
.end annotation


# instance fields
.field key:Ljava/lang/Object;

.field value:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 238
    invoke-direct {p0}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;-><init>()V

    .line 239
    iput-object p1, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$MapEntryWrapper;->key:Ljava/lang/Object;

    .line 240
    iput-object p2, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$MapEntryWrapper;->value:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public getChild(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 0

    .line 260
    iget-object p0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$MapEntryWrapper;->value:Ljava/lang/Object;

    instance-of p1, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;

    if-eqz p1, :cond_0

    .line 261
    move-object p1, p0

    check-cast p1, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;

    invoke-virtual {p1, p0, p2}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;->getChild(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public getChildCount(Ljava/lang/Object;)I
    .locals 0

    .line 246
    iget-object p0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$MapEntryWrapper;->value:Ljava/lang/Object;

    instance-of p1, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;

    if-eqz p1, :cond_0

    .line 247
    move-object p1, p0

    check-cast p1, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;

    invoke-virtual {p1, p0}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;->getChildCount(Ljava/lang/Object;)I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public getIndexOfChild(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 253
    iget-object p0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$MapEntryWrapper;->value:Ljava/lang/Object;

    instance-of p1, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;

    if-eqz p1, :cond_0

    .line 254
    move-object p1, p0

    check-cast p1, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;

    invoke-virtual {p1, p0, p2}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$Wrapper;->getIndexOfChild(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getWrappedObject()Ljava/lang/Object;
    .locals 0

    .line 243
    iget-object p0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$MapEntryWrapper;->value:Ljava/lang/Object;

    invoke-static {p0}, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel;->wrap(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public isLeaf(Ljava/lang/Object;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 271
    iget-object p0, p0, Lorg/antlr/stringtemplate/misc/JTreeStringTemplateModel$MapEntryWrapper;->key:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
