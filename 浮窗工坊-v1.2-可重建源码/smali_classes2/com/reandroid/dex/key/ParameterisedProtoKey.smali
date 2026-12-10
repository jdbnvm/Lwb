.class public Lcom/reandroid/dex/key/ParameterisedProtoKey;
.super Lcom/reandroid/dex/key/ArrayKey;
.source "ParameterisedProtoKey.java"

# interfaces
.implements Lcom/reandroid/dex/key/ParameterisedKey;
.implements Lcom/reandroid/dex/key/ProtoDescriptorKey;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/key/ArrayKey<",
        "Lcom/reandroid/dex/key/ParameterisedTypeKey;",
        ">;",
        "Lcom/reandroid/dex/key/ParameterisedKey;",
        "Lcom/reandroid/dex/key/ProtoDescriptorKey;"
    }
.end annotation


# static fields
.field public static final EMPTY:Lcom/reandroid/dex/key/ParameterisedProtoKey;


# instance fields
.field private final method:Z

.field private final returnType:Lcom/reandroid/dex/key/ParameterisedTypeKey;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 31
    new-instance v0, Lcom/reandroid/dex/key/ParameterisedProtoKey;

    const/4 v1, 0x0

    sget-object v2, Lcom/reandroid/dex/key/ParameterisedProtoKey;->EMPTY_ARRAY:[Lcom/reandroid/dex/key/Key;

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Lcom/reandroid/dex/key/ParameterisedProtoKey;-><init>(ZLcom/reandroid/dex/key/ParameterisedTypeKey;[Lcom/reandroid/dex/key/Key;)V

    sput-object v0, Lcom/reandroid/dex/key/ParameterisedProtoKey;->EMPTY:Lcom/reandroid/dex/key/ParameterisedProtoKey;

    return-void
.end method

.method private constructor <init>(ZLcom/reandroid/dex/key/ParameterisedTypeKey;[Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 39
    invoke-direct {p0, p3}, Lcom/reandroid/dex/key/ArrayKey;-><init>([Lcom/reandroid/dex/key/Key;)V

    .line 40
    iput-boolean p1, p0, Lcom/reandroid/dex/key/ParameterisedProtoKey;->method:Z

    .line 41
    iput-object p2, p0, Lcom/reandroid/dex/key/ParameterisedProtoKey;->returnType:Lcom/reandroid/dex/key/ParameterisedTypeKey;

    return-void
.end method

.method public static create(ZLcom/reandroid/dex/key/ParameterisedTypeKey;[Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ParameterisedProtoKey;
    .locals 1

    if-eqz p2, :cond_0

    .line 221
    array-length v0, p2

    if-nez v0, :cond_2

    :cond_0
    if-nez p1, :cond_1

    .line 223
    sget-object p0, Lcom/reandroid/dex/key/ParameterisedProtoKey;->EMPTY:Lcom/reandroid/dex/key/ParameterisedProtoKey;

    return-object p0

    .line 225
    :cond_1
    sget-object p2, Lcom/reandroid/dex/key/ParameterisedProtoKey;->EMPTY_ARRAY:[Lcom/reandroid/dex/key/Key;

    .line 227
    :cond_2
    new-instance v0, Lcom/reandroid/dex/key/ParameterisedProtoKey;

    invoke-direct {v0, p0, p1, p2}, Lcom/reandroid/dex/key/ParameterisedProtoKey;-><init>(ZLcom/reandroid/dex/key/ParameterisedTypeKey;[Lcom/reandroid/dex/key/Key;)V

    return-object v0
.end method

.method public static read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ParameterisedProtoKey;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 231
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->readASCII()C

    move-result v0

    const/4 v1, 0x1

    const/16 v2, 0x3c

    if-eq v0, v2, :cond_0

    const/16 v3, 0x28

    if-eq v0, v3, :cond_0

    .line 233
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    .line 234
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v1, "Expecting \'<\' or \'("

    invoke-direct {v0, v1, p0}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0

    :cond_0
    const/16 v3, 0x29

    if-ne v0, v2, :cond_1

    const/16 v0, 0x3e

    goto :goto_0

    :cond_1
    move v0, v3

    :goto_0
    const/4 v2, 0x0

    move-object v4, v2

    .line 238
    :goto_1
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v5

    if-nez v5, :cond_3

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v5

    if-eq v5, v0, :cond_3

    if-nez v4, :cond_2

    .line 240
    new-instance v4, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v4}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    .line 242
    :cond_2
    invoke-static {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 244
    :cond_3
    invoke-static {p0, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    if-eq v0, v3, :cond_5

    .line 246
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v5

    if-nez v5, :cond_4

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v5

    const/16 v6, 0x2e

    if-eq v5, v6, :cond_5

    :cond_4
    move-object p0, v2

    goto :goto_2

    .line 247
    :cond_5
    invoke-static {p0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object p0

    :goto_2
    if-eqz v4, :cond_6

    .line 253
    invoke-virtual {v4}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result v2

    new-array v2, v2, [Lcom/reandroid/dex/key/Key;

    invoke-virtual {v4, v2}, Lcom/reandroid/utils/collection/ArrayCollection;->toArrayFill([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/reandroid/dex/key/Key;

    :cond_6
    if-eq v0, v3, :cond_7

    const/4 v1, 0x0

    .line 257
    :cond_7
    invoke-static {v1, p0, v2}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->create(ZLcom/reandroid/dex/key/ParameterisedTypeKey;[Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method appendString(Ljava/lang/StringBuilder;Z)V
    .locals 5

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->getReturnType()Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object v0

    .line 149
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->isBlank()Z

    move-result v1

    if-nez v1, :cond_3

    .line 152
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->isMethod()Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v2, 0x28

    goto :goto_0

    :cond_0
    const/16 v2, 0x3c

    .line 153
    :goto_0
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 154
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_1

    .line 156
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/key/ParameterisedTypeKey;

    invoke-virtual {v4, p1, p2}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->appendString(Ljava/lang/StringBuilder;Z)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    if-eqz v1, :cond_2

    const/16 p0, 0x29

    goto :goto_2

    :cond_2
    const/16 p0, 0x3e

    .line 158
    :goto_2
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_3

    .line 160
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->appendString(Ljava/lang/StringBuilder;Z)V

    :cond_3
    return-void
.end method

.method buildSignature(Lcom/reandroid/dex/key/DalvikSignatureBuilder;)V
    .locals 5

    .line 127
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->getReturnType()Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object v0

    .line 128
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->isBlank()Z

    move-result v1

    if-nez v1, :cond_4

    if-eqz v0, :cond_0

    .line 131
    invoke-virtual {v0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->isInnerType()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 132
    invoke-virtual {p1}, Lcom/reandroid/dex/key/DalvikSignatureBuilder;->flushPending()V

    .line 134
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->isMethod()Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v2, 0x28

    goto :goto_0

    :cond_1
    const/16 v2, 0x3c

    .line 135
    :goto_0
    invoke-virtual {p1, v2}, Lcom/reandroid/dex/key/DalvikSignatureBuilder;->append(C)V

    .line 136
    invoke-virtual {p1}, Lcom/reandroid/dex/key/DalvikSignatureBuilder;->flushPending()V

    .line 137
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_2

    .line 139
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/key/ParameterisedTypeKey;

    invoke-virtual {v4, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->buildSignature(Lcom/reandroid/dex/key/DalvikSignatureBuilder;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    if-eqz v1, :cond_3

    const/16 p0, 0x29

    goto :goto_2

    :cond_3
    const/16 p0, 0x3e

    .line 141
    :goto_2
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/key/DalvikSignatureBuilder;->append(C)V

    if-eqz v0, :cond_4

    .line 143
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->buildSignature(Lcom/reandroid/dex/key/DalvikSignatureBuilder;)V

    :cond_4
    return-void
.end method

.method public changeReturnType(Lcom/reandroid/dex/key/ParameterisedTypeKey;)Lcom/reandroid/dex/key/ParameterisedProtoKey;
    .locals 1

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->getReturnType()Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 55
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->isMethod()Z

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->getElements()[Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {v0, p1, p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->create(ZLcom/reandroid/dex/key/ParameterisedTypeKey;[Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object p0

    return-object p0
.end method

.method public compareTo(Ljava/lang/Object;)I
    .locals 2

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-nez p1, :cond_1

    const/4 p0, -0x1

    return p0

    .line 172
    :cond_1
    instance-of v0, p1, Lcom/reandroid/dex/key/ParameterisedProtoKey;

    if-nez v0, :cond_2

    .line 173
    invoke-static {p0, p1}, Lcom/reandroid/utils/StringsUtil;->compareToString(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 175
    :cond_2
    check-cast p1, Lcom/reandroid/dex/key/ParameterisedProtoKey;

    .line 176
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->getReturnType()Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->getReturnType()Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v0

    if-nez v0, :cond_3

    .line 178
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/ArrayKey;->compareElements(Lcom/reandroid/dex/key/KeyList;)I

    move-result p0

    return p0

    :cond_3
    return v0
.end method

.method public contents()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/key/Key;",
            ">;"
        }
    .end annotation

    .line 122
    invoke-super {p0}, Lcom/reandroid/dex/key/ArrayKey;->contents()Ljava/util/Iterator;

    move-result-object v0

    .line 123
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->getRawType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/CombiningIterator;->singleOne(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 188
    :cond_0
    instance-of v1, p1, Lcom/reandroid/dex/key/ParameterisedProtoKey;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 191
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/ParameterisedProtoKey;

    .line 192
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->getReturnType()Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->getReturnType()Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 193
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->equalsElements(Lcom/reandroid/dex/key/KeyList;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public getParameter(I)Lcom/reandroid/dex/key/ParameterisedTypeKey;
    .locals 0

    .line 100
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ParameterisedTypeKey;

    return-object p0
.end method

.method public bridge synthetic getParameter(I)Lcom/reandroid/dex/key/TypeDescriptorKey;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->getParameter(I)Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getParameters()Lcom/reandroid/dex/key/KeyList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/key/KeyList<",
            "Lcom/reandroid/dex/key/ParameterisedTypeKey;",
            ">;"
        }
    .end annotation

    return-object p0
.end method

.method public getParametersCount()I
    .locals 0

    .line 104
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->size()I

    move-result p0

    return p0
.end method

.method public getRawType()Lcom/reandroid/dex/key/ProtoKey;
    .locals 5

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->isMethod()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->getReturnType()Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 85
    invoke-virtual {v0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->getParametersCount()I

    move-result v1

    .line 88
    new-array v2, v1, [Lcom/reandroid/dex/key/TypeKey;

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 90
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->getParameter(I)Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object v4

    invoke-virtual {v4}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v4

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 92
    :cond_0
    invoke-static {v0, v2}, Lcom/reandroid/dex/key/ProtoKey;->create(Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic getRawType()Lcom/reandroid/dex/key/TypeDescriptorKey;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->getRawType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    return-object p0
.end method

.method public getReturnType()Lcom/reandroid/dex/key/ParameterisedTypeKey;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/reandroid/dex/key/ParameterisedProtoKey;->returnType:Lcom/reandroid/dex/key/ParameterisedTypeKey;

    return-object p0
.end method

.method public bridge synthetic getReturnType()Lcom/reandroid/dex/key/TypeDescriptorKey;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->getReturnType()Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getTypes()Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->getReturnType()Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 65
    invoke-virtual {v0}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->getTypes()Ljava/util/Iterator;

    move-result-object v0

    goto :goto_0

    .line 67
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object v0

    .line 69
    :goto_0
    new-instance v1, Lcom/reandroid/dex/key/ParameterisedProtoKey$1;

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/reandroid/dex/key/ParameterisedProtoKey$1;-><init>(Lcom/reandroid/dex/key/ParameterisedProtoKey;Ljava/util/Iterator;)V

    .line 69
    invoke-static {v1, v0}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    .line 198
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->getReturnType()Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->getHashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public isBlank()Z
    .locals 1

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->getReturnType()Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isMethod()Z
    .locals 0

    .line 45
    iget-boolean p0, p0, Lcom/reandroid/dex/key/ParameterisedProtoKey;->method:Z

    return p0
.end method

.method protected bridge synthetic newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 28
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object p0

    return-object p0
.end method

.method protected newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ParameterisedProtoKey;
    .locals 2

    .line 209
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->isMethod()Z

    move-result v0

    .line 210
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->getReturnType()Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object p0

    .line 211
    array-length v1, p1

    if-nez v1, :cond_1

    if-nez v0, :cond_0

    if-nez p0, :cond_0

    .line 213
    sget-object p0, Lcom/reandroid/dex/key/ParameterisedProtoKey;->EMPTY:Lcom/reandroid/dex/key/ParameterisedProtoKey;

    return-object p0

    .line 215
    :cond_0
    sget-object p1, Lcom/reandroid/dex/key/ParameterisedProtoKey;->EMPTY_ARRAY:[Lcom/reandroid/dex/key/Key;

    .line 217
    :cond_1
    new-instance v1, Lcom/reandroid/dex/key/ParameterisedProtoKey;

    invoke-direct {v1, v0, p0, p1}, Lcom/reandroid/dex/key/ParameterisedProtoKey;-><init>(ZLcom/reandroid/dex/key/ParameterisedTypeKey;[Lcom/reandroid/dex/key/Key;)V

    return-object v1
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;
    .locals 0

    .line 28
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 28
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 28
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object p0

    return-object p0
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ParameterisedProtoKey;
    .locals 1

    .line 112
    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/key/ArrayKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ParameterisedProtoKey;

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->getReturnType()Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 115
    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/key/ParameterisedTypeKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ParameterisedTypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->changeReturnType(Lcom/reandroid/dex/key/ParameterisedTypeKey;)Lcom/reandroid/dex/key/ParameterisedProtoKey;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 202
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 203
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/dex/key/ParameterisedProtoKey;->appendString(Ljava/lang/StringBuilder;Z)V

    .line 204
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
