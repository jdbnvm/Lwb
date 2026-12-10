.class public Lorg/jf/baksmali/Adaptors/MethodDefinition$LabelCache;
.super Ljava/lang/Object;
.source "MethodDefinition.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/baksmali/Adaptors/MethodDefinition;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LabelCache"
.end annotation


# instance fields
.field protected labels:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lorg/jf/baksmali/Adaptors/LabelMethodItem;",
            "Lorg/jf/baksmali/Adaptors/LabelMethodItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 668
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 666
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition$LabelCache;->labels:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public getLabels()Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/jf/baksmali/Adaptors/LabelMethodItem;",
            ">;"
        }
    .end annotation

    .line 682
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition$LabelCache;->labels:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public internLabel(Lorg/jf/baksmali/Adaptors/LabelMethodItem;)Lorg/jf/baksmali/Adaptors/LabelMethodItem;
    .locals 1

    .line 672
    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition$LabelCache;->labels:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/baksmali/Adaptors/LabelMethodItem;

    if-eqz v0, :cond_0

    return-object v0

    .line 676
    :cond_0
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/MethodDefinition$LabelCache;->labels:Ljava/util/HashMap;

    invoke-virtual {p0, p1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method
