.class public interface abstract Lcom/reandroid/xml/base/Element;
.super Ljava/lang/Object;
.source "Element.java"

# interfaces
.implements Lcom/reandroid/xml/base/NodeTree;
.implements Lcom/reandroid/xml/base/NamedNode;
.implements Lcom/reandroid/xml/base/NodeFactory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lcom/reandroid/xml/base/Node;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/reandroid/xml/base/NodeTree<",
        "TT;>;",
        "Lcom/reandroid/xml/base/NamedNode;",
        "Lcom/reandroid/xml/base/NodeFactory;"
    }
.end annotation


# virtual methods
.method public abstract getAttributeAt(I)Lcom/reandroid/xml/base/Attribute;
.end method

.method public abstract getAttributeCount()I
.end method

.method public abstract getAttributes()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/xml/base/Attribute;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getNamespaceAt(I)Lcom/reandroid/common/Namespace;
.end method

.method public abstract getNamespaceCount()I
.end method

.method public abstract getNamespaces()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/common/Namespace;",
            ">;"
        }
    .end annotation
.end method

.method public abstract newAttribute()Lcom/reandroid/xml/base/Attribute;
.end method

.method public abstract newElement()Lcom/reandroid/xml/base/Element;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/xml/base/Element<",
            "TT;>;"
        }
    .end annotation
.end method

.method public abstract newNamespace(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/common/Namespace;
.end method
