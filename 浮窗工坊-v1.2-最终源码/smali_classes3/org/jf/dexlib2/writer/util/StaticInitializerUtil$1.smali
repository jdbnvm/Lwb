.class Lorg/jf/dexlib2/writer/util/StaticInitializerUtil$1;
.super Lorg/jf/dexlib2/base/value/BaseArrayEncodedValue;
.source "StaticInitializerUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/writer/util/StaticInitializerUtil;->getStaticInitializers(Ljava/util/Set;)Lorg/jf/dexlib2/iface/value/ArrayEncodedValue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$lastIndex:I

.field final synthetic val$sortedStaticFields:Ljava/util/Set;


# direct methods
.method constructor <init>(Ljava/util/Set;I)V
    .locals 0

    .line 56
    iput-object p1, p0, Lorg/jf/dexlib2/writer/util/StaticInitializerUtil$1;->val$sortedStaticFields:Ljava/util/Set;

    iput p2, p0, Lorg/jf/dexlib2/writer/util/StaticInitializerUtil$1;->val$lastIndex:I

    invoke-direct {p0}, Lorg/jf/dexlib2/base/value/BaseArrayEncodedValue;-><init>()V

    return-void
.end method


# virtual methods
.method public getValue()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jf/dexlib2/iface/value/EncodedValue;",
            ">;"
        }
    .end annotation

    .line 60
    iget-object v0, p0, Lorg/jf/dexlib2/writer/util/StaticInitializerUtil$1;->val$sortedStaticFields:Ljava/util/Set;

    invoke-static {}, Lorg/jf/dexlib2/writer/util/StaticInitializerUtil;->access$000()Ljava/util/function/Function;

    move-result-object v1

    iget p0, p0, Lorg/jf/dexlib2/writer/util/StaticInitializerUtil$1;->val$lastIndex:I

    add-int/lit8 p0, p0, 0x1

    invoke-static {v0, v1, p0}, Lorg/jf/util/collection/ListUtil;->transform(Ljava/util/Collection;Ljava/util/function/Function;I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
