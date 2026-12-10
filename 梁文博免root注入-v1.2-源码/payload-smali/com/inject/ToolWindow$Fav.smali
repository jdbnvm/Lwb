.class Lcom/inject/ToolWindow$Fav;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/inject/ToolWindow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Fav"
.end annotation


# instance fields
.field final addr:J

.field final type:I


# direct methods
.method constructor <init>(JI)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/inject/ToolWindow$Fav;->addr:J

    iput p3, p0, Lcom/inject/ToolWindow$Fav;->type:I

    return-void
.end method
