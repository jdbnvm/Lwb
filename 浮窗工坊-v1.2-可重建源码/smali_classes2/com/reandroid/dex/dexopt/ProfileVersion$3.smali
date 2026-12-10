.class Lcom/reandroid/dex/dexopt/ProfileVersion$3;
.super Ljava/lang/Object;
.source "ProfileVersion.java"

# interfaces
.implements Lcom/reandroid/arsc/item/BooleanReference;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/dexopt/ProfileVersion;->isDeflatedBody()Lcom/reandroid/arsc/item/BooleanReference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/dexopt/ProfileVersion;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/dexopt/ProfileVersion;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lcom/reandroid/dex/dexopt/ProfileVersion$3;->this$0:Lcom/reandroid/dex/dexopt/ProfileVersion;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Z
    .locals 0

    .line 130
    iget-object p0, p0, Lcom/reandroid/dex/dexopt/ProfileVersion$3;->this$0:Lcom/reandroid/dex/dexopt/ProfileVersion;

    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileVersion;->hasDeflatedBody()Z

    move-result p0

    return p0
.end method

.method public set(Z)V
    .locals 0

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 137
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/ProfileVersion$3;->get()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
