.class public Lcom/reandroid/dex/debug/DebugEndSequence;
.super Lcom/reandroid/dex/debug/DebugElementBlock;


# static fields
.field public static final INSTANCE:Lcom/reandroid/dex/debug/DebugEndSequence;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/reandroid/dex/debug/DebugEndSequence;

    invoke-direct {v0}, Lcom/reandroid/dex/debug/DebugEndSequence;-><init>()V

    sput-object v0, Lcom/reandroid/dex/debug/DebugEndSequence;->INSTANCE:Lcom/reandroid/dex/debug/DebugEndSequence;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    sget-object v1, Lcom/reandroid/dex/debug/DebugElementType;->END_SEQUENCE:Lcom/reandroid/dex/debug/DebugElementType;

    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/debug/DebugElementBlock;-><init>(ILcom/reandroid/dex/debug/DebugElementType;)V

    return-void
.end method


# virtual methods
.method public getElementType()Lcom/reandroid/dex/debug/DebugElementType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "Lcom/reandroid/dex/debug/DebugEndSequence;",
            ">;"
        }
    .end annotation

    sget-object p0, Lcom/reandroid/dex/debug/DebugElementType;->END_SEQUENCE:Lcom/reandroid/dex/debug/DebugElementType;

    return-object p0
.end method
