.class public final synthetic Lcom/reandroid/apkeditor/protect/DexConfuser$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/reandroid/apkeditor/protect/DexConfuser$$ExternalSyntheticLambda0;->f$0:I

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    .line 0
    iget p0, p0, Lcom/reandroid/apkeditor/protect/DexConfuser$$ExternalSyntheticLambda0;->f$0:I

    check-cast p1, Lcom/reandroid/apkeditor/protect/DexConfuseTask;

    invoke-static {p0, p1}, Lcom/reandroid/apkeditor/protect/DexConfuser;->lambda$getTasks$0(ILcom/reandroid/apkeditor/protect/DexConfuseTask;)Z

    move-result p0

    return p0
.end method
