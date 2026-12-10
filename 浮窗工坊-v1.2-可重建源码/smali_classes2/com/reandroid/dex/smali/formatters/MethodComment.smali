.class public interface abstract Lcom/reandroid/dex/smali/formatters/MethodComment;
.super Ljava/lang/Object;
.source "MethodComment.java"

# interfaces
.implements Lcom/reandroid/dex/smali/formatters/SmaliComment;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/smali/formatters/MethodComment$MethodImplementComment;,
        Lcom/reandroid/dex/smali/formatters/MethodComment$MethodOverrideComment;
    }
.end annotation


# virtual methods
.method public abstract writeComment(Lcom/reandroid/dex/smali/SmaliWriter;Lcom/reandroid/dex/key/MethodKey;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
