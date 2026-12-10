.class public interface abstract Lcom/reandroid/dex/ins/PayloadEntry;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/reandroid/arsc/item/IntegerReference;
.implements Lcom/reandroid/dex/smali/SmaliFormat;


# virtual methods
.method public abstract getIndex()I
.end method

.method public abstract getOwnerInstruction()Lcom/reandroid/dex/ins/PayloadData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/ins/PayloadData<",
            "*>;"
        }
    .end annotation
.end method
