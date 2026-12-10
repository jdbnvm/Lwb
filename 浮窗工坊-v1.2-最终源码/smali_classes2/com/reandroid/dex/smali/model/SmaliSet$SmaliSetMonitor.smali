.class Lcom/reandroid/dex/smali/model/SmaliSet$SmaliSetMonitor;
.super Ljava/lang/Object;
.source "SmaliSet.java"

# interfaces
.implements Lcom/reandroid/utils/collection/ArrayCollection$Monitor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/smali/model/SmaliSet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SmaliSetMonitor"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/smali/model/Smali;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/reandroid/utils/collection/ArrayCollection$Monitor<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final smaliSet:Lcom/reandroid/dex/smali/model/SmaliSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/smali/model/SmaliSet<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/reandroid/dex/smali/model/SmaliSet;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/smali/model/SmaliSet<",
            "TT;>;)V"
        }
    .end annotation

    .line 155
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 156
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliSet$SmaliSetMonitor;->smaliSet:Lcom/reandroid/dex/smali/model/SmaliSet;

    return-void
.end method


# virtual methods
.method public onAdd(ILcom/reandroid/dex/smali/model/Smali;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)V"
        }
    .end annotation

    .line 160
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSet$SmaliSetMonitor;->smaliSet:Lcom/reandroid/dex/smali/model/SmaliSet;

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/smali/model/SmaliSet;->onAdded(Lcom/reandroid/dex/smali/model/Smali;)V

    return-void
.end method

.method public bridge synthetic onAdd(ILjava/lang/Object;)V
    .locals 0

    .line 151
    check-cast p2, Lcom/reandroid/dex/smali/model/Smali;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/smali/model/SmaliSet$SmaliSetMonitor;->onAdd(ILcom/reandroid/dex/smali/model/Smali;)V

    return-void
.end method

.method public onRemoved(ILcom/reandroid/dex/smali/model/Smali;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)V"
        }
    .end annotation

    .line 164
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSet$SmaliSetMonitor;->smaliSet:Lcom/reandroid/dex/smali/model/SmaliSet;

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/smali/model/SmaliSet;->onRemoved(Lcom/reandroid/dex/smali/model/Smali;)V

    return-void
.end method

.method public bridge synthetic onRemoved(ILjava/lang/Object;)V
    .locals 0

    .line 151
    check-cast p2, Lcom/reandroid/dex/smali/model/Smali;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/smali/model/SmaliSet$SmaliSetMonitor;->onRemoved(ILcom/reandroid/dex/smali/model/Smali;)V

    return-void
.end method
