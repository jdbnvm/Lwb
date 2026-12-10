.class public interface abstract Lcom/reandroid/dex/smali/formatters/ClassComment;
.super Ljava/lang/Object;
.source "ClassComment.java"

# interfaces
.implements Lcom/reandroid/dex/smali/formatters/SmaliComment;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/smali/formatters/ClassComment$ClassImplementComment;,
        Lcom/reandroid/dex/smali/formatters/ClassComment$ClassExtendComment;
    }
.end annotation


# virtual methods
.method public abstract writeComment(Lcom/reandroid/dex/smali/SmaliWriter;Lcom/reandroid/dex/key/TypeKey;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
