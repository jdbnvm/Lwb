.class public abstract Lorg/jf/dexlib2/analysis/InlineMethodResolver;
.super Ljava/lang/Object;
.source "InlineMethodResolver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jf/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version36;,
        Lorg/jf/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version35;
    }
.end annotation


# static fields
.field public static final DIRECT:I = 0x2

.field public static final STATIC:I = 0x8

.field public static final VIRTUAL:I = 0x1


# direct methods
.method protected constructor <init>()V
    .locals 0

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;
    .locals 0

    .line 45
    invoke-static {p0, p1, p2, p3, p4}, Lorg/jf/dexlib2/analysis/InlineMethodResolver;->inlineMethod(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object p0

    return-object p0
.end method

.method public static createInlineMethodResolver(I)Lorg/jf/dexlib2/analysis/InlineMethodResolver;
    .locals 2

    const/16 v0, 0x23

    if-ne p0, v0, :cond_0

    .line 56
    new-instance p0, Lorg/jf/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version35;

    invoke-direct {p0}, Lorg/jf/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version35;-><init>()V

    return-object p0

    :cond_0
    const/16 v0, 0x24

    if-ne p0, v0, :cond_1

    .line 58
    new-instance p0, Lorg/jf/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version36;

    invoke-direct {p0}, Lorg/jf/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version36;-><init>()V

    return-object p0

    .line 60
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "odex version %d is not supported yet"

    invoke-static {v1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static inlineMethod(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;
    .locals 9

    .line 70
    invoke-static {p3}, Lorg/jf/dexlib2/immutable/util/ParamUtil;->parseParamString(Ljava/lang/String;)Ljava/lang/Iterable;

    move-result-object p3

    invoke-static {p3}, Lorg/jf/util/collection/ListUtil;->copyOf(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    .line 71
    new-instance v0, Lorg/jf/dexlib2/immutable/ImmutableMethod;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v6, 0x0

    move v5, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p4

    invoke-direct/range {v0 .. v8}, Lorg/jf/dexlib2/immutable/ImmutableMethod;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;ILjava/util/Set;Ljava/util/Set;Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;)V

    return-object v0
.end method


# virtual methods
.method public abstract resolveExecuteInline(Lorg/jf/dexlib2/analysis/AnalyzedInstruction;)Lorg/jf/dexlib2/iface/Method;
.end method
