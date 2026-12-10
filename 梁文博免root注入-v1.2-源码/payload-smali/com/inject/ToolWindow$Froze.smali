.class Lcom/inject/ToolWindow$Froze;
.super Ljava/lang/Object;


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

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/inject/ToolWindow$Froze;->type:I

    iput-wide p2, p0, Lcom/inject/ToolWindow$Froze;->val:D

    return-void
.end method
