.class Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator$1;
.super Ljava/lang/Object;
.source "AnnotationsDirectory.java"

# interfaces
.implements Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public reset()V
    .locals 0

    return-void
.end method

.method public seekTo(I)I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
