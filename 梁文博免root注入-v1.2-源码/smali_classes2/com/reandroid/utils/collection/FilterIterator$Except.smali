.class public final Lcom/reandroid/utils/collection/FilterIterator$Except;
.super Lcom/reandroid/utils/collection/FilterIterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/utils/collection/FilterIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Except"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T1:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/reandroid/utils/collection/FilterIterator<",
        "TT1;>;"
    }
.end annotation


# instance fields
.field private final excludeItem:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT1;"
        }
    .end annotation
.end field

.field private final useEquals:Z


# direct methods
.method public constructor <init>(Ljava/util/Iterator;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+TT1;>;TT1;)V"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/utils/collection/FilterIterator$Except;-><init>(Ljava/util/Iterator;Ljava/lang/Object;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Iterator;Ljava/lang/Object;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+TT1;>;TT1;Z)V"
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/reandroid/utils/collection/FilterIterator;-><init>(Ljava/util/Iterator;)V

    iput-object p2, p0, Lcom/reandroid/utils/collection/FilterIterator$Except;->excludeItem:Ljava/lang/Object;

    iput-boolean p3, p0, Lcom/reandroid/utils/collection/FilterIterator$Except;->useEquals:Z

    return-void
.end method


# virtual methods
.method public test(Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT1;)Z"
        }
    .end annotation

    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/reandroid/utils/collection/FilterIterator$Except;->excludeItem:Ljava/lang/Object;

    if-eq p1, v0, :cond_1

    iget-boolean p0, p0, Lcom/reandroid/utils/collection/FilterIterator$Except;->useEquals:Z

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method
