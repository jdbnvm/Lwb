.class final Lcom/reandroid/dex/key/TypeKey$3;
.super Lcom/reandroid/dex/key/TypeKey$PrimitiveTypeKey;
.source "TypeKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/key/TypeKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 949
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/key/TypeKey$PrimitiveTypeKey;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public isWide()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method
