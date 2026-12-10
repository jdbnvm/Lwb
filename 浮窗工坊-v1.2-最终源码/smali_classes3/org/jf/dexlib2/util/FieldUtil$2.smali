.class Lorg/jf/dexlib2/util/FieldUtil$2;
.super Ljava/lang/Object;
.source "FieldUtil.java"

# interfaces
.implements Ljava/util/function/Predicate;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/util/FieldUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Predicate<",
        "Lorg/jf/dexlib2/iface/Field;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic test(Ljava/lang/Object;)Z
    .locals 0

    .line 49
    check-cast p1, Lorg/jf/dexlib2/iface/Field;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/util/FieldUtil$2;->test(Lorg/jf/dexlib2/iface/Field;)Z

    move-result p0

    return p0
.end method

.method public test(Lorg/jf/dexlib2/iface/Field;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 52
    invoke-static {p1}, Lorg/jf/dexlib2/util/FieldUtil;->isStatic(Lorg/jf/dexlib2/iface/Field;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
