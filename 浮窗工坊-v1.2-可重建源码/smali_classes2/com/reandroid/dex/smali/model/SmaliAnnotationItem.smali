.class public Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;
.super Lcom/reandroid/dex/smali/model/SmaliSet;
.source "SmaliAnnotationItem.java"

# interfaces
.implements Lcom/reandroid/dex/key/KeyReference;
.implements Lcom/reandroid/dex/smali/SmaliRegion;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/smali/model/SmaliSet<",
        "Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;",
        ">;",
        "Lcom/reandroid/dex/key/KeyReference;",
        "Lcom/reandroid/dex/smali/SmaliRegion;"
    }
.end annotation


# instance fields
.field private smaliDirective:Lcom/reandroid/dex/smali/SmaliDirective;

.field private type:Lcom/reandroid/dex/key/TypeKey;

.field private visibility:Lcom/reandroid/dex/common/AnnotationVisibility;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliSet;-><init>()V

    .line 34
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->ANNOTATION:Lcom/reandroid/dex/smali/SmaliDirective;

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->smaliDirective:Lcom/reandroid/dex/smali/SmaliDirective;

    .line 35
    sget-object v0, Lcom/reandroid/dex/common/AnnotationVisibility;->BUILD:Lcom/reandroid/dex/common/AnnotationVisibility;

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->visibility:Lcom/reandroid/dex/common/AnnotationVisibility;

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->getKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 118
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void

    .line 120
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 121
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->getVisibility()Lcom/reandroid/dex/common/AnnotationVisibility;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;)Z

    .line 122
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;)Z

    .line 123
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendAllWithIndent(Ljava/util/Iterator;)V

    .line 124
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->appendEnd(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method bridge synthetic createNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/Smali;
    .locals 0

    .line 25
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->createNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;

    move-result-object p0

    return-object p0
.end method

.method createNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;
    .locals 2

    .line 155
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 156
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 159
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->isEnd(Lcom/reandroid/dex/smali/SmaliReader;)Z

    move-result p0

    if-eqz p0, :cond_1

    return-object v1

    .line 162
    :cond_1
    new-instance p0, Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;-><init>()V

    return-object p0
.end method

.method public get(Ljava/lang/String;)Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;
    .locals 4

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 89
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->get(I)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;

    .line 90
    invoke-virtual {v2}, Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 5

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->size()I

    move-result v1

    .line 43
    new-array v2, v1, [Lcom/reandroid/dex/key/AnnotationElementKey;

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 45
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->get(I)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;

    invoke-virtual {v4}, Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;->getKey()Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object v4

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 47
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->getVisibility()Lcom/reandroid/dex/common/AnnotationVisibility;

    move-result-object p0

    invoke-static {p0, v0, v2}, Lcom/reandroid/dex/key/AnnotationItemKey;->create(Lcom/reandroid/dex/common/AnnotationVisibility;Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 25
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->getKey()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public getParentAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;
    .locals 1

    .line 107
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->getParent()Lcom/reandroid/dex/smali/model/Smali;

    move-result-object p0

    .line 108
    instance-of v0, p0, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    if-eqz v0, :cond_0

    .line 109
    check-cast p0, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    .line 104
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->smaliDirective:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method public getType()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->type:Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public getVisibility()Lcom/reandroid/dex/common/AnnotationVisibility;
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->visibility:Lcom/reandroid/dex/common/AnnotationVisibility;

    return-object p0
.end method

.method public hasElement(Ljava/lang/String;)Z
    .locals 0

    .line 84
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->get(Ljava/lang/String;)Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public newElement()Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;
    .locals 1

    .line 98
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;-><init>()V

    .line 99
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->add(Lcom/reandroid/dex/smali/model/Smali;)Z

    return-object v0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 130
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 132
    invoke-static {p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v1

    .line 134
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v2

    .line 135
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->getParentAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 137
    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->ANNOTATION:Lcom/reandroid/dex/smali/SmaliDirective;

    .line 139
    :cond_0
    invoke-virtual {v1}, Lcom/reandroid/dex/key/AnnotationItemKey;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v4

    if-ne v2, v4, :cond_2

    if-eqz v3, :cond_1

    .line 144
    invoke-virtual {v1}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    .line 145
    invoke-virtual {v3, v2}, Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;->get(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;

    move-result-object v3

    if-eqz v3, :cond_1

    if-eq v3, p0, :cond_1

    .line 147
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    .line 148
    new-instance p0, Lcom/reandroid/dex/smali/SmaliParseException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Duplicate annotation: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw p0

    .line 151
    :cond_1
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void

    .line 140
    :cond_2
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    .line 141
    new-instance p0, Lcom/reandroid/dex/smali/SmaliParseException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Expecting: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw p0
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 2

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->clear()V

    .line 54
    check-cast p1, Lcom/reandroid/dex/key/AnnotationItemKey;

    .line 55
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->getVisibility()Lcom/reandroid/dex/common/AnnotationVisibility;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->setVisibility(Lcom/reandroid/dex/common/AnnotationVisibility;)V

    .line 56
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->setType(Lcom/reandroid/dex/key/TypeKey;)V

    .line 57
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/AnnotationElementKey;

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->newElement()Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationElement;->setKey(Lcom/reandroid/dex/key/Key;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setType(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->type:Lcom/reandroid/dex/key/TypeKey;

    return-void
.end method

.method public setVisibility(Lcom/reandroid/dex/common/AnnotationVisibility;)V
    .locals 1

    if-nez p1, :cond_1

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->getParentAnnotationSet()Lcom/reandroid/dex/smali/model/SmaliAnnotationSet;

    move-result-object v0

    if-nez v0, :cond_0

    .line 69
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->SUB_ANNOTATION:Lcom/reandroid/dex/smali/SmaliDirective;

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->smaliDirective:Lcom/reandroid/dex/smali/SmaliDirective;

    goto :goto_0

    .line 67
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null AnnotationVisibility"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 71
    :cond_1
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->ANNOTATION:Lcom/reandroid/dex/smali/SmaliDirective;

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->smaliDirective:Lcom/reandroid/dex/smali/SmaliDirective;

    .line 73
    :goto_0
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliAnnotationItem;->visibility:Lcom/reandroid/dex/common/AnnotationVisibility;

    return-void
.end method
