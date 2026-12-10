.class Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$2;
.super Ljava/util/AbstractList;
.source "DexBackedClassDef.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->getInterfaceDef()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Lorg/jf/dexlib2/dexbacked/DexBackedInterfaceDef;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

.field final synthetic val$size:I


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;I)V
    .locals 0

    .line 177
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$2;->this$0:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    iput p2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$2;->val$size:I

    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 177
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$2;->get(I)Lorg/jf/dexlib2/dexbacked/DexBackedInterfaceDef;

    move-result-object p0

    return-object p0
.end method

.method public get(I)Lorg/jf/dexlib2/dexbacked/DexBackedInterfaceDef;
    .locals 1

    .line 181
    new-instance v0, Lorg/jf/dexlib2/dexbacked/DexBackedInterfaceDef;

    iget-object p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$2;->this$0:Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    invoke-direct {v0, p0, p1}, Lorg/jf/dexlib2/dexbacked/DexBackedInterfaceDef;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;I)V

    return-object v0
.end method

.method public size()I
    .locals 0

    .line 185
    iget p0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef$2;->val$size:I

    return p0
.end method
