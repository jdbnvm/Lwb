.class public final synthetic Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$Writable;


# instance fields
.field public final synthetic f$0:Lorg/jf/baksmali/formatter/BaksmaliWriter;

.field public final synthetic f$1:Lorg/jf/dexlib2/iface/reference/Reference;


# direct methods
.method public synthetic constructor <init>(Lorg/jf/baksmali/formatter/BaksmaliWriter;Lorg/jf/dexlib2/iface/reference/Reference;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$$ExternalSyntheticLambda2;->f$0:Lorg/jf/baksmali/formatter/BaksmaliWriter;

    iput-object p2, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$$ExternalSyntheticLambda2;->f$1:Lorg/jf/dexlib2/iface/reference/Reference;

    return-void
.end method


# virtual methods
.method public final write()V
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$$ExternalSyntheticLambda2;->f$0:Lorg/jf/baksmali/formatter/BaksmaliWriter;

    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$$ExternalSyntheticLambda2;->f$1:Lorg/jf/dexlib2/iface/reference/Reference;

    invoke-static {v0, p0}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->lambda$writeTo$2(Lorg/jf/baksmali/formatter/BaksmaliWriter;Lorg/jf/dexlib2/iface/reference/Reference;)V

    return-void
.end method
