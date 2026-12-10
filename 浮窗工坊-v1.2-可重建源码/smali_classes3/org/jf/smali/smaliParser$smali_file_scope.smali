.class public Lorg/jf/smali/smaliParser$smali_file_scope;
.super Ljava/lang/Object;
.source "smaliParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/smali/smaliParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "smali_file_scope"
.end annotation


# instance fields
.field classAnnotations:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/antlr/runtime/tree/CommonTree;",
            ">;"
        }
    .end annotation
.end field

.field hasClassSpec:Z

.field hasSourceSpec:Z

.field hasSuperSpec:Z


# direct methods
.method protected constructor <init>()V
    .locals 0

    .line 489
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
