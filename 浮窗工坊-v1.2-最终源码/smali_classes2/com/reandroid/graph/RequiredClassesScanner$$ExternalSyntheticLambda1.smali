.class public final synthetic Lcom/reandroid/graph/RequiredClassesScanner$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/graph/VitalClassesSet;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/graph/VitalClassesSet;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/graph/RequiredClassesScanner$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/graph/VitalClassesSet;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/graph/RequiredClassesScanner$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/graph/VitalClassesSet;

    check-cast p1, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/graph/VitalClassesSet;->containsSourceString(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result p0

    return p0
.end method
