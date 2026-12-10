.class public Lcom/reandroid/dex/key/ProtoKey;
.super Ljava/lang/Object;
.source "ProtoKey.java"

# interfaces
.implements Lcom/reandroid/dex/key/ProtoDescriptorKey;


# instance fields
.field private final parameters:Lcom/reandroid/dex/key/TypeListKey;

.field private final returnType:Lcom/reandroid/dex/key/TypeKey;


# direct methods
.method private constructor <init>(Lcom/reandroid/dex/key/TypeListKey;Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/reandroid/dex/key/ProtoKey;->parameters:Lcom/reandroid/dex/key/TypeListKey;

    .line 23
    iput-object p2, p0, Lcom/reandroid/dex/key/ProtoKey;->returnType:Lcom/reandroid/dex/key/TypeKey;

    return-void
.end method

.method public static varargs create(Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;
    .locals 0

    .line 225
    invoke-static {p1}, Lcom/reandroid/dex/key/TypeListKey;->create([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/reandroid/dex/key/ProtoKey;->create(Lcom/reandroid/dex/key/TypeListKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    return-object p0
.end method

.method public static create(Lcom/reandroid/dex/key/TypeListKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;
    .locals 1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    if-nez p0, :cond_1

    .line 232
    invoke-static {}, Lcom/reandroid/dex/key/TypeListKey;->empty()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    .line 234
    :cond_1
    new-instance v0, Lcom/reandroid/dex/key/ProtoKey;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/key/ProtoKey;-><init>(Lcom/reandroid/dex/key/TypeListKey;Lcom/reandroid/dex/key/TypeKey;)V

    return-object v0
.end method

.method public static emptyParameters(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;
    .locals 1

    .line 237
    invoke-static {}, Lcom/reandroid/dex/key/TypeListKey;->empty()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/reandroid/dex/key/ProtoKey;->create(Lcom/reandroid/dex/key/TypeListKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Ljava/lang/String;)Lcom/reandroid/dex/key/ProtoKey;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/4 v0, 0x0

    .line 244
    invoke-static {p0, v0}, Lcom/reandroid/dex/key/ProtoKey;->parse(Ljava/lang/String;I)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Ljava/lang/String;I)Lcom/reandroid/dex/key/ProtoKey;
    .locals 3

    .line 247
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, p1

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-lt v0, v1, :cond_3

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x28

    if-ne v0, v1, :cond_3

    const/16 v0, 0x29

    .line 250
    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    if-gez v0, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 p1, p1, 0x1

    .line 254
    invoke-static {p0, p1, v0}, Lcom/reandroid/dex/key/TypeListKey;->parseParameters(Ljava/lang/String;II)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p1

    if-nez p1, :cond_1

    return-object v2

    :cond_1
    add-int/lit8 v0, v0, 0x1

    .line 258
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {p0, v0, v1}, Lcom/reandroid/dex/key/TypeKey;->parseBinaryType(Ljava/lang/String;II)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    if-nez p0, :cond_2

    return-object v2

    .line 262
    :cond_2
    invoke-static {p1, p0}, Lcom/reandroid/dex/key/ProtoKey;->create(Lcom/reandroid/dex/key/TypeListKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    return-object p0

    :cond_3
    return-object v2
.end method

.method public static read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ProtoKey;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 265
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 266
    invoke-static {p0}, Lcom/reandroid/dex/key/TypeListKey;->readParameters(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v0

    .line 267
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 268
    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    .line 269
    invoke-static {v0, p0}, Lcom/reandroid/dex/key/ProtoKey;->create(Lcom/reandroid/dex/key/TypeListKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x28

    .line 146
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 147
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->appendAll(Ljava/util/Iterator;Z)V

    const/16 v0, 0x29

    .line 148
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 149
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public changeParameter(ILcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;
    .locals 1

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/key/TypeListKey;->set(ILcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ProtoKey;->changeParameters(Lcom/reandroid/dex/key/TypeListKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    return-object p0
.end method

.method public changeParameters(Lcom/reandroid/dex/key/TypeListKey;)Lcom/reandroid/dex/key/ProtoKey;
    .locals 1

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/reandroid/dex/key/TypeListKey;->equalsIgnoreEmpty(Lcom/reandroid/dex/key/KeyList;Lcom/reandroid/dex/key/KeyList;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 63
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/reandroid/dex/key/ProtoKey;->create(Lcom/reandroid/dex/key/TypeListKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    return-object p0
.end method

.method public changeReturnType(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;
    .locals 1

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 72
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/dex/key/ProtoKey;->create(Lcom/reandroid/dex/key/TypeListKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    return-object p0
.end method

.method public compareTo(Ljava/lang/Object;)I
    .locals 2

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 157
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/ProtoKey;

    if-nez v0, :cond_1

    .line 158
    invoke-static {p0, p1}, Lcom/reandroid/utils/StringsUtil;->compareToString(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 160
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/ProtoKey;

    .line 161
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/ProtoKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v0

    if-eqz v0, :cond_2

    return v0

    .line 165
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/ProtoKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0
.end method

.method public contents()Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/Key;",
            ">;"
        }
    .end annotation

    .line 129
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getShorty()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v0

    .line 130
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 131
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-static {v2}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v2

    .line 127
    invoke-static {p0, v0, v1, v2}, Lcom/reandroid/utils/collection/CombiningIterator;->singleThree(Ljava/lang/Object;Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public equals(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/TypeListKey;)Z
    .locals 1

    .line 193
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 196
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    if-nez p2, :cond_1

    .line 198
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeListKey;->isEmpty()Z

    move-result p0

    return p0

    .line 200
    :cond_1
    invoke-virtual {p0, p2}, Lcom/reandroid/dex/key/TypeListKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 207
    :cond_0
    instance-of v1, p1, Lcom/reandroid/dex/key/ProtoKey;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 210
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/ProtoKey;

    .line 211
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/ProtoKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 212
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/ProtoKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public equalsParameters(Lcom/reandroid/dex/key/ProtoKey;)Z
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 190
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/ProtoKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/dex/key/TypeListKey;->equalsIgnoreEmpty(Lcom/reandroid/dex/key/KeyList;Lcom/reandroid/dex/key/KeyList;)Z

    move-result p0

    return p0
.end method

.method public equalsParameters(Lcom/reandroid/dex/key/TypeListKey;)Z
    .locals 0

    .line 181
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/dex/key/TypeListKey;->equalsIgnoreEmpty(Lcom/reandroid/dex/key/KeyList;Lcom/reandroid/dex/key/KeyList;)Z

    move-result p0

    return p0
.end method

.method public equalsReturnType(Lcom/reandroid/dex/key/ProtoKey;)Z
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 178
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/ProtoKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public equalsReturnType(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 169
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getDetailedShorty()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 101
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/ProtoKey;->getDetailedShorty(Ljava/util/function/Predicate;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getDetailedShorty(Ljava/util/function/Predicate;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 104
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v1, v0, p1}, Lcom/reandroid/dex/key/TypeKey;->appendDetailedShorty(Ljava/lang/StringBuilder;Ljava/util/function/Predicate;)V

    .line 106
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    .line 107
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeListKey;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 109
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/key/TypeListKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v3, v0, p1}, Lcom/reandroid/dex/key/TypeKey;->appendDetailedShorty(Ljava/lang/StringBuilder;Ljava/util/function/Predicate;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 111
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getParameter(I)Lcom/reandroid/dex/key/TypeDescriptorKey;
    .locals 0

    .line 15
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ProtoKey;->getParameter(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getParameter(I)Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeListKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public getParameterIndex(I)I
    .locals 5

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getParametersCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_2

    if-ne v2, p1, :cond_0

    return v1

    .line 48
    :cond_0
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/key/ProtoKey;->getParameter(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v3

    add-int/lit8 v4, v2, 0x1

    .line 50
    invoke-virtual {v3}, Lcom/reandroid/dex/key/TypeKey;->isWide()Z

    move-result v3

    if-eqz v3, :cond_1

    add-int/lit8 v2, v2, 0x2

    goto :goto_1

    :cond_1
    move v2, v4

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method public getParameterRegistersCount()I
    .locals 3

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    .line 116
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 117
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/key/TypeKey;

    add-int/lit8 v2, v0, 0x1

    .line 119
    invoke-virtual {v1}, Lcom/reandroid/dex/key/TypeKey;->isWide()Z

    move-result v1

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_0
    move v0, v2

    goto :goto_0

    :cond_1
    return v0
.end method

.method public bridge synthetic getParameters()Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 15
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0
.end method

.method public getParameters()Lcom/reandroid/dex/key/TypeListKey;
    .locals 0

    .line 85
    iget-object p0, p0, Lcom/reandroid/dex/key/ProtoKey;->parameters:Lcom/reandroid/dex/key/TypeListKey;

    return-object p0
.end method

.method public getRegister(I)I
    .locals 4

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getParametersCount()I

    move-result v0

    if-lt p1, v0, :cond_0

    move p1, v0

    :cond_0
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v0, p1, :cond_2

    .line 33
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/ProtoKey;->getParameter(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    add-int/lit8 v3, v1, 0x1

    .line 35
    invoke-virtual {v2}, Lcom/reandroid/dex/key/TypeKey;->isWide()Z

    move-result v2

    if-eqz v2, :cond_1

    add-int/lit8 v1, v1, 0x2

    goto :goto_1

    :cond_1
    move v1, v3

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method public bridge synthetic getReturnType()Lcom/reandroid/dex/key/TypeDescriptorKey;
    .locals 0

    .line 15
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getReturnType()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/reandroid/dex/key/ProtoKey;->returnType:Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public getShorty()Ljava/lang/String;
    .locals 5

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v0

    .line 92
    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeListKey;->size()I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    .line 93
    new-array v3, v1, [C

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->shorty()C

    move-result p0

    const/4 v4, 0x0

    aput-char p0, v3, v4

    :goto_0
    if-ge v2, v1, :cond_0

    add-int/lit8 p0, v2, -0x1

    .line 96
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/TypeListKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->shorty()C

    move-result p0

    aput-char p0, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 98
    :cond_0
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v3}, Ljava/lang/String;-><init>([C)V

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    .line 217
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeListKey;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public removeParameter(I)Lcom/reandroid/dex/key/ProtoKey;
    .locals 1

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/TypeListKey;->remove(I)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ProtoKey;->changeParameters(Lcom/reandroid/dex/key/TypeListKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 15
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/ProtoKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    return-object p0
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ProtoKey;
    .locals 1

    .line 136
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 137
    check-cast p2, Lcom/reandroid/dex/key/ProtoKey;

    return-object p2

    .line 139
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/key/TypeKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/ProtoKey;->changeReturnType(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v0

    .line 140
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/TypeListKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/ProtoKey;->changeParameters(Lcom/reandroid/dex/key/TypeListKey;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 221
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getParameters()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/key/TypeListKey;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/ProtoKey;->getReturnType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
