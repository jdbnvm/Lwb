.class public abstract Lorg/jf/baksmali/Adaptors/Debug/DebugMethodItem;
.super Lorg/jf/baksmali/Adaptors/MethodItem;
.source "DebugMethodItem.java"


# instance fields
.field private final sortOrder:I


# direct methods
.method protected constructor <init>(II)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lorg/jf/baksmali/Adaptors/MethodItem;-><init>(I)V

    .line 46
    iput p2, p0, Lorg/jf/baksmali/Adaptors/Debug/DebugMethodItem;->sortOrder:I

    return-void
.end method

.method public static build(Lorg/jf/baksmali/Adaptors/ClassDefinition;Lorg/jf/baksmali/Adaptors/RegisterFormatter;Lorg/jf/dexlib2/iface/debug/DebugItem;)Lorg/jf/baksmali/Adaptors/Debug/DebugMethodItem;
    .locals 6

    .line 55
    invoke-interface {p2}, Lorg/jf/dexlib2/iface/debug/DebugItem;->getCodeAddress()I

    move-result v2

    .line 56
    invoke-interface {p2}, Lorg/jf/dexlib2/iface/debug/DebugItem;->getDebugItemType()I

    move-result v0

    const/4 v1, -0x4

    packed-switch v0, :pswitch_data_0

    .line 73
    :pswitch_0
    new-instance p0, Lorg/jf/util/ExceptionWithContext;

    invoke-interface {p2}, Lorg/jf/dexlib2/iface/debug/DebugItem;->getDebugItemType()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "Invalid debug item type: %d"

    invoke-direct {p0, p2, p1}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    .line 71
    :pswitch_1
    new-instance p0, Lorg/jf/baksmali/Adaptors/Debug/LineNumberMethodItem;

    const/4 p1, -0x2

    check-cast p2, Lorg/jf/dexlib2/iface/debug/LineNumber;

    invoke-direct {p0, v2, p1, p2}, Lorg/jf/baksmali/Adaptors/Debug/LineNumberMethodItem;-><init>(IILorg/jf/dexlib2/iface/debug/LineNumber;)V

    return-object p0

    .line 69
    :pswitch_2
    new-instance p0, Lorg/jf/baksmali/Adaptors/Debug/SetSourceFileMethodItem;

    const/4 p1, -0x3

    check-cast p2, Lorg/jf/dexlib2/iface/debug/SetSourceFile;

    invoke-direct {p0, v2, p1, p2}, Lorg/jf/baksmali/Adaptors/Debug/SetSourceFileMethodItem;-><init>(IILorg/jf/dexlib2/iface/debug/SetSourceFile;)V

    return-object p0

    .line 65
    :pswitch_3
    new-instance p0, Lorg/jf/baksmali/Adaptors/Debug/BeginEpilogueMethodItem;

    invoke-direct {p0, v2, v1}, Lorg/jf/baksmali/Adaptors/Debug/BeginEpilogueMethodItem;-><init>(II)V

    return-object p0

    .line 67
    :pswitch_4
    new-instance p0, Lorg/jf/baksmali/Adaptors/Debug/EndPrologueMethodItem;

    invoke-direct {p0, v2, v1}, Lorg/jf/baksmali/Adaptors/Debug/EndPrologueMethodItem;-><init>(II)V

    return-object p0

    .line 62
    :pswitch_5
    new-instance v0, Lorg/jf/baksmali/Adaptors/Debug/RestartLocalMethodItem;

    const/4 v3, -0x1

    move-object v5, p2

    check-cast v5, Lorg/jf/dexlib2/iface/debug/RestartLocal;

    move-object v1, p0

    move-object v4, p1

    invoke-direct/range {v0 .. v5}, Lorg/jf/baksmali/Adaptors/Debug/RestartLocalMethodItem;-><init>(Lorg/jf/baksmali/Adaptors/ClassDefinition;IILorg/jf/baksmali/Adaptors/RegisterFormatter;Lorg/jf/dexlib2/iface/debug/RestartLocal;)V

    return-object v0

    :pswitch_6
    move-object v4, p1

    .line 60
    new-instance p0, Lorg/jf/baksmali/Adaptors/Debug/EndLocalMethodItem;

    const/4 p1, -0x1

    check-cast p2, Lorg/jf/dexlib2/iface/debug/EndLocal;

    invoke-direct {p0, v2, p1, v4, p2}, Lorg/jf/baksmali/Adaptors/Debug/EndLocalMethodItem;-><init>(IILorg/jf/baksmali/Adaptors/RegisterFormatter;Lorg/jf/dexlib2/iface/debug/EndLocal;)V

    return-object p0

    :pswitch_7
    move-object v1, p0

    move-object v4, p1

    .line 58
    new-instance v0, Lorg/jf/baksmali/Adaptors/Debug/StartLocalMethodItem;

    const/4 v3, -0x1

    move-object v5, p2

    check-cast v5, Lorg/jf/dexlib2/iface/debug/StartLocal;

    invoke-direct/range {v0 .. v5}, Lorg/jf/baksmali/Adaptors/Debug/StartLocalMethodItem;-><init>(Lorg/jf/baksmali/Adaptors/ClassDefinition;IILorg/jf/baksmali/Adaptors/RegisterFormatter;Lorg/jf/dexlib2/iface/debug/StartLocal;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_7
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method


# virtual methods
.method public getSortOrder()D
    .locals 2

    .line 50
    iget p0, p0, Lorg/jf/baksmali/Adaptors/Debug/DebugMethodItem;->sortOrder:I

    int-to-double v0, p0

    return-wide v0
.end method
