.class public abstract Lorg/jf/baksmali/CommentProvider;
.super Ljava/lang/Object;
.source "CommentProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jf/baksmali/CommentProvider$CommentMap;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract getComment(I)Ljava/lang/String;
.end method
