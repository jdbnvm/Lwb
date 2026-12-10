.class public Lcom/reandroid/dex/key/KeyPair$DualChecking;
.super Lcom/reandroid/dex/key/KeyPair;
.source "KeyPair.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/key/KeyPair;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DualChecking"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T1::",
        "Lcom/reandroid/dex/key/Key;",
        "T2::",
        "Lcom/reandroid/dex/key/Key;",
        ">",
        "Lcom/reandroid/dex/key/KeyPair<",
        "TT1;TT2;>;"
    }
.end annotation


# instance fields
.field private final mBase:Lcom/reandroid/dex/key/KeyPair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT1;TT2;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/key/KeyPair;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT1;TT2;>;)V"
        }
    .end annotation

    .line 290
    invoke-direct {p0}, Lcom/reandroid/dex/key/KeyPair;-><init>()V

    .line 291
    iput-object p1, p0, Lcom/reandroid/dex/key/KeyPair$DualChecking;->mBase:Lcom/reandroid/dex/key/KeyPair;

    return-void
.end method


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 286
    check-cast p1, Lcom/reandroid/dex/key/KeyPair;

    invoke-super {p0, p1}, Lcom/reandroid/dex/key/KeyPair;->compareTo(Lcom/reandroid/dex/key/KeyPair;)I

    move-result p0

    return p0
.end method

.method public dualChecking()Lcom/reandroid/dex/key/KeyPair;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT1;TT2;>;"
        }
    .end annotation

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 324
    :cond_0
    instance-of v1, p1, Lcom/reandroid/dex/key/KeyPair;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 327
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/KeyPair;

    .line 328
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair$DualChecking;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 329
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair$DualChecking;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public getBase()Lcom/reandroid/dex/key/KeyPair;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/key/KeyPair<",
            "TT1;TT2;>;"
        }
    .end annotation

    .line 295
    iget-object p0, p0, Lcom/reandroid/dex/key/KeyPair$DualChecking;->mBase:Lcom/reandroid/dex/key/KeyPair;

    return-object p0
.end method

.method public getFirst()Lcom/reandroid/dex/key/Key;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT1;"
        }
    .end annotation

    .line 299
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair$DualChecking;->getBase()Lcom/reandroid/dex/key/KeyPair;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0
.end method

.method public getSecond()Lcom/reandroid/dex/key/Key;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT2;"
        }
    .end annotation

    .line 303
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair$DualChecking;->getBase()Lcom/reandroid/dex/key/KeyPair;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    .line 334
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair$DualChecking;->getFirst()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair$DualChecking;->getSecond()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public setFirst(Lcom/reandroid/dex/key/Key;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT1;)V"
        }
    .end annotation

    .line 307
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair$DualChecking;->getBase()Lcom/reandroid/dex/key/KeyPair;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/KeyPair;->setFirst(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public setSecond(Lcom/reandroid/dex/key/Key;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT2;)V"
        }
    .end annotation

    .line 311
    invoke-virtual {p0}, Lcom/reandroid/dex/key/KeyPair$DualChecking;->getBase()Lcom/reandroid/dex/key/KeyPair;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/KeyPair;->setSecond(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method
