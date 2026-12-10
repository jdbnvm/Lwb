.class public Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;
.super Ljava/lang/Object;
.source "SourceStampVerifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/apksig/SourceStampVerifier$Result;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SignerInfo"
.end annotation


# static fields
.field public static final INVALID_SDK_VERSION:I = -0x1


# instance fields
.field private final mErrors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/apksig/ApkVerificationIssue;",
            ">;"
        }
    .end annotation
.end field

.field private mMaxSdkVersion:I

.field private mMinSdkVersion:I

.field private mSigningCertificate:Ljava/security/cert/X509Certificate;

.field private final mWarnings:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/apksig/ApkVerificationIssue;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 741
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 748
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->mErrors:Ljava/util/List;

    .line 749
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->mWarnings:Ljava/util/List;

    const/4 v0, -0x1

    .line 750
    iput v0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->mMinSdkVersion:I

    .line 751
    iput v0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->mMaxSdkVersion:I

    return-void
.end method


# virtual methods
.method varargs addVerificationError(I[Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "errorId",
            "params"
        }
    .end annotation

    .line 758
    iget-object p0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->mErrors:Ljava/util/List;

    new-instance v0, Lcom/android/apksig/ApkVerificationIssue;

    invoke-direct {v0, p1, p2}, Lcom/android/apksig/ApkVerificationIssue;-><init>(I[Ljava/lang/Object;)V

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method varargs addVerificationWarning(I[Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "warningId",
            "params"
        }
    .end annotation

    .line 762
    iget-object p0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->mWarnings:Ljava/util/List;

    new-instance v0, Lcom/android/apksig/ApkVerificationIssue;

    invoke-direct {v0, p1, p2}, Lcom/android/apksig/ApkVerificationIssue;-><init>(I[Ljava/lang/Object;)V

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public containsErrors()Z
    .locals 0

    .line 801
    iget-object p0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->mErrors:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public getErrors()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/apksig/ApkVerificationIssue;",
            ">;"
        }
    .end annotation

    .line 785
    iget-object p0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->mErrors:Ljava/util/List;

    return-object p0
.end method

.method public getMaxSdkVersion()I
    .locals 0

    .line 819
    iget p0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->mMaxSdkVersion:I

    return p0
.end method

.method public getMinSdkVersion()I
    .locals 0

    .line 810
    iget p0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->mMinSdkVersion:I

    return p0
.end method

.method public getSigningCertificate()Ljava/security/cert/X509Certificate;
    .locals 0

    .line 777
    iget-object p0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->mSigningCertificate:Ljava/security/cert/X509Certificate;

    return-object p0
.end method

.method public getWarnings()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/apksig/ApkVerificationIssue;",
            ">;"
        }
    .end annotation

    .line 793
    iget-object p0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->mWarnings:Ljava/util/List;

    return-object p0
.end method

.method setMaxSdkVersion(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "maxSdkVersion"
        }
    .end annotation

    .line 770
    iput p1, p0, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->mMaxSdkVersion:I

    return-void
.end method

.method setMinSdkVersion(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "minSdkVersion"
        }
    .end annotation

    .line 766
    iput p1, p0, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->mMinSdkVersion:I

    return-void
.end method

.method setSigningCertificate(Ljava/security/cert/X509Certificate;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "signingCertificate"
        }
    .end annotation

    .line 754
    iput-object p1, p0, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->mSigningCertificate:Ljava/security/cert/X509Certificate;

    return-void
.end method
