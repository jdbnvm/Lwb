.class public final synthetic Lcom/android/apksig/SignerEngineFactory$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Ljava/security/spec/AlgorithmParameterSpec;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/apksig/SignerEngineFactory$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/android/apksig/SignerEngineFactory$$ExternalSyntheticLambda0;->f$1:Ljava/security/spec/AlgorithmParameterSpec;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/android/apksig/SignerEngineFactory$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/apksig/SignerEngineFactory$$ExternalSyntheticLambda0;->f$1:Ljava/security/spec/AlgorithmParameterSpec;

    check-cast p1, Lcom/android/apksig/KeyConfig$Jca;

    invoke-static {v0, p0, p1}, Lcom/android/apksig/SignerEngineFactory;->lambda$getImplementation$0(Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;Lcom/android/apksig/KeyConfig$Jca;)Lcom/android/apksig/SignerEngine;

    move-result-object p0

    return-object p0
.end method
