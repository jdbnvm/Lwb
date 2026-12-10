.class Lorg/jf/dexlib2/writer/builder/BuilderClassPool$1;
.super Ljava/lang/Object;
.source "BuilderClassPool.java"

# interfaces
.implements Ljava/util/Map$Entry;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/writer/builder/BuilderClassPool;->getClassEntryByType(Lorg/jf/dexlib2/writer/builder/BuilderTypeReference;)Ljava/util/Map$Entry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Map$Entry<",
        "Lorg/jf/dexlib2/writer/builder/BuilderClassDef;",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/dexlib2/writer/builder/BuilderClassPool;

.field final synthetic val$classDef:Lorg/jf/dexlib2/writer/builder/BuilderClassDef;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/writer/builder/BuilderClassPool;Lorg/jf/dexlib2/writer/builder/BuilderClassDef;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool$1;->this$0:Lorg/jf/dexlib2/writer/builder/BuilderClassPool;

    iput-object p2, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool$1;->val$classDef:Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic getKey()Ljava/lang/Object;
    .locals 0

    .line 109
    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool$1;->getKey()Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lorg/jf/dexlib2/writer/builder/BuilderClassDef;
    .locals 0

    .line 111
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool$1;->val$classDef:Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    return-object p0
.end method

.method public getValue()Ljava/lang/Integer;
    .locals 0

    .line 115
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool$1;->val$classDef:Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    iget p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->classDefIndex:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getValue()Ljava/lang/Object;
    .locals 0

    .line 109
    invoke-virtual {p0}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool$1;->getValue()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public setValue(Ljava/lang/Integer;)Ljava/lang/Integer;
    .locals 0

    .line 119
    iget-object p0, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassPool$1;->val$classDef:Lorg/jf/dexlib2/writer/builder/BuilderClassDef;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/writer/builder/BuilderClassDef;->classDefIndex:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 109
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/writer/builder/BuilderClassPool$1;->setValue(Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
