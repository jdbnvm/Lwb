.class public final synthetic Lcom/android/apksig/internal/apk/v3/V3SchemeSigner$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/ToIntFunction;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyAsInt(Ljava/lang/Object;)I
    .locals 0

    .line 0
    check-cast p1, [B

    invoke-static {p1}, Lcom/android/apksig/internal/apk/v3/V3SchemeSigner;->lambda$generateAdditionalAttributes$0([B)I

    move-result p0

    return p0
.end method
