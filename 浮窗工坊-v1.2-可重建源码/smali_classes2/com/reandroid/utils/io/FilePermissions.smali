.class public Lcom/reandroid/utils/io/FilePermissions;
.super Ljava/lang/Object;
.source "FilePermissions.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/utils/io/FilePermissions$Permission;
    }
.end annotation


# instance fields
.field private value:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static of(I)Lcom/reandroid/utils/io/FilePermissions;
    .locals 1

    .line 117
    new-instance v0, Lcom/reandroid/utils/io/FilePermissions;

    invoke-direct {v0}, Lcom/reandroid/utils/io/FilePermissions;-><init>()V

    .line 118
    invoke-virtual {v0, p0}, Lcom/reandroid/utils/io/FilePermissions;->set(I)V

    return-object v0
.end method


# virtual methods
.method public apply(Ljava/io/File;)Z
    .locals 7

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions;->owner()Lcom/reandroid/utils/io/FilePermissions$Permission;

    move-result-object v0

    .line 30
    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions;->group()Lcom/reandroid/utils/io/FilePermissions$Permission;

    move-result-object v1

    .line 31
    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions;->others()Lcom/reandroid/utils/io/FilePermissions$Permission;

    move-result-object p0

    .line 34
    invoke-virtual {v0}, Lcom/reandroid/utils/io/FilePermissions$Permission;->execute()Z

    move-result v2

    .line 35
    invoke-virtual {v0}, Lcom/reandroid/utils/io/FilePermissions$Permission;->execute()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_0

    invoke-virtual {v1}, Lcom/reandroid/utils/io/FilePermissions$Permission;->execute()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions$Permission;->execute()Z

    move-result v3

    if-nez v3, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    move v3, v5

    .line 34
    :goto_0
    invoke-virtual {p1, v2, v3}, Ljava/io/File;->setExecutable(ZZ)Z

    move-result v2

    .line 38
    invoke-virtual {v0}, Lcom/reandroid/utils/io/FilePermissions$Permission;->write()Z

    move-result v3

    .line 39
    invoke-virtual {v0}, Lcom/reandroid/utils/io/FilePermissions$Permission;->write()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v1}, Lcom/reandroid/utils/io/FilePermissions$Permission;->write()Z

    move-result v6

    if-nez v6, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions$Permission;->write()Z

    move-result v6

    if-nez v6, :cond_1

    move v6, v4

    goto :goto_1

    :cond_1
    move v6, v5

    .line 38
    :goto_1
    invoke-virtual {p1, v3, v6}, Ljava/io/File;->setWritable(ZZ)Z

    move-result v3

    or-int/2addr v2, v3

    .line 42
    invoke-virtual {v0}, Lcom/reandroid/utils/io/FilePermissions$Permission;->read()Z

    move-result v3

    .line 43
    invoke-virtual {v0}, Lcom/reandroid/utils/io/FilePermissions$Permission;->read()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {v1}, Lcom/reandroid/utils/io/FilePermissions$Permission;->read()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions$Permission;->read()Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    move v4, v5

    .line 42
    :cond_3
    invoke-virtual {p1, v3, v4}, Ljava/io/File;->setReadable(ZZ)Z

    move-result p0

    or-int/2addr v2, p0

    return v2
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 101
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 104
    check-cast p1, Lcom/reandroid/utils/io/FilePermissions;

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions;->get()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/utils/io/FilePermissions;->get()I

    move-result p1

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public get()I
    .locals 0

    .line 50
    iget p0, p0, Lcom/reandroid/utils/io/FilePermissions;->value:I

    return p0
.end method

.method public group()Lcom/reandroid/utils/io/FilePermissions$Permission;
    .locals 2

    .line 81
    new-instance v0, Lcom/reandroid/utils/io/FilePermissions$Permission;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/reandroid/utils/io/FilePermissions$Permission;-><init>(Lcom/reandroid/utils/io/FilePermissions;I)V

    return-object v0
.end method

.method public hashCode()I
    .locals 0

    .line 109
    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions;->get()I

    move-result p0

    return p0
.end method

.method public high()I
    .locals 0

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions;->get()I

    move-result p0

    div-int/lit16 p0, p0, 0x200

    return p0
.end method

.method public high(I)V
    .locals 2

    if-ltz p1, :cond_0

    const/16 v0, 0x1ff

    if-gt p1, v0, :cond_0

    shl-int/lit8 p1, p1, 0x9

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions;->permissions()I

    move-result v0

    add-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lcom/reandroid/utils/io/FilePermissions;->set(I)V

    return-void

    .line 64
    :cond_0
    new-instance p0, Ljava/lang/NumberFormatException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "High value out of range: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public octal()Ljava/lang/String;
    .locals 2

    .line 87
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "0"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions;->get()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toOctalString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public others()Lcom/reandroid/utils/io/FilePermissions$Permission;
    .locals 2

    .line 84
    new-instance v0, Lcom/reandroid/utils/io/FilePermissions$Permission;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/reandroid/utils/io/FilePermissions$Permission;-><init>(Lcom/reandroid/utils/io/FilePermissions;I)V

    return-object v0
.end method

.method public owner()Lcom/reandroid/utils/io/FilePermissions$Permission;
    .locals 2

    .line 78
    new-instance v0, Lcom/reandroid/utils/io/FilePermissions$Permission;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lcom/reandroid/utils/io/FilePermissions$Permission;-><init>(Lcom/reandroid/utils/io/FilePermissions;I)V

    return-object v0
.end method

.method public permissions()I
    .locals 2

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions;->owner()Lcom/reandroid/utils/io/FilePermissions$Permission;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/utils/io/FilePermissions$Permission;->get()I

    move-result v0

    shl-int/lit8 v0, v0, 0x6

    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions;->group()Lcom/reandroid/utils/io/FilePermissions$Permission;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/utils/io/FilePermissions$Permission;->get()I

    move-result v1

    shl-int/lit8 v1, v1, 0x3

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions;->others()Lcom/reandroid/utils/io/FilePermissions$Permission;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions$Permission;->get()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public permissions(I)V
    .locals 2

    if-ltz p1, :cond_0

    const/16 v0, 0x1ff

    if-gt p1, v0, :cond_0

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions;->high()I

    move-result v0

    shl-int/lit8 v0, v0, 0x9

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Lcom/reandroid/utils/io/FilePermissions;->set(I)V

    return-void

    .line 73
    :cond_0
    new-instance p0, Ljava/lang/NumberFormatException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Permissions value out of range: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public permissionsOctal()Ljava/lang/String;
    .locals 2

    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "0"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions;->permissions()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toOctalString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public permissionsString()Ljava/lang/String;
    .locals 2

    .line 93
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions;->owner()Lcom/reandroid/utils/io/FilePermissions$Permission;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/utils/io/FilePermissions$Permission;->getString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions;->group()Lcom/reandroid/utils/io/FilePermissions$Permission;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/utils/io/FilePermissions$Permission;->getString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions;->others()Lcom/reandroid/utils/io/FilePermissions$Permission;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions$Permission;->getString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public set(I)V
    .locals 2

    const/high16 v0, -0x10000

    and-int/2addr v0, p1

    if-nez v0, :cond_0

    .line 56
    iput p1, p0, Lcom/reandroid/utils/io/FilePermissions;->value:I

    return-void

    .line 54
    :cond_0
    new-instance p0, Ljava/lang/NumberFormatException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Value out of range: "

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

    .line 114
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions;->octal()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/utils/io/FilePermissions;->permissionsString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
