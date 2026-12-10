.class public interface abstract Lcom/reandroid/xml/base/Document;
.super Ljava/lang/Object;
.source "Document.java"

# interfaces
.implements Lcom/reandroid/xml/base/Node;
.implements Lcom/reandroid/xml/base/NodeFactory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E::",
        "Lcom/reandroid/xml/base/Element<",
        "*>;>",
        "Ljava/lang/Object;",
        "Lcom/reandroid/xml/base/Node;",
        "Lcom/reandroid/xml/base/NodeFactory;"
    }
.end annotation


# virtual methods
.method public abstract getDocumentElement()Lcom/reandroid/xml/base/Element;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation
.end method
