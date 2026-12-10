.class public final synthetic Lcom/reandroid/xml/XMLPath$CombinedPath$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 0
    check-cast p1, Lcom/reandroid/xml/XMLPath;

    check-cast p2, Lcom/reandroid/xml/XMLPath;

    invoke-virtual {p1, p2}, Lcom/reandroid/xml/XMLPath;->compareName(Lcom/reandroid/xml/XMLPath;)I

    move-result p0

    return p0
.end method
