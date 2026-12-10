.class public Lcom/android/apksig/KeyConfig$Kms;
.super Lcom/android/apksig/KeyConfig;
.source "KeyConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/apksig/KeyConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Kms"
.end annotation


# instance fields
.field public final keyAlias:Ljava/lang/String;

.field public final kmsType:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "kmsType",
            "keyAlias"
        }
    .end annotation

    const/4 v0, 0x0

    .line 60
    invoke-direct {p0, v0}, Lcom/android/apksig/KeyConfig;-><init>(Lcom/android/apksig/KeyConfig$1;)V

    .line 61
    iput-object p1, p0, Lcom/android/apksig/KeyConfig$Kms;->kmsType:Ljava/lang/String;

    .line 62
    iput-object p2, p0, Lcom/android/apksig/KeyConfig$Kms;->keyAlias:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public match(Ljava/util/function/Function;Ljava/util/function/Function;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "jca",
            "kms"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/Function<",
            "Lcom/android/apksig/KeyConfig$Jca;",
            "TT;>;",
            "Ljava/util/function/Function<",
            "Lcom/android/apksig/KeyConfig$Kms;",
            "TT;>;)TT;"
        }
    .end annotation

    .line 57
    invoke-interface {p2, p0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
