.class final Lcom/inject/ToolState;
.super Ljava/lang/Object;
.source "ToolState.java"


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

    .line 5
    const/4 v0, 0x1

    sput v0, Lcom/inject/ToolState;->type:I

    .line 6
    const/4 v0, 0x0

    sput v0, Lcom/inject/ToolState;->op:I

    .line 7
    new-array v1, v0, [J

    sput-object v1, Lcom/inject/ToolState;->results:[J

    .line 8
    new-array v0, v0, [D

    sput-object v0, Lcom/inject/ToolState;->vals:[D

    .line 9
    const-string v0, ""

    sput-object v0, Lcom/inject/ToolState;->valueText:Ljava/lang/String;

    .line 10
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    sput-wide v0, Lcom/inject/ToolState;->lastValue:D

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    return-void
.end method
