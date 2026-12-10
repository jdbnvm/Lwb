.class Lcom/inject/OverlayHost$4;
.super Ljava/lang/Object;
.source "OverlayHost.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/OverlayHost;->attachWhenAllowed()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 203
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 206
    invoke-static {}, Lcom/inject/OverlayHost;->access$000()V

    .line 207
    return-void
.end method
