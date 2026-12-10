.class Lorg/jf/dexlib2/writer/builder/BuilderClassDef$1;
.super Ljava/lang/Object;
.source "BuilderClassDef.java"

# interfaces
.implements Ljava/util/function/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->getInterfaces()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Function<",
        "Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/dexlib2/writer/builder/BuilderClassDef;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef$1;->this$0:Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 132
    check-cast p1, Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassDef$1;->apply(Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public apply(Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;)Ljava/lang/String;
    .locals 0

    .line 135
    invoke-virtual {p1}, Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
