.class public Lcom/android/apksig/SigningCertificateLineage$SignerConfig;
.super Ljava/lang/Object;
.source "SigningCertificateLineage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/apksig/SigningCertificateLineage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SignerConfig"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/apksig/SigningCertificateLineage$SignerConfig$Builder;
    }
.end annotation


# instance fields
.field private final mCertificate:Ljava/security/cert/X509Certificate;

.field private final mKeyConfig:Lcom/android/apksig/KeyConfig;


# direct methods
.method private constructor <init>(Lcom/android/apksig/KeyConfig;Ljava/security/cert/X509Certificate;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "keyConfig",
            "certificate"
        }
    .end annotation

    .line 1159
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1160
    iput-object p1, p0, Lcom/android/apksig/SigningCertificateLineage$SignerConfig;->mKeyConfig:Lcom/android/apksig/KeyConfig;

    .line 1161
    iput-object p2, p0, Lcom/android/apksig/SigningCertificateLineage$SignerConfig;->mCertificate:Ljava/security/cert/X509Certificate;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/apksig/KeyConfig;Ljava/security/cert/X509Certificate;Lcom/android/apksig/SigningCertificateLineage$1;)V
    .locals 0

    .line 1155
    invoke-direct {p0, p1, p2}, Lcom/android/apksig/SigningCertificateLineage$SignerConfig;-><init>(Lcom/android/apksig/KeyConfig;Ljava/security/cert/X509Certificate;)V

    return-void
.end method

.method static synthetic lambda$getPrivateKey$0(Lcom/android/apksig/KeyConfig$Jca;)Ljava/security/PrivateKey;
    .locals 0

    .line 1173
    iget-object p0, p0, Lcom/android/apksig/KeyConfig$Jca;->privateKey:Ljava/security/PrivateKey;

    return-object p0
.end method

.method static synthetic lambda$getPrivateKey$1(Lcom/android/apksig/KeyConfig$Kms;)Ljava/security/PrivateKey;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public getCertificate()Ljava/security/cert/X509Certificate;
    .locals 0

    .line 1185
    iget-object p0, p0, Lcom/android/apksig/SigningCertificateLineage$SignerConfig;->mCertificate:Ljava/security/cert/X509Certificate;

    return-object p0
.end method

.method public getKeyConfig()Lcom/android/apksig/KeyConfig;
    .locals 0

    .line 1177
    iget-object p0, p0, Lcom/android/apksig/SigningCertificateLineage$SignerConfig;->mKeyConfig:Lcom/android/apksig/KeyConfig;

    return-object p0
.end method

.method public getPrivateKey()Ljava/security/PrivateKey;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1173
    iget-object p0, p0, Lcom/android/apksig/SigningCertificateLineage$SignerConfig;->mKeyConfig:Lcom/android/apksig/KeyConfig;

    new-instance v0, Lcom/android/apksig/SigningCertificateLineage$SignerConfig$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/apksig/SigningCertificateLineage$SignerConfig$$ExternalSyntheticLambda0;-><init>()V

    new-instance v1, Lcom/android/apksig/SigningCertificateLineage$SignerConfig$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/android/apksig/SigningCertificateLineage$SignerConfig$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p0, v0, v1}, Lcom/android/apksig/KeyConfig;->match(Ljava/util/function/Function;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/security/PrivateKey;

    return-object p0
.end method
