.class interface abstract Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem$Writable;
.super Ljava/lang/Object;
.source "InstructionMethodItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/baksmali/Adaptors/Format/InstructionMethodItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "Writable"
.end annotation


# virtual methods
.method public abstract write()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
