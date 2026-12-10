.class final Lcom/inject/ToolState;
.super Ljava/lang/Object;


# static fields
.field static volatile lastValue:D

.field static volatile op:I

.field static volatile results:[J

.field static volatile type:I

.field static volatile vals:[D

.field static volatile valueText:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x1

    sput v0, Lcom/inject/ToolState;->type:I

    const/4 v0, 0x0

    sput v0, Lcom/inject/ToolState;->op:I

    new-array v1, v0, [J

    sput-object v1, Lcom/inject/ToolState;->results:[J

    new-array v0, v0, [D

    sput-object v0, Lcom/inject/ToolState;->vals:[D

    const-string v0, ""

    sput-object v0, Lcom/inject/ToolState;->valueText:Ljava/lang/String;

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    sput-wide v0, Lcom/inject/ToolState;->lastValue:D

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
