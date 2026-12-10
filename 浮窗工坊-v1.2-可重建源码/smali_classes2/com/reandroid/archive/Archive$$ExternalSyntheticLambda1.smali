.class public final synthetic Lcom/reandroid/archive/Archive$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/archive/Archive;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/archive/Archive;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/archive/Archive$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/archive/Archive;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/archive/Archive$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/archive/Archive;

    check-cast p1, Lcom/reandroid/archive/ArchiveEntry;

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/Archive;->createInputSource(Lcom/reandroid/archive/ArchiveEntry;)Lcom/reandroid/archive/InputSource;

    move-result-object p0

    return-object p0
.end method
