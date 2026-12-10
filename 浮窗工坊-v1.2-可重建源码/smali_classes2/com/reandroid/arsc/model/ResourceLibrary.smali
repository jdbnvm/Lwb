.class public interface abstract Lcom/reandroid/arsc/model/ResourceLibrary;
.super Ljava/lang/Object;
.source "ResourceLibrary.java"

# interfaces
.implements Lcom/reandroid/common/Namespace;


# direct methods
.method public static packageNameMatches(Lcom/reandroid/arsc/model/ResourceLibrary;Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 39
    :cond_0
    sget-object v1, Lcom/reandroid/arsc/model/ResourceLibrary;->PREFIX_ANDROID:Ljava/lang/String;

    invoke-interface {p0}, Lcom/reandroid/arsc/model/ResourceLibrary;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 40
    sget-object p0, Lcom/reandroid/arsc/model/ResourceLibrary;->PREFIX_ANDROID:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 42
    :cond_1
    invoke-interface {p0}, Lcom/reandroid/arsc/model/ResourceLibrary;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 43
    invoke-interface {p0}, Lcom/reandroid/arsc/model/ResourceLibrary;->getPrefix()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    return v0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method public static toPrefix(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/16 v0, 0x2e

    .line 29
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-lez v0, :cond_1

    add-int/lit8 v0, v0, 0x1

    .line 31
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method


# virtual methods
.method public abstract getId()I
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public abstract packageNameMatches(Ljava/lang/String;)Z
.end method
