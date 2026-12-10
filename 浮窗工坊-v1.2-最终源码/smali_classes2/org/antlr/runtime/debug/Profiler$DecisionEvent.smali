.class public Lorg/antlr/runtime/debug/Profiler$DecisionEvent;
.super Ljava/lang/Object;
.source "Profiler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/antlr/runtime/debug/Profiler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DecisionEvent"
.end annotation


# instance fields
.field public backtracks:Z

.field public decision:Lorg/antlr/runtime/debug/Profiler$DecisionDescriptor;

.field public evalSemPred:Z

.field public k:I

.field public numMemoizationCacheHits:I

.field public numMemoizationCacheMisses:I

.field public startIndex:I

.field public startTime:J

.field public stopTime:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
