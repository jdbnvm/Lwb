.class public final synthetic Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$Writable;


# instance fields
.field public final synthetic f$0:Lorg/jf/baksmali/formatter/BaksmaliWriter;

.field public final synthetic f$1:Lorg/jf/dexlib2/iface/reference/Reference$InvalidReferenceException;


# direct methods
.method public synthetic constructor <init>(Lorg/jf/baksmali/formatter/BaksmaliWriter;Lorg/jf/dexlib2/iface/reference/Reference$InvalidReferenceException;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$$ExternalSyntheticLambda3;->f$0:Lorg/jf/baksmali/formatter/BaksmaliWriter;

    iput-object p2, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$$ExternalSyntheticLambda3;->f$1:Lorg/jf/dexlib2/iface/reference/Reference$InvalidReferenceException;

    return-void
.end method


# virtual methods
.method public final write()V
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$$ExternalSyntheticLambda3;->f$0:Lorg/jf/baksmali/formatter/BaksmaliWriter;

    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$$ExternalSyntheticLambda3;->f$1:Lorg/jf/dexlib2/iface/reference/Reference$InvalidReferenceException;

    invoke-static {v0, p0}, Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;->lambda$writeTo$3(Lorg/jf/baksmali/formatter/BaksmaliWriter;Lorg/jf/dexlib2/iface/reference/Reference$InvalidReferenceException;)V

    return-void
.end method
