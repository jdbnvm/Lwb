.class Lcom/inject/ToolWindow$Froze;
.super Ljava/lang/Object;
.source "ToolWindow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/inject/ToolWindow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Froze"
.end annotation


# instance fields
.field final type:I

.field final val:D


# direct methods
.method constructor <init>(ID)V
    .locals 0

    .line 683
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 684
    iput p1, p0, Lcom/inject/ToolWindow$Froze;->type:I

    .line 685
    iput-wide p2, p0, Lcom/inject/ToolWindow$Froze;->val:D

    .line 686
    return-void
.end method
