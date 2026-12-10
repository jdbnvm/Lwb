.class public abstract Lcom/reandroid/dex/model/DexDeclaration;
.super Lcom/reandroid/dex/model/Dex;
.source "DexDeclaration.java"

# interfaces
.implements Lcom/reandroid/dex/model/AccessibleDex;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/reandroid/dex/model/Dex;-><init>()V

    return-void
.end method


# virtual methods
.method public addAccessFlag(Lcom/reandroid/dex/common/AccessFlag;)V
    .locals 0

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDeclaration;->getDefinition()Lcom/reandroid/dex/common/IdDefinition;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/reandroid/dex/common/IdDefinition;->addAccessFlag(Lcom/reandroid/dex/common/AccessFlag;)V

    return-void
.end method

.method public getAccessFlags()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/common/Modifier;",
            ">;"
        }
    .end annotation

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDeclaration;->getDefinition()Lcom/reandroid/dex/common/IdDefinition;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/dex/common/IdDefinition;->getAccessFlags()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getClassRepository()Lcom/reandroid/dex/model/DexClassRepository;
    .locals 0

    .line 111
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDeclaration;->getDexLayout()Lcom/reandroid/dex/model/DexLayout;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getRootRepository()Lcom/reandroid/dex/model/DexClassRepository;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDefining()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDeclaration;->getKey()Lcom/reandroid/dex/key/ProgramKey;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/dex/key/ProgramKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public abstract getDefinition()Lcom/reandroid/dex/common/IdDefinition;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/common/IdDefinition<",
            "*>;"
        }
    .end annotation
.end method

.method public abstract getDexClass()Lcom/reandroid/dex/model/DexClass;
.end method

.method public getDexDirectory()Lcom/reandroid/dex/model/DexDirectory;
    .locals 0

    .line 103
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDeclaration;->getDexFile()Lcom/reandroid/dex/model/DexFile;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexFile;->getDexDirectory()Lcom/reandroid/dex/model/DexDirectory;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDexFile()Lcom/reandroid/dex/model/DexFile;
    .locals 0

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDeclaration;->getDexLayout()Lcom/reandroid/dex/model/DexLayout;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexLayout;->getDexFile()Lcom/reandroid/dex/model/DexFile;

    move-result-object p0

    return-object p0
.end method

.method public getDexLayout()Lcom/reandroid/dex/model/DexLayout;
    .locals 3

    .line 93
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/reandroid/dex/model/DexClass;

    if-eq v0, v1, :cond_0

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDeclaration;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getDexLayout()Lcom/reandroid/dex/model/DexLayout;

    move-result-object p0

    return-object p0

    .line 94
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getDexFile() must be override for: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 95
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public abstract getId()Lcom/reandroid/dex/id/IdItem;
.end method

.method public abstract getKey()Lcom/reandroid/dex/key/ProgramKey;
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 0

    .line 118
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDeclaration;->getDefining()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->getPackageName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getProgramElement()Lcom/reandroid/dex/program/AccessibleProgram;
    .locals 0

    .line 139
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDeclaration;->getDefinition()Lcom/reandroid/dex/common/IdDefinition;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getProgramElement()Lcom/reandroid/dex/program/ProgramElement;
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDeclaration;->getProgramElement()Lcom/reandroid/dex/program/AccessibleProgram;

    move-result-object p0

    return-object p0
.end method

.method public hasAccessFlag(Lcom/reandroid/dex/common/AccessFlag;)Z
    .locals 0

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDeclaration;->getAccessFlagsValue()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/common/AccessFlag;->isSet(I)Z

    move-result p0

    return p0
.end method

.method public hasAccessFlag(Lcom/reandroid/dex/common/AccessFlag;Lcom/reandroid/dex/common/AccessFlag;)Z
    .locals 0

    .line 61
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexDeclaration;->hasAccessFlag(Lcom/reandroid/dex/common/AccessFlag;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/model/DexDeclaration;->hasAccessFlag(Lcom/reandroid/dex/common/AccessFlag;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasAccessFlag(Lcom/reandroid/dex/common/AccessFlag;Lcom/reandroid/dex/common/AccessFlag;Lcom/reandroid/dex/common/AccessFlag;)Z
    .locals 0

    .line 64
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexDeclaration;->hasAccessFlag(Lcom/reandroid/dex/common/AccessFlag;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 65
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/model/DexDeclaration;->hasAccessFlag(Lcom/reandroid/dex/common/AccessFlag;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 66
    invoke-virtual {p0, p3}, Lcom/reandroid/dex/model/DexDeclaration;->hasAccessFlag(Lcom/reandroid/dex/common/AccessFlag;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hashCode()I
    .locals 0

    .line 144
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDeclaration;->getKey()Lcom/reandroid/dex/key/ProgramKey;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 146
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isAccessibleTo(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 2

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDeclaration;->getDefining()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 41
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDeclaration;->isInternal()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDeclaration;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/TypeKey;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 44
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDeclaration;->isPrivate()Z

    move-result p0

    xor-int/2addr p0, v1

    return p0
.end method

.method public isAccessibleTo(Lcom/reandroid/dex/model/DexClass;)Z
    .locals 4

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDeclaration;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object v0

    .line 48
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexClass;->getDefining()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    .line 49
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/model/DexClass;->isAccessibleTo(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 52
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->getDefining()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    return v3

    :cond_1
    if-eq v0, p0, :cond_2

    .line 55
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexDeclaration;->isAccessibleTo(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result p0

    if-nez p0, :cond_2

    return v2

    :cond_2
    return v3
.end method

.method public isInSameDirectory(Lcom/reandroid/dex/model/DexDirectory;)Z
    .locals 0

    .line 134
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDeclaration;->getDexDirectory()Lcom/reandroid/dex/model/DexDirectory;

    move-result-object p0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isInSameFile(Lcom/reandroid/dex/model/DexDeclaration;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    .line 127
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDeclaration;->getDexLayout()Lcom/reandroid/dex/model/DexLayout;

    move-result-object p0

    if-nez p0, :cond_2

    return v0

    .line 131
    :cond_2
    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexDeclaration;->getDexLayout()Lcom/reandroid/dex/model/DexLayout;

    move-result-object p1

    if-ne p0, p1, :cond_3

    return v1

    :cond_3
    return v0
.end method

.method public isRemoved()Z
    .locals 0

    .line 75
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDeclaration;->getDefinition()Lcom/reandroid/dex/common/IdDefinition;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 76
    invoke-interface {p0}, Lcom/reandroid/dex/common/IdDefinition;->isRemoved()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public removeAccessFlag(Lcom/reandroid/dex/common/AccessFlag;)V
    .locals 0

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDeclaration;->getDefinition()Lcom/reandroid/dex/common/IdDefinition;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/reandroid/dex/common/IdDefinition;->removeAccessFlag(Lcom/reandroid/dex/common/AccessFlag;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 152
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDeclaration;->getAccessFlags()Ljava/util/Iterator;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/dex/common/Modifier;->toString(Ljava/util/Iterator;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDeclaration;->getKey()Lcom/reandroid/dex/key/ProgramKey;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public uses(Lcom/reandroid/dex/key/Key;)Z
    .locals 1

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDeclaration;->getKey()Lcom/reandroid/dex/key/ProgramKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 35
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexDeclaration;->getDefinition()Lcom/reandroid/dex/common/IdDefinition;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/reandroid/dex/common/IdDefinition;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result p0

    return p0
.end method
