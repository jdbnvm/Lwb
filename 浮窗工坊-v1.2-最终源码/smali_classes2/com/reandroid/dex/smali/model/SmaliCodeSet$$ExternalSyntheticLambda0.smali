.class public final synthetic Lcom/reandroid/dex/smali/model/SmaliCodeSet$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/smali/model/SmaliLabel;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/smali/model/SmaliLabel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliCodeSet$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/dex/smali/model/SmaliLabel;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliCodeSet$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/dex/smali/model/SmaliLabel;

    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliInstruction;

    invoke-static {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->lambda$getInstructions$0(Lcom/reandroid/dex/smali/model/SmaliLabel;Lcom/reandroid/dex/smali/model/SmaliInstruction;)Z

    move-result p0

    return p0
.end method
