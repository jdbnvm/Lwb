.class Lcom/reandroid/utils/collection/MultiMap$EntryList;
.super Lcom/reandroid/utils/collection/ArrayCollection;
.source "MultiMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/utils/collection/MultiMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "EntryList"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/reandroid/utils/collection/ArrayCollection<",
        "TT;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 436
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>([Ljava/lang/Object;)V

    return-void
.end method
