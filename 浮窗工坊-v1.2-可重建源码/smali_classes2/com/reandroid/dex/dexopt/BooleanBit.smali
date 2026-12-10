.class public Lcom/reandroid/dex/dexopt/BooleanBit;
.super Lcom/reandroid/dex/dexopt/BitItem;
.source "BooleanBit.java"

# interfaces
.implements Lcom/reandroid/arsc/item/BooleanReference;


# static fields
.field public static final CREATOR:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/dex/dexopt/BooleanBit;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private tag:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 50
    new-instance v0, Lcom/reandroid/dex/dexopt/BooleanBit$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/dex/dexopt/BooleanBit$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/dex/dexopt/BooleanBit;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    .line 26
    invoke-direct {p0, v0}, Lcom/reandroid/dex/dexopt/BitItem;-><init>(I)V

    return-void
.end method


# virtual methods
.method public get()Z
    .locals 1

    const/4 v0, 0x0

    .line 31
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dexopt/BooleanBit;->get(I)Z

    move-result p0

    return p0
.end method

.method public getTag()Ljava/lang/Object;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/BooleanBit;->tag:Ljava/lang/Object;

    return-object p0
.end method

.method public set(Z)V
    .locals 1

    const/4 v0, 0x0

    .line 35
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/dexopt/BooleanBit;->set(IZ)V

    return-void
.end method

.method public setTag(Ljava/lang/Object;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/reandroid/dex/dexopt/BooleanBit;->tag:Ljava/lang/Object;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/BooleanBit;->get()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
