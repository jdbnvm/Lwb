.class Lcom/reandroid/dex/data/HiddenApiData;
.super Lcom/reandroid/dex/base/FixedDexContainer;
.source "HiddenApiData.java"

# interfaces
.implements Lcom/reandroid/arsc/base/OffsetSupplier;
.implements Lcom/reandroid/dex/base/OffsetReceiver;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/data/HiddenApiData$Compact;
    }
.end annotation


# instance fields
.field private classId:Lcom/reandroid/dex/id/ClassId;

.field private directMethods:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

.field private instanceFields:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

.field private offsetReference:Lcom/reandroid/arsc/item/IntegerReference;

.field private staticFields:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

.field private virtualMethods:Lcom/reandroid/dex/data/HiddenApiFlagValueList;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x4

    .line 46
    invoke-direct {p0, v0}, Lcom/reandroid/dex/base/FixedDexContainer;-><init>(I)V

    return-void
.end method

.method private initializeValueList()V
    .locals 2

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiData;->createHiddenApiFlagValueList()[Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    move-result-object v0

    const/4 v1, 0x0

    .line 103
    aget-object v1, v0, v1

    iput-object v1, p0, Lcom/reandroid/dex/data/HiddenApiData;->staticFields:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    const/4 v1, 0x1

    .line 104
    aget-object v1, v0, v1

    iput-object v1, p0, Lcom/reandroid/dex/data/HiddenApiData;->instanceFields:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    const/4 v1, 0x2

    .line 105
    aget-object v1, v0, v1

    iput-object v1, p0, Lcom/reandroid/dex/data/HiddenApiData;->directMethods:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    const/4 v1, 0x3

    .line 106
    aget-object v0, v0, v1

    iput-object v0, p0, Lcom/reandroid/dex/data/HiddenApiData;->virtualMethods:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    return-void
.end method


# virtual methods
.method createHiddenApiFlagValueList()[Lcom/reandroid/dex/data/HiddenApiFlagValueList;
    .locals 2

    const/4 p0, 0x4

    .line 109
    new-array p0, p0, [Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    new-instance v0, Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    invoke-direct {v0}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;-><init>()V

    const/4 v1, 0x0

    aput-object v0, p0, v1

    new-instance v0, Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    invoke-direct {v0}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;-><init>()V

    const/4 v1, 0x1

    aput-object v0, p0, v1

    new-instance v0, Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    invoke-direct {v0}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;-><init>()V

    const/4 v1, 0x2

    aput-object v0, p0, v1

    new-instance v0, Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    invoke-direct {v0}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;-><init>()V

    const/4 v1, 0x3

    aput-object v0, p0, v1

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 194
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 197
    check-cast p1, Lcom/reandroid/dex/data/HiddenApiData;

    .line 198
    iget-object v2, p0, Lcom/reandroid/dex/data/HiddenApiData;->staticFields:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    iget-object v3, p1, Lcom/reandroid/dex/data/HiddenApiData;->staticFields:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    invoke-static {v2, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/reandroid/dex/data/HiddenApiData;->instanceFields:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    iget-object v3, p1, Lcom/reandroid/dex/data/HiddenApiData;->instanceFields:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    .line 199
    invoke-static {v2, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/reandroid/dex/data/HiddenApiData;->directMethods:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    iget-object v3, p1, Lcom/reandroid/dex/data/HiddenApiData;->directMethods:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    .line 200
    invoke-static {v2, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiData;->virtualMethods:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    iget-object p1, p1, Lcom/reandroid/dex/data/HiddenApiData;->virtualMethods:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    .line 201
    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public get(Lcom/reandroid/dex/data/Def;)Lcom/reandroid/dex/data/HiddenApiFlagValue;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/data/Def<",
            "*>;)",
            "Lcom/reandroid/dex/data/HiddenApiFlagValue;"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 51
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/HiddenApiData;->getFlagValueList(Lcom/reandroid/dex/data/Def;)Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 53
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->get(Lcom/reandroid/dex/data/Def;)Lcom/reandroid/dex/data/HiddenApiFlagValue;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getClassId()Lcom/reandroid/dex/id/ClassId;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiData;->classId:Lcom/reandroid/dex/id/ClassId;

    return-object p0
.end method

.method public getDirectMethods()Lcom/reandroid/dex/data/HiddenApiFlagValueList;
    .locals 0

    .line 150
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiData;->directMethods:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    return-object p0
.end method

.method public getFlagValueList(Lcom/reandroid/dex/data/Def;)Lcom/reandroid/dex/data/HiddenApiFlagValueList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/data/Def<",
            "*>;)",
            "Lcom/reandroid/dex/data/HiddenApiFlagValueList;"
        }
    .end annotation

    .line 59
    invoke-virtual {p1}, Lcom/reandroid/dex/data/Def;->getKey()Lcom/reandroid/dex/key/MemberKey;

    move-result-object v0

    .line 60
    instance-of v1, v0, Lcom/reandroid/dex/key/FieldKey;

    if-eqz v1, :cond_1

    .line 61
    invoke-virtual {p1}, Lcom/reandroid/dex/data/Def;->isStatic()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiData;->getStaticFields()Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    move-result-object p0

    return-object p0

    .line 64
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiData;->getInstanceFields()Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    move-result-object p0

    return-object p0

    .line 66
    :cond_1
    instance-of v0, v0, Lcom/reandroid/dex/key/MethodKey;

    if-eqz v0, :cond_3

    .line 67
    check-cast p1, Lcom/reandroid/dex/data/MethodDef;

    invoke-virtual {p1}, Lcom/reandroid/dex/data/MethodDef;->isDirect()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiData;->getDirectMethods()Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    move-result-object p0

    return-object p0

    .line 70
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiData;->getVirtualMethods()Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    move-result-object p0

    return-object p0

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public getInstanceFields()Lcom/reandroid/dex/data/HiddenApiFlagValueList;
    .locals 0

    .line 147
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiData;->instanceFields:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    return-object p0
.end method

.method public getOffset()I
    .locals 0

    .line 157
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiData;->getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 159
    invoke-interface {p0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 173
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiData;->offsetReference:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method

.method public getStaticFields()Lcom/reandroid/dex/data/HiddenApiFlagValueList;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiData;->staticFields:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    return-object p0
.end method

.method public getVirtualMethods()Lcom/reandroid/dex/data/HiddenApiFlagValueList;
    .locals 0

    .line 153
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiData;->virtualMethods:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    .line 206
    iget-object v0, p0, Lcom/reandroid/dex/data/HiddenApiData;->staticFields:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    iget-object v1, p0, Lcom/reandroid/dex/data/HiddenApiData;->instanceFields:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    iget-object v2, p0, Lcom/reandroid/dex/data/HiddenApiData;->directMethods:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiData;->virtualMethods:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    invoke-static {v0, v1, v2, p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method isAllNoRestrictions()Z
    .locals 2

    .line 128
    iget-object v0, p0, Lcom/reandroid/dex/data/HiddenApiData;->staticFields:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->isAllNoRestrictions()Z

    move-result v0

    if-nez v0, :cond_0

    return v1

    .line 131
    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/data/HiddenApiData;->instanceFields:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->isAllNoRestrictions()Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 134
    :cond_1
    iget-object v0, p0, Lcom/reandroid/dex/data/HiddenApiData;->directMethods:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->isAllNoRestrictions()Z

    move-result v0

    if-nez v0, :cond_2

    return v1

    .line 137
    :cond_2
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiData;->virtualMethods:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->isAllNoRestrictions()Z

    move-result p0

    if-nez p0, :cond_3

    return v1

    :cond_3
    const/4 p0, 0x1

    return p0
.end method

.method linkDefArray(Lcom/reandroid/dex/id/ClassId;)V
    .locals 2

    .line 117
    invoke-virtual {p1}, Lcom/reandroid/dex/id/ClassId;->getClassData()Lcom/reandroid/dex/data/ClassData;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 122
    :cond_0
    iget-object v0, p0, Lcom/reandroid/dex/data/HiddenApiData;->staticFields:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    invoke-virtual {p1}, Lcom/reandroid/dex/data/ClassData;->getStaticFieldsArray()Lcom/reandroid/dex/data/StaticFieldDefArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->linkDefArray(Lcom/reandroid/dex/data/DefArray;)V

    .line 123
    iget-object v0, p0, Lcom/reandroid/dex/data/HiddenApiData;->instanceFields:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    invoke-virtual {p1}, Lcom/reandroid/dex/data/ClassData;->getInstanceFieldsArray()Lcom/reandroid/dex/data/FieldDefArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->linkDefArray(Lcom/reandroid/dex/data/DefArray;)V

    .line 124
    iget-object v0, p0, Lcom/reandroid/dex/data/HiddenApiData;->directMethods:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    invoke-virtual {p1}, Lcom/reandroid/dex/data/ClassData;->getDirectMethodsArray()Lcom/reandroid/dex/data/MethodDefArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->linkDefArray(Lcom/reandroid/dex/data/DefArray;)V

    .line 125
    iget-object p0, p0, Lcom/reandroid/dex/data/HiddenApiData;->virtualMethods:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    invoke-virtual {p1}, Lcom/reandroid/dex/data/ClassData;->getVirtualMethodArray()Lcom/reandroid/dex/data/MethodDefArray;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->linkDefArray(Lcom/reandroid/dex/data/DefArray;)V

    return-void
.end method

.method newCompact()Lcom/reandroid/dex/data/HiddenApiData;
    .locals 1

    .line 77
    new-instance v0, Lcom/reandroid/dex/data/HiddenApiData$Compact;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/data/HiddenApiData$Compact;-><init>(Lcom/reandroid/dex/data/HiddenApiData;)V

    return-object v0
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 182
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiData;->getOffset()I

    move-result v0

    if-eqz v0, :cond_0

    .line 186
    invoke-virtual {p1, v0}, Lcom/reandroid/arsc/io/BlockReader;->seek(I)V

    .line 187
    invoke-super {p0, p1}, Lcom/reandroid/dex/base/FixedDexContainer;->onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    return-void

    .line 184
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Can not read at zero"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setClassId(Lcom/reandroid/dex/id/ClassId;)V
    .locals 2

    .line 83
    iget-object v0, p0, Lcom/reandroid/dex/data/HiddenApiData;->classId:Lcom/reandroid/dex/id/ClassId;

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    if-nez v0, :cond_1

    .line 89
    iput-object p1, p0, Lcom/reandroid/dex/data/HiddenApiData;->classId:Lcom/reandroid/dex/id/ClassId;

    .line 91
    invoke-direct {p0}, Lcom/reandroid/dex/data/HiddenApiData;->initializeValueList()V

    const/4 v0, 0x0

    .line 93
    iget-object v1, p0, Lcom/reandroid/dex/data/HiddenApiData;->staticFields:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/data/HiddenApiData;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x1

    .line 94
    iget-object v1, p0, Lcom/reandroid/dex/data/HiddenApiData;->instanceFields:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/data/HiddenApiData;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x2

    .line 95
    iget-object v1, p0, Lcom/reandroid/dex/data/HiddenApiData;->directMethods:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/data/HiddenApiData;->addChild(ILcom/reandroid/arsc/base/Block;)V

    const/4 v0, 0x3

    .line 96
    iget-object v1, p0, Lcom/reandroid/dex/data/HiddenApiData;->virtualMethods:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/data/HiddenApiData;->addChild(ILcom/reandroid/arsc/base/Block;)V

    .line 98
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/HiddenApiData;->linkDefArray(Lcom/reandroid/dex/id/ClassId;)V

    return-void

    .line 87
    :cond_1
    new-instance p0, Lcom/reandroid/dex/base/DexException;

    const-string p1, "Invalid class link state"

    invoke-direct {p0, p1}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setOffset(I)V
    .locals 1

    .line 164
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiData;->getOffsetReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    if-nez v0, :cond_0

    .line 166
    new-instance v0, Lcom/reandroid/arsc/item/NumberIntegerReference;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/NumberIntegerReference;-><init>()V

    .line 167
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/data/HiddenApiData;->setOffsetReference(Lcom/reandroid/arsc/item/IntegerReference;)V

    .line 169
    :cond_0
    invoke-interface {v0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method

.method public setOffsetReference(Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 0

    .line 177
    iput-object p1, p0, Lcom/reandroid/dex/data/HiddenApiData;->offsetReference:Lcom/reandroid/arsc/item/IntegerReference;

    return-void
.end method
