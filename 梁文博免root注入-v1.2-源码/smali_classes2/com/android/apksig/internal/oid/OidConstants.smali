.class public Lcom/android/apksig/internal/oid/OidConstants;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/apksig/internal/oid/OidConstants$OidToUserFriendlyNameMapper;
    }
.end annotation


# static fields
.field public static final OID_DIGEST_MD5:Ljava/lang/String; = "1.2.840.113549.2.5"

.field public static final OID_DIGEST_SHA1:Ljava/lang/String; = "1.3.14.3.2.26"

.field public static final OID_DIGEST_SHA224:Ljava/lang/String; = "2.16.840.1.101.3.4.2.4"

.field public static final OID_DIGEST_SHA256:Ljava/lang/String; = "2.16.840.1.101.3.4.2.1"

.field public static final OID_DIGEST_SHA384:Ljava/lang/String; = "2.16.840.1.101.3.4.2.2"

.field public static final OID_DIGEST_SHA512:Ljava/lang/String; = "2.16.840.1.101.3.4.2.3"

.field public static final OID_SIG_DSA:Ljava/lang/String; = "1.2.840.10040.4.1"

.field public static final OID_SIG_EC_PUBLIC_KEY:Ljava/lang/String; = "1.2.840.10045.2.1"

.field public static final OID_SIG_MD5_WITH_RSA:Ljava/lang/String; = "1.2.840.113549.1.1.4"

.field public static final OID_SIG_RSA:Ljava/lang/String; = "1.2.840.113549.1.1.1"

.field public static final OID_SIG_SHA1_WITH_DSA:Ljava/lang/String; = "1.2.840.10040.4.3"

.field public static final OID_SIG_SHA1_WITH_ECDSA:Ljava/lang/String; = "1.2.840.10045.4.1"

.field public static final OID_SIG_SHA1_WITH_RSA:Ljava/lang/String; = "1.2.840.113549.1.1.5"

.field public static final OID_SIG_SHA224_WITH_DSA:Ljava/lang/String; = "2.16.840.1.101.3.4.3.1"

.field public static final OID_SIG_SHA224_WITH_ECDSA:Ljava/lang/String; = "1.2.840.10045.4.3.1"

.field public static final OID_SIG_SHA224_WITH_RSA:Ljava/lang/String; = "1.2.840.113549.1.1.14"

.field public static final OID_SIG_SHA256_WITH_DSA:Ljava/lang/String; = "2.16.840.1.101.3.4.3.2"

.field public static final OID_SIG_SHA256_WITH_ECDSA:Ljava/lang/String; = "1.2.840.10045.4.3.2"

.field public static final OID_SIG_SHA256_WITH_RSA:Ljava/lang/String; = "1.2.840.113549.1.1.11"

.field public static final OID_SIG_SHA384_WITH_DSA:Ljava/lang/String; = "2.16.840.1.101.3.4.3.3"

.field public static final OID_SIG_SHA384_WITH_ECDSA:Ljava/lang/String; = "1.2.840.10045.4.3.3"

.field public static final OID_SIG_SHA384_WITH_RSA:Ljava/lang/String; = "1.2.840.113549.1.1.12"

.field public static final OID_SIG_SHA512_WITH_DSA:Ljava/lang/String; = "2.16.840.1.101.3.4.3.4"

.field public static final OID_SIG_SHA512_WITH_ECDSA:Ljava/lang/String; = "1.2.840.10045.4.3.4"

.field public static final OID_SIG_SHA512_WITH_RSA:Ljava/lang/String; = "1.2.840.113549.1.1.13"

