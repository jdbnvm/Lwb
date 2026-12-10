.class Lcom/inject/Mem$2;
.super Ljava/lang/Object;
.source "Mem.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/Mem;->readableRanges()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "[J>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 143
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 143
    check-cast p1, [J

    check-cast p2, [J

    invoke-virtual {p0, p1, p2}, Lcom/inject/Mem$2;->compare([J[J)I

    move-result p1

    return p1
.end method

.method public compare([J[J)I
    .locals 8

    .line 146
    const/4 v0, 0x2

    aget-wide v1, p1, v0

    aget-wide v3, p2, v0

    const/4 v5, 0x1

    const/4 v6, -0x1

    cmp-long v7, v1, v3

    if-eqz v7, :cond_1

    aget-wide v1, p1, v0

    aget-wide p1, p2, v0

    cmp-long v0, v1, p1

    if-gez v0, :cond_0

    const/4 v5, -0x1

    :cond_0
    return v5

    .line 147
    :cond_1
    const/4 v0, 0x0

    aget-wide v1, p1, v0

    aget-wide v3, p2, v0

    cmp-long v7, v1, v3

    if-gez v7, :cond_2

    const/4 v5, -0x1

    goto :goto_0

    :cond_2
    aget-wide v1, p1, v0

    aget-wide p1, p2, v0

    cmp-long v3, v1, p1

    if-nez v3, :cond_3

    const/4 v5, 0x0

    :cond_3
    :goto_0
    return v5
.end method
