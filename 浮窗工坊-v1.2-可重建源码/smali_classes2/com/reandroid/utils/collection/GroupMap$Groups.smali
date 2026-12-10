.class Lcom/reandroid/utils/collection/GroupMap$Groups;
.super Lcom/reandroid/utils/collection/ArrayCollection;
.source "GroupMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/utils/collection/GroupMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Groups"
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
.method constructor <init>()V
    .locals 0

    .line 150
    invoke-direct {p0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    return-void
.end method


# virtual methods
.method addIfAbsent(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 153
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/GroupMap$Groups;->containsExact(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 154
    invoke-virtual {p0, p1}, Lcom/reandroid/utils/collection/GroupMap$Groups;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method
