.class Lorg/jf/dexlib2/builder/MutableMethodImplementation$3;
.super Ljava/lang/Object;
.source "MutableMethodImplementation.java"

# interfaces
.implements Ljava/util/function/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/builder/MutableMethodImplementation;->getDebugItems()Ljava/lang/Iterable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Function<",
        "Lorg/jf/dexlib2/builder/MethodLocation;",
        "Ljava/lang/Iterable<",
        "+",
        "Lorg/jf/dexlib2/iface/debug/DebugItem;",
        ">;>;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field final synthetic this$0:Lorg/jf/dexlib2/builder/MutableMethodImplementation;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 181
    const-class v0, Lorg/jf/dexlib2/builder/MutableMethodImplementation;

    return-void
.end method

.method constructor <init>(Lorg/jf/dexlib2/builder/MutableMethodImplementation;)V
    .locals 0

    .line 181
    iput-object p1, p0, Lorg/jf/dexlib2/builder/MutableMethodImplementation$3;->this$0:Lorg/jf/dexlib2/builder/MutableMethodImplementation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lorg/jf/dexlib2/builder/MethodLocation;)Ljava/lang/Iterable;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/builder/MethodLocation;",
            ")",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/jf/dexlib2/iface/debug/DebugItem;",
            ">;"
        }
    .end annotation

    .line 185
    iget-object p0, p0, Lorg/jf/dexlib2/builder/MutableMethodImplementation$3;->this$0:Lorg/jf/dexlib2/builder/MutableMethodImplementation;

    invoke-static {p0}, Lorg/jf/dexlib2/builder/MutableMethodImplementation;->access$100(Lorg/jf/dexlib2/builder/MutableMethodImplementation;)Z

    move-result p0

    if-nez p0, :cond_0

    .line 189
    invoke-virtual {p1}, Lorg/jf/dexlib2/builder/MethodLocation;->getDebugItems()Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 186
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "This iterator was invalidated by a change to this MutableMethodImplementation."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 181
    check-cast p1, Lorg/jf/dexlib2/builder/MethodLocation;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/builder/MutableMethodImplementation$3;->apply(Lorg/jf/dexlib2/builder/MethodLocation;)Ljava/lang/Iterable;

    move-result-object p0

    return-object p0
.end method
