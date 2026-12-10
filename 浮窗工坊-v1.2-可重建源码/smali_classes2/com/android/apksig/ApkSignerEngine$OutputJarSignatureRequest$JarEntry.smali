.class public Lcom/android/apksig/ApkSignerEngine$OutputJarSignatureRequest$JarEntry;
.super Ljava/lang/Object;
.source "ApkSignerEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/apksig/ApkSignerEngine$OutputJarSignatureRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "JarEntry"
.end annotation


# instance fields
.field private final mData:[B

.field private final mName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;[B)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "name",
            "data"
        }
    .end annotation

    .line 470
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 471
    iput-object p1, p0, Lcom/android/apksig/ApkSignerEngine$OutputJarSignatureRequest$JarEntry;->mName:Ljava/lang/String;

    .line 472
    invoke-virtual {p2}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    iput-object p1, p0, Lcom/android/apksig/ApkSignerEngine$OutputJarSignatureRequest$JarEntry;->mData:[B

    return-void
.end method


# virtual methods
.method public getData()[B
    .locals 0

    .line 486
    iget-object p0, p0, Lcom/android/apksig/ApkSignerEngine$OutputJarSignatureRequest$JarEntry;->mData:[B

    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 479
    iget-object p0, p0, Lcom/android/apksig/ApkSignerEngine$OutputJarSignatureRequest$JarEntry;->mName:Ljava/lang/String;

    return-object p0
.end method
