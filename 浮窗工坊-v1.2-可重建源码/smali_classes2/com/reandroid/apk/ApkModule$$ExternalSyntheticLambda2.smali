.class public final synthetic Lcom/reandroid/apk/ApkModule$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Lcom/reandroid/arsc/value/ResConfig;


# direct methods
.method public synthetic constructor <init>(ILcom/reandroid/arsc/value/ResConfig;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/reandroid/apk/ApkModule$$ExternalSyntheticLambda2;->f$0:I

    iput-object p2, p0, Lcom/reandroid/apk/ApkModule$$ExternalSyntheticLambda2;->f$1:Lcom/reandroid/arsc/value/ResConfig;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    .line 0
    iget v0, p0, Lcom/reandroid/apk/ApkModule$$ExternalSyntheticLambda2;->f$0:I

    iget-object p0, p0, Lcom/reandroid/apk/ApkModule$$ExternalSyntheticLambda2;->f$1:Lcom/reandroid/arsc/value/ResConfig;

    check-cast p1, Lcom/reandroid/arsc/value/Entry;

    invoke-static {v0, p0, p1}, Lcom/reandroid/apk/ApkModule;->lambda$filterResFileEntries$2(ILcom/reandroid/arsc/value/ResConfig;Lcom/reandroid/arsc/value/Entry;)Z

    move-result p0

    return p0
.end method
