.class public Lcom/android/apksig/JcaSignerEngine;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/android/apksig/SignerEngine;


# instance fields
.field private final mAlgorithmParameterSpec:Ljava/security/spec/AlgorithmParameterSpec;

.field private final mPrivateKey:Ljava/security/PrivateKey;

.field private final mSignatureAlgorithm:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/security/PrivateKey;Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "privateKey",
            "signatureAlgorithm",
            "algorithmParameterSpec"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_1

    if-eqz p2, :cond_0

    iput-object p1, p0, Lcom/android/apksig/JcaSignerEngine;->mPrivateKey:Ljava/security/PrivateKey;

    iput-object p2, p0, Lcom/android/apksig/JcaSignerEngine;->mSignatureAlgorithm:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/apksig/JcaSignerEngine;->mAlgorithmParameterSpec:Ljava/security/spec/AlgorithmParameterSpec;

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "signatureAlgorithm cannot be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "privateKey cannot be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public sign([B)[B
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "data"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;,
            Ljava/security/NoSuchAlgorithmException;,
            Ljava/security/InvalidAlgorithmParameterException;,
            Ljava/security/SignatureException;
        }
    .end annotation

    iget-object v0, p0, Lcom/android/apksig/JcaSignerEngine;->mSignatureAlgorithm:Ljava/lang/String;

    invoke-static {v0}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    move-result-object v0

    iget-object v1, p0, Lcom/android/apksig/JcaSignerEngine;->mPrivateKey:Ljava/security/PrivateKey;

    invoke-virtual {v0, v1}, Ljava/security/Signature;->initSign(Ljava/security/PrivateKey;)V

    iget-object p0, p0, Lcom/android/apksig/JcaSignerEngine;->mAlgorithmParameterSpec:Ljava/security/spec/AlgorithmParameterSpec;

    if-eqz p0, :cond_0

    invoke-virtual {v0, p0}, Ljava/security/Signature;->setParameter(Ljava/security/spec/AlgorithmParameterSpec;)V

    :cond_0
    invoke-virtual {v0, p1}, Ljava/security/Signature;->update([B)V

    invoke-virtual {v0}, Ljava/security/Signature;->sign()[B

    move-result-object p0

    return-object p0
.end method
