.class public interface abstract Lcom/reandroid/dex/smali/formatters/ResourceIdComment;
.super Ljava/lang/Object;
.source "ResourceIdComment.java"

# interfaces
.implements Lcom/reandroid/dex/smali/formatters/SmaliComment;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/smali/formatters/ResourceIdComment$ResourceTableComment;
    }
.end annotation


# direct methods
.method public static of(Lcom/reandroid/arsc/chunk/PackageBlock;)Lcom/reandroid/dex/smali/formatters/ResourceIdComment;
    .locals 1

    .line 40
    new-instance v0, Lcom/reandroid/dex/smali/formatters/ResourceIdComment$ResourceTableComment;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/smali/formatters/ResourceIdComment$ResourceTableComment;-><init>(Lcom/reandroid/arsc/chunk/PackageBlock;)V

    return-object v0
.end method

.method public static of(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/util/Locale;)Lcom/reandroid/dex/smali/formatters/ResourceIdComment;
    .locals 1

    .line 37
    new-instance v0, Lcom/reandroid/dex/smali/formatters/ResourceIdComment$ResourceTableComment;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/smali/formatters/ResourceIdComment$ResourceTableComment;-><init>(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/util/Locale;)V

    return-object v0
.end method


# virtual methods
.method public abstract writeComment(Lcom/reandroid/dex/smali/SmaliWriter;I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
