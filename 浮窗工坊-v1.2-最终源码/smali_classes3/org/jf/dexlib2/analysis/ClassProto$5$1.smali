.class Lorg/jf/dexlib2/analysis/ClassProto$5$1;
.super Ljava/lang/Object;
.source "ClassProto.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/analysis/ClassProto$5;->getSortedInstanceFields(Lorg/jf/dexlib2/iface/ClassDef;)Ljava/util/ArrayList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lorg/jf/dexlib2/iface/Field;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lorg/jf/dexlib2/analysis/ClassProto$5;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/analysis/ClassProto$5;)V
    .locals 0

    .line 781
    iput-object p1, p0, Lorg/jf/dexlib2/analysis/ClassProto$5$1;->this$1:Lorg/jf/dexlib2/analysis/ClassProto$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 781
    check-cast p1, Lorg/jf/dexlib2/iface/Field;

    check-cast p2, Lorg/jf/dexlib2/iface/Field;

    invoke-virtual {p0, p1, p2}, Lorg/jf/dexlib2/analysis/ClassProto$5$1;->compare(Lorg/jf/dexlib2/iface/Field;Lorg/jf/dexlib2/iface/Field;)I

    move-result p0

    return p0
.end method

.method public compare(Lorg/jf/dexlib2/iface/Field;Lorg/jf/dexlib2/iface/Field;)I
    .locals 1

    .line 783
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/ClassProto$5$1;->this$1:Lorg/jf/dexlib2/analysis/ClassProto$5;

    invoke-static {v0, p1}, Lorg/jf/dexlib2/analysis/ClassProto$5;->access$300(Lorg/jf/dexlib2/analysis/ClassProto$5;Lorg/jf/dexlib2/iface/reference/FieldReference;)I

    move-result v0

    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto$5$1;->this$1:Lorg/jf/dexlib2/analysis/ClassProto$5;

    invoke-static {p0, p2}, Lorg/jf/dexlib2/analysis/ClassProto$5;->access$300(Lorg/jf/dexlib2/analysis/ClassProto$5;Lorg/jf/dexlib2/iface/reference/FieldReference;)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    if-eqz p0, :cond_0

    return p0

    .line 788
    :cond_0
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/Field;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2}, Lorg/jf/dexlib2/iface/Field;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_1

    return p0

    .line 792
    :cond_1
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/Field;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2}, Lorg/jf/dexlib2/iface/Field;->getType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method
