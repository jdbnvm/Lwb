.class Lorg/jf/dexlib2/analysis/ClassProto$1;
.super Ljava/lang/Object;
.source "ClassProto.java"

# interfaces
.implements Ljava/util/function/Supplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/analysis/ClassProto;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Supplier<",
        "Lorg/jf/dexlib2/iface/ClassDef;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/dexlib2/analysis/ClassProto;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/analysis/ClassProto;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lorg/jf/dexlib2/analysis/ClassProto$1;->this$0:Lorg/jf/dexlib2/analysis/ClassProto;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 100
    invoke-virtual {p0}, Lorg/jf/dexlib2/analysis/ClassProto$1;->get()Lorg/jf/dexlib2/iface/ClassDef;

    move-result-object p0

    return-object p0
.end method

.method public get()Lorg/jf/dexlib2/iface/ClassDef;
    .locals 1

    .line 102
    iget-object v0, p0, Lorg/jf/dexlib2/analysis/ClassProto$1;->this$0:Lorg/jf/dexlib2/analysis/ClassProto;

    iget-object v0, v0, Lorg/jf/dexlib2/analysis/ClassProto;->classPath:Lorg/jf/dexlib2/analysis/ClassPath;

    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto$1;->this$0:Lorg/jf/dexlib2/analysis/ClassProto;

    iget-object p0, p0, Lorg/jf/dexlib2/analysis/ClassProto;->type:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lorg/jf/dexlib2/analysis/ClassPath;->getClassDef(Ljava/lang/String;)Lorg/jf/dexlib2/iface/ClassDef;

    move-result-object p0

    return-object p0
.end method