.field public static final OID_TO_JCA_DIGEST_ALG:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final OID_TO_JCA_SIGNATURE_ALG:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final SUPPORTED_SIG_ALG_OIDS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/android/apksig/internal/util/InclusiveIntRange;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 23

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/apksig/internal/oid/OidConstants;->SUPPORTED_SIG_ALG_OIDS:Ljava/util/Map;

    const/4 v0, 0x1

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/4 v2, 0x0

    invoke-static {v2}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v3

    aput-object v3, v1, v2

    const-string v3, "1.2.840.113549.2.5"

    const-string v4, "1.2.840.113549.1.1.1"

    invoke-static {v3, v4, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    const/4 v1, 0x2

    new-array v1, v1, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v4, 0x8

    invoke-static {v2, v4}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v4

    aput-object v4, v1, v2

    const/16 v4, 0x15

    invoke-static {v4}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    aput-object v5, v1, v0

    const-string v5, "1.2.840.113549.1.1.4"

    invoke-static {v3, v5, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v6, 0x17

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v7

    aput-object v7, v1, v2

    const-string v7, "1.2.840.113549.1.1.5"

    invoke-static {v3, v7, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    aput-object v8, v1, v2

    const-string v8, "1.2.840.113549.1.1.14"

    invoke-static {v3, v8, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v9

    aput-object v9, v1, v2

    const-string v9, "1.2.840.113549.1.1.11"

    invoke-static {v3, v9, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v10

    aput-object v10, v1, v2

    const-string v10, "1.2.840.113549.1.1.12"

    invoke-static {v3, v10, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v11

    aput-object v11, v1, v2

    const-string v11, "1.2.840.113549.1.1.13"

    invoke-static {v3, v11, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v2}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v12

    aput-object v12, v1, v2

    const-string v12, "1.3.14.3.2.26"

    const-string v13, "1.2.840.113549.1.1.1"

    invoke-static {v12, v13, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v13

    aput-object v13, v1, v2

    invoke-static {v12, v5, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v2}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v13

    aput-object v13, v1, v2

    invoke-static {v12, v7, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v13

    aput-object v13, v1, v2

    invoke-static {v12, v8, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v13

    aput-object v13, v1, v2

    invoke-static {v12, v9, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v13

    aput-object v13, v1, v2

    invoke-static {v12, v10, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v13

    aput-object v13, v1, v2

    invoke-static {v12, v11, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    const/4 v1, 0x2

    new-array v1, v1, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v13, 0x8

    invoke-static {v2, v13}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v13

    aput-object v13, v1, v2

    invoke-static {v4}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v13

    aput-object v13, v1, v0

    const-string v13, "2.16.840.1.101.3.4.2.4"

    const-string v14, "1.2.840.113549.1.1.1"

    invoke-static {v13, v14, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v14

    aput-object v14, v1, v2

    invoke-static {v13, v5, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v14

    aput-object v14, v1, v2

    invoke-static {v13, v7, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    const/4 v1, 0x2

    new-array v1, v1, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v14, 0x8

    invoke-static {v2, v14}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v14

    aput-object v14, v1, v2

    invoke-static {v4}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v14

    aput-object v14, v1, v0

    invoke-static {v13, v8, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v4}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v14

    aput-object v14, v1, v2

    invoke-static {v13, v9, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v14

    aput-object v14, v1, v2

    invoke-static {v13, v10, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v14

    aput-object v14, v1, v2

    invoke-static {v13, v11, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    const/4 v1, 0x2

    new-array v1, v1, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v14, 0x8

    invoke-static {v2, v14}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v14

    aput-object v14, v1, v2

    const/16 v14, 0x12

    invoke-static {v14}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v15

    aput-object v15, v1, v0

    const-string v15, "2.16.840.1.101.3.4.2.1"

    move/from16 v16, v14

    const-string v14, "1.2.840.113549.1.1.1"

    invoke-static {v15, v14, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v14

    aput-object v14, v1, v2

    invoke-static {v15, v5, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v4}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v14

    aput-object v14, v1, v2

    invoke-static {v15, v7, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v14

    aput-object v14, v1, v2

    invoke-static {v15, v8, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    const/4 v1, 0x2

    new-array v1, v1, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v14, 0x8

    invoke-static {v2, v14}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v14

    aput-object v14, v1, v2

    invoke-static/range {v16 .. v16}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v14

    aput-object v14, v1, v0

    invoke-static {v15, v9, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v14

    aput-object v14, v1, v2

    invoke-static {v15, v10, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v14

    aput-object v14, v1, v2

    invoke-static {v15, v11, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static/range {v16 .. v16}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v14

    aput-object v14, v1, v2

    const-string v14, "2.16.840.1.101.3.4.2.2"

    move/from16 v17, v2

    const-string v2, "1.2.840.113549.1.1.1"

    invoke-static {v14, v2, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v2

    aput-object v2, v1, v17

    invoke-static {v14, v5, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v2

    aput-object v2, v1, v17

    invoke-static {v14, v7, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v2

    aput-object v2, v1, v17

    invoke-static {v14, v8, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v2

    aput-object v2, v1, v17

    invoke-static {v14, v9, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v2

    aput-object v2, v1, v17

    invoke-static {v14, v10, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v2

    aput-object v2, v1, v17

    invoke-static {v14, v11, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static/range {v16 .. v16}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v2

    aput-object v2, v1, v17

    const-string v2, "2.16.840.1.101.3.4.2.3"

    const-string v4, "1.2.840.113549.1.1.1"

    invoke-static {v2, v4, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v4, 0x15

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v1, v17

    invoke-static {v2, v5, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v1, v17

    invoke-static {v2, v7, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v1, v17

    invoke-static {v2, v8, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v1, v17

    invoke-static {v2, v9, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v4}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v1, v17

    invoke-static {v2, v10, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v1, v17

    invoke-static {v2, v11, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v4, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v1, v17

    const-string v4, "1.2.840.10040.4.3"

    invoke-static {v3, v4, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v1, v0, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v0, 0x15

    invoke-static {v0, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v1, v17

    const-string v0, "2.16.840.1.101.3.4.3.1"

    invoke-static {v3, v0, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    move-object/from16 v19, v11

    const/4 v1, 0x1

    new-array v11, v1, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v1, 0x15

    invoke-static {v1, v6}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v21

    aput-object v21, v11, v17

    const-string v1, "2.16.840.1.101.3.4.3.2"

    invoke-static {v3, v1, v11}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    const/4 v11, 0x1

    new-array v6, v11, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static/range {v17 .. v17}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v21

    aput-object v21, v6, v17

    move-object/from16 v21, v10

    const-string v10, "1.2.840.10040.4.1"

    invoke-static {v12, v10, v6}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v6, v11, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v10, 0x9

    invoke-static {v10}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v10

    aput-object v10, v6, v17

    invoke-static {v12, v4, v6}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v6, v11, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v10, 0x15

    const/16 v11, 0x17

    invoke-static {v10, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v6, v17

    invoke-static {v12, v0, v6}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    move-object/from16 v22, v9

    const/4 v6, 0x1

    new-array v9, v6, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v10, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v9, v17

    invoke-static {v12, v1, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v9, v6, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v18, 0x16

    invoke-static/range {v18 .. v18}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v9, v17

    const-string v10, "1.2.840.10040.4.1"

    invoke-static {v13, v10, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v9, v6, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v10, 0x15

    invoke-static {v10, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v9, v17

    invoke-static {v13, v4, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v9, v6, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v10}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v9, v17

    invoke-static {v13, v0, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v9, v6, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v10, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v9, v17

    invoke-static {v13, v1, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v9, v6, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v18, 0x16

    invoke-static/range {v18 .. v18}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v9, v17

    const-string v10, "1.2.840.10040.4.1"

    invoke-static {v15, v10, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v9, v6, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v10, 0x15

    invoke-static {v10, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v9, v17

    invoke-static {v15, v4, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v9, v6, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v10, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v9, v17

    invoke-static {v15, v0, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v9, v6, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v10}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v9, v17

    invoke-static {v15, v1, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v9, v6, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v10, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v9, v17

    invoke-static {v14, v4, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v9, v6, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v10, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v9, v17

    invoke-static {v14, v0, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v9, v6, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v10, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v9, v17

    invoke-static {v14, v1, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v9, v6, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v10, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v9, v17

    invoke-static {v2, v4, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v9, v6, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v10, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v9, v17

    invoke-static {v2, v0, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v9, v6, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v10, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v9, v17

    invoke-static {v2, v1, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v9, v6, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static/range {v16 .. v16}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v11

    aput-object v11, v9, v17

    const-string v11, "1.2.840.10045.2.1"

    invoke-static {v12, v11, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v9, v6, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v10}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v11

    aput-object v11, v9, v17

    const-string v10, "1.2.840.10045.2.1"

    invoke-static {v13, v10, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v9, v6, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static/range {v16 .. v16}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v10

    aput-object v10, v9, v17

    const-string v10, "1.2.840.10045.2.1"

    invoke-static {v15, v10, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v9, v6, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static/range {v16 .. v16}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v10

    aput-object v10, v9, v17

    const-string v10, "1.2.840.10045.2.1"

    invoke-static {v14, v10, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v9, v6, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static/range {v16 .. v16}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v10

    aput-object v10, v9, v17

    const-string v10, "1.2.840.10045.2.1"

    invoke-static {v2, v10, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v9, v6, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v10, 0x15

    const/16 v11, 0x17

    invoke-static {v10, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v9, v17

    const-string v10, "1.2.840.10045.4.1"

    invoke-static {v3, v10, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v9, v6, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v6, 0x15

    invoke-static {v6, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v9, v17

    const-string v6, "1.2.840.10045.4.3.1"

    invoke-static {v3, v6, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    move-object/from16 v20, v1

    const/4 v9, 0x1

    new-array v1, v9, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v9, 0x15

    invoke-static {v9, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v1, v17

    const-string v9, "1.2.840.10045.4.3.2"

    invoke-static {v3, v9, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    const/4 v1, 0x1

    new-array v9, v1, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v1, 0x15

    invoke-static {v1, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v9, v17

    const-string v1, "1.2.840.10045.4.3.3"

    invoke-static {v3, v1, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    const/4 v1, 0x1

    new-array v9, v1, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v1, 0x15

    invoke-static {v1, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v9, v17

    const-string v1, "1.2.840.10045.4.3.4"

    invoke-static {v3, v1, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    const/4 v1, 0x1

    new-array v9, v1, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static/range {v16 .. v16}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v16

    aput-object v16, v9, v17

    invoke-static {v12, v10, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v9, v1, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v1, 0x15

    invoke-static {v1, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v16

    aput-object v16, v9, v17

    invoke-static {v12, v6, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    const/4 v9, 0x1

    move-object/from16 v16, v0

    new-array v0, v9, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v1, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v0, v17

    const-string v1, "1.2.840.10045.4.3.2"

    invoke-static {v12, v1, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v0, v9, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v1, 0x15

    invoke-static {v1, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v0, v17

    const-string v1, "1.2.840.10045.4.3.3"

    invoke-static {v12, v1, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v0, v9, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v1, 0x15

    invoke-static {v1, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v0, v17

    const-string v1, "1.2.840.10045.4.3.4"

    invoke-static {v12, v1, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v0, v9, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v1, 0x15

    invoke-static {v1, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v0, v17

    invoke-static {v13, v10, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v0, v9, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v0, v17

    invoke-static {v13, v6, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v0, v9, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v1, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v0, v17

    const-string v1, "1.2.840.10045.4.3.2"

    invoke-static {v13, v1, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v0, v9, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v1, 0x15

    invoke-static {v1, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v0, v17

    const-string v1, "1.2.840.10045.4.3.3"

    invoke-static {v13, v1, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v0, v9, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v1, 0x15

    invoke-static {v1, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v0, v17

    const-string v1, "1.2.840.10045.4.3.4"

    invoke-static {v13, v1, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v0, v9, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v1, 0x15

    invoke-static {v1, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v0, v17

    invoke-static {v15, v10, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v0, v9, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v1, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v0, v17

    invoke-static {v15, v6, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v0, v9, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v0, v17

    const-string v1, "1.2.840.10045.4.3.2"

    invoke-static {v15, v1, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v0, v9, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v1, 0x15

    invoke-static {v1, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v0, v17

    const-string v1, "1.2.840.10045.4.3.3"

    invoke-static {v15, v1, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v0, v9, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v1, 0x15

    invoke-static {v1, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v0, v17

    const-string v1, "1.2.840.10045.4.3.4"

    invoke-static {v15, v1, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v0, v9, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v1, 0x15

    invoke-static {v1, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v0, v17

    invoke-static {v14, v10, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v0, v9, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v1, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v0, v17

    invoke-static {v14, v6, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v0, v9, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v1, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v0, v17

    move/from16 v18, v1

    const-string v1, "1.2.840.10045.4.3.2"

    invoke-static {v14, v1, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v0, v9, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static/range {v18 .. v18}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v1

    aput-object v1, v0, v17

    const-string v1, "1.2.840.10045.4.3.3"

    invoke-static {v14, v1, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v0, v9, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move/from16 v1, v18

    invoke-static {v1, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v0, v17

    const-string v1, "1.2.840.10045.4.3.4"

    invoke-static {v14, v1, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v0, v9, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v1, 0x15

    invoke-static {v1, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v0, v17

    invoke-static {v2, v10, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v0, v9, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v1, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v0, v17

    invoke-static {v2, v6, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v0, v9, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v1, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v18

    aput-object v18, v0, v17

    const-string v1, "1.2.840.10045.4.3.2"

    invoke-static {v2, v1, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v0, v9, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    const/16 v1, 0x15

    invoke-static {v1, v11}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v11

    aput-object v11, v0, v17

    const-string v11, "1.2.840.10045.4.3.3"

    invoke-static {v2, v11, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-array v0, v9, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    invoke-static {v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v1

    aput-object v1, v0, v17

    const-string v1, "1.2.840.10045.4.3.4"

    invoke-static {v2, v1, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/apksig/internal/oid/OidConstants;->OID_TO_JCA_DIGEST_ALG:Ljava/util/Map;

    const-string v1, "MD5"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "SHA-1"

    invoke-interface {v0, v12, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "SHA-224"

    invoke-interface {v0, v13, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "SHA-256"

    invoke-interface {v0, v15, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "SHA-384"

    invoke-interface {v0, v14, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "SHA-512"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/apksig/internal/oid/OidConstants;->OID_TO_JCA_SIGNATURE_ALG:Ljava/util/Map;

    const-string v1, "MD5withRSA"

    invoke-interface {v0, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "SHA1withRSA"

    invoke-interface {v0, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "SHA224withRSA"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "SHA256withRSA"

    move-object/from16 v2, v22

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "SHA384withRSA"

    move-object/from16 v2, v21

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "SHA512withRSA"

    move-object/from16 v2, v19

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "SHA1withDSA"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "SHA224withDSA"

    move-object/from16 v2, v16

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "SHA256withDSA"

    move-object/from16 v2, v20

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "SHA1withECDSA"

    invoke-interface {v0, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "SHA224withECDSA"

    invoke-interface {v0, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "1.2.840.10045.4.3.2"

    const-string v2, "SHA256withECDSA"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "1.2.840.10045.4.3.3"

    const-string v2, "SHA384withECDSA"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "1.2.840.10045.4.3.4"

    const-string v2, "SHA512withECDSA"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static varargs addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "digestAlgorithmOid",
            "signatureAlgorithmOid",
            "supportedApiLevels"
        }
    .end annotation

    sget-object v0, Lcom/android/apksig/internal/oid/OidConstants;->SUPPORTED_SIG_ALG_OIDS:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "with"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static getSigAlgSupportedApiLevels(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "digestAlgorithmOid",
            "signatureAlgorithmOid"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/apksig/internal/util/InclusiveIntRange;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/android/apksig/internal/oid/OidConstants;->SUPPORTED_SIG_ALG_OIDS:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "with"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
