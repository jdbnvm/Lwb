.class public interface abstract Lcom/reandroid/dex/dexopt/ProfileData;
.super Ljava/lang/Object;
.source "ProfileData.java"

# interfaces
.implements Lcom/reandroid/dex/dexopt/LinkableProfileItem;
.implements Lcom/reandroid/json/JSONConvert;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/reandroid/dex/dexopt/LinkableProfileItem;",
        "Lcom/reandroid/json/JSONConvert<",
        "Lcom/reandroid/json/JSONObject;",
        ">;"
    }
.end annotation


# virtual methods
.method public equalsName(Ljava/lang/String;)Z
    .locals 0

    .line 29
    invoke-interface {p0}, Lcom/reandroid/dex/dexopt/ProfileData;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public abstract isInitialized()Z
.end method

.method public abstract setInitialized(Z)V
.end method

.method public abstract setName(Ljava/lang/String;)V
.end method
