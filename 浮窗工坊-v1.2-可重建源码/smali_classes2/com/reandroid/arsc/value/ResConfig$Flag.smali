.class public Lcom/reandroid/arsc/value/ResConfig$Flag;
.super Ljava/lang/Object;
.source "ResConfig.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/value/ResConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Flag"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/arsc/value/ResConfig$Flag;",
        ">;"
    }
.end annotation


# instance fields
.field private final flag:I

.field private final name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 1218
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1219
    iput-object p1, p0, Lcom/reandroid/arsc/value/ResConfig$Flag;->name:Ljava/lang/String;

    .line 1220
    iput p2, p0, Lcom/reandroid/arsc/value/ResConfig$Flag;->flag:I

    return-void
.end method

.method static fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/arsc/value/ResConfig$Flag;",
            ">([TT;",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1254
    :cond_0
    const-string v0, "\\s*-\\s*"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;[Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object p0

    return-object p0
.end method

.method static fromQualifiers([Lcom/reandroid/arsc/value/ResConfig$Flag;[Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/arsc/value/ResConfig$Flag;",
            ">([TT;[",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    const/4 v1, 0x0

    .line 1260
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_2

    .line 1261
    aget-object v2, p1, v1

    invoke-static {p0, v2}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 1263
    aput-object v0, p1, v1

    return-object v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static toString(Lcom/reandroid/arsc/value/ResConfig$Flag;)Ljava/lang/String;
    .locals 0

    if-eqz p0, :cond_0

    .line 1246
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static update(ILcom/reandroid/arsc/value/ResConfig$Flag;I)I
    .locals 0

    not-int p0, p0

    and-int/lit16 p0, p0, 0xff

    and-int/2addr p2, p0

    if-eqz p1, :cond_0

    .line 1297
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->getFlag()I

    move-result p0

    or-int/2addr p2, p0

    :cond_0
    return p2
.end method

.method static valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;II)Lcom/reandroid/arsc/value/ResConfig$Flag;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/arsc/value/ResConfig$Flag;",
            ">([TT;II)TT;"
        }
    .end annotation

    and-int/2addr p2, p1

    .line 1271
    array-length p1, p0

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_1

    aget-object v1, p0, v0

    .line 1272
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->getFlag()I

    move-result v2

    if-ne p2, v2, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method static valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/reandroid/arsc/value/ResConfig$Flag;",
            ">([TT;",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 1279
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x0

    .line 1282
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x2d

    if-ne v2, v3, :cond_0

    const/4 v2, 0x1

    .line 1283
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 1285
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 1286
    array-length v2, p0

    :goto_0
    if-ge v1, v2, :cond_2

    aget-object v3, p0, v1

    .line 1287
    invoke-virtual {v3}, Lcom/reandroid/arsc/value/ResConfig$Flag;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    return-object v3

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method


# virtual methods
.method public compareTo(Lcom/reandroid/arsc/value/ResConfig$Flag;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 1230
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->getFlag()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->getFlag()I

    move-result p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 1215
    check-cast p1, Lcom/reandroid/arsc/value/ResConfig$Flag;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->compareTo(Lcom/reandroid/arsc/value/ResConfig$Flag;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getFlag()I
    .locals 0

    .line 1223
    iget p0, p0, Lcom/reandroid/arsc/value/ResConfig$Flag;->flag:I

    return p0
.end method

.method public hashCode()I
    .locals 0

    .line 1238
    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 1242
    iget-object p0, p0, Lcom/reandroid/arsc/value/ResConfig$Flag;->name:Ljava/lang/String;

    return-object p0
.end method
