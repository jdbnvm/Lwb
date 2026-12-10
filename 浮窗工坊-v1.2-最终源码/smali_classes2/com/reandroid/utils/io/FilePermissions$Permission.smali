.class public Lcom/reandroid/utils/io/FilePermissions$Permission;
.super Ljava/lang/Object;
.source "FilePermissions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/utils/io/FilePermissions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Permission"
.end annotation


# instance fields
.field private final index:I

.field private final permissions:Lcom/reandroid/utils/io/FilePermissions;


# direct methods
.method constructor <init>(Lcom/reandroid/utils/io/FilePermissions;I)V
    .locals 0

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 128
    iput-object p1, p0, Lcom/reandroid/utils/io/FilePermissions$Permission;->permissions:Lcom/reandroid/utils/io/FilePermissions;

    .line 129
    iput p2, p0, Lcom/reandroid/utils/io/FilePermissions$Permission;->index:I

    return-void
.end method

.method private getFor(I)I
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    shl-int/lit8 v0, v0, 0x3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 196
    :cond_0
    iget-object p0, p0, Lcom/reandroid/utils/io/FilePermissions$Permission;->permissions:Lcom/reandroid/utils/io/FilePermissions;

    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions;->get()I

    move-result p0

    shl-int/lit8 p1, v0, 0x3

    rem-int/2addr p0, p1

    div-int/2addr p0, v0

    return p0
.end method


# virtual methods
.method public execute(Z)V
    .locals 1

    .line 136
    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions$Permission;->get()I

    move-result v0

    if-eqz p1, :cond_0

    or-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    and-int/lit8 v0, v0, 0xe

    .line 142
    :goto_0
    invoke-virtual {p0, v0}, Lcom/reandroid/utils/io/FilePermissions$Permission;->set(I)V

    return-void
.end method

.method public execute()Z
    .locals 1

    .line 133
    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions$Permission;->get()I

    move-result p0

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public get()I
    .locals 1

    .line 170
    iget v0, p0, Lcom/reandroid/utils/io/FilePermissions$Permission;->index:I

    invoke-direct {p0, v0}, Lcom/reandroid/utils/io/FilePermissions$Permission;->getFor(I)I

    move-result p0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 207
    iget p0, p0, Lcom/reandroid/utils/io/FilePermissions$Permission;->index:I

    if-nez p0, :cond_0

    .line 209
    const-string p0, "others"

    return-object p0

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    .line 212
    const-string p0, "group"

    return-object p0

    :cond_1
    const/4 v0, 0x2

    if-ne p0, v0, :cond_2

    .line 215
    const-string p0, "owner"

    return-object p0

    .line 217
    :cond_2
    const-string p0, ""

    return-object p0
.end method

.method public getString()Ljava/lang/String;
    .locals 5

    .line 199
    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions$Permission;->get()I

    move-result p0

    and-int/lit8 v0, p0, 0x4

    const/16 v1, 0x2d

    if-eqz v0, :cond_0

    const/16 v0, 0x72

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    int-to-byte v0, v0

    and-int/lit8 v2, p0, 0x2

    if-eqz v2, :cond_1

    const/16 v2, 0x77

    goto :goto_1

    :cond_1
    move v2, v1

    :goto_1
    int-to-byte v2, v2

    const/4 v3, 0x1

    and-int/2addr p0, v3

    if-eqz p0, :cond_2

    const/16 v1, 0x78

    :cond_2
    int-to-byte p0, v1

    const/4 v1, 0x3

    .line 203
    new-array v1, v1, [B

    const/4 v4, 0x0

    aput-byte v0, v1, v4

    aput-byte v2, v1, v3

    const/4 v0, 0x2

    aput-byte p0, v1, v0

    .line 204
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v1}, Ljava/lang/String;-><init>([B)V

    return-object p0
.end method

.method public read(Z)V
    .locals 1

    .line 160
    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions$Permission;->get()I

    move-result v0

    if-eqz p1, :cond_0

    or-int/lit8 v0, v0, 0x4

    goto :goto_0

    :cond_0
    and-int/lit8 v0, v0, 0xb

    .line 166
    :goto_0
    invoke-virtual {p0, v0}, Lcom/reandroid/utils/io/FilePermissions$Permission;->set(I)V

    return-void
.end method

.method public read()Z
    .locals 0

    .line 157
    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions$Permission;->get()I

    move-result p0

    and-int/lit8 p0, p0, 0x4

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public set(I)V
    .locals 5

    if-ltz p1, :cond_2

    const/4 v0, 0x7

    if-gt p1, v0, :cond_2

    .line 178
    iget v0, p0, Lcom/reandroid/utils/io/FilePermissions$Permission;->index:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    move v3, v2

    move v2, v1

    :goto_0
    const/4 v4, 0x6

    if-ge v1, v4, :cond_1

    if-ne v1, v0, :cond_0

    move v4, p1

    goto :goto_1

    .line 184
    :cond_0
    invoke-direct {p0, v1}, Lcom/reandroid/utils/io/FilePermissions$Permission;->getFor(I)I

    move-result v4

    :goto_1
    mul-int/2addr v4, v3

    add-int/2addr v2, v4

    shl-int/lit8 v3, v3, 0x3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 189
    :cond_1
    iget-object p0, p0, Lcom/reandroid/utils/io/FilePermissions$Permission;->permissions:Lcom/reandroid/utils/io/FilePermissions;

    invoke-virtual {p0, v2}, Lcom/reandroid/utils/io/FilePermissions;->set(I)V

    return-void

    .line 174
    :cond_2
    new-instance p0, Ljava/lang/NumberFormatException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Permission triad out of range: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 221
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions$Permission;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions$Permission;->getString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public write(Z)V
    .locals 1

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions$Permission;->get()I

    move-result v0

    if-eqz p1, :cond_0

    or-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_0
    and-int/lit8 v0, v0, 0xd

    .line 154
    :goto_0
    invoke-virtual {p0, v0}, Lcom/reandroid/utils/io/FilePermissions$Permission;->set(I)V

    return-void
.end method

.method public write()Z
    .locals 0

    .line 145
    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions$Permission;->get()I

    move-result p0

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
