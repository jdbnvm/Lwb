.class public Lcom/reandroid/dex/key/MethodHandleKey;
.super Ljava/lang/Object;
.source "MethodHandleKey.java"

# interfaces
.implements Lcom/reandroid/dex/key/Key;


# instance fields
.field private final handleType:Lcom/reandroid/dex/common/MethodHandleType;

.field private final member:Lcom/reandroid/dex/key/Key;


# direct methods
.method private constructor <init>(Lcom/reandroid/dex/common/MethodHandleType;Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/reandroid/dex/key/MethodHandleKey;->handleType:Lcom/reandroid/dex/common/MethodHandleType;

    .line 37
    iput-object p2, p0, Lcom/reandroid/dex/key/MethodHandleKey;->member:Lcom/reandroid/dex/key/Key;

    return-void
.end method

.method public static create(Lcom/reandroid/dex/common/MethodHandleType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/MethodHandleKey;
    .locals 1

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    .line 126
    new-instance v0, Lcom/reandroid/dex/key/MethodHandleKey;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/key/MethodHandleKey;-><init>(Lcom/reandroid/dex/common/MethodHandleType;Lcom/reandroid/dex/key/Key;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static read(Lcom/reandroid/dex/common/MethodHandleType;Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/MethodHandleKey;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 141
    invoke-virtual {p0}, Lcom/reandroid/dex/common/MethodHandleType;->isField()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 142
    invoke-static {p1}, Lcom/reandroid/dex/key/FieldKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p1

    goto :goto_0

    .line 144
    :cond_0
    invoke-static {p1}, Lcom/reandroid/dex/key/MethodKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p1

    .line 146
    :goto_0
    new-instance v0, Lcom/reandroid/dex/key/MethodHandleKey;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/key/MethodHandleKey;-><init>(Lcom/reandroid/dex/common/MethodHandleType;Lcom/reandroid/dex/key/Key;)V

    return-object v0
.end method

.method public static read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/MethodHandleKey;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 131
    invoke-static {p0}, Lcom/reandroid/dex/common/MethodHandleType;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/common/MethodHandleType;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/16 v1, 0x40

    .line 135
    invoke-static {p0, v1}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 136
    invoke-static {v0, p0}, Lcom/reandroid/dex/key/MethodHandleKey;->read(Lcom/reandroid/dex/common/MethodHandleType;Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 76
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/key/MethodHandleKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;Z)V

    return-void
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodHandleKey;->getHandleType()Lcom/reandroid/dex/common/MethodHandleType;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/reandroid/dex/common/MethodHandleType;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    :cond_0
    const/16 p2, 0x40

    .line 82
    invoke-virtual {p1, p2}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    .line 83
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodHandleKey;->getMember()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/reandroid/dex/key/Key;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public changeMember(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/MethodHandleKey;
    .locals 1

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodHandleKey;->getMember()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 50
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodHandleKey;->getHandleType()Lcom/reandroid/dex/common/MethodHandleType;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/dex/key/MethodHandleKey;->create(Lcom/reandroid/dex/common/MethodHandleType;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object p0

    return-object p0
.end method

.method public compareTo(Ljava/lang/Object;)I
    .locals 2

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 91
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/MethodHandleKey;

    if-nez v0, :cond_1

    .line 92
    invoke-static {p0, p1}, Lcom/reandroid/utils/StringsUtil;->compareToString(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 94
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/MethodHandleKey;

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodHandleKey;->getHandleType()Lcom/reandroid/dex/common/MethodHandleType;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodHandleKey;->getHandleType()Lcom/reandroid/dex/common/MethodHandleType;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v0

    if-eqz v0, :cond_2

    return v0

    .line 99
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodHandleKey;->getMember()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodHandleKey;->getMember()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0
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

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodHandleKey;->getMember()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/dex/key/Key;->contents()Ljava/util/Iterator;

    move-result-object v0

    .line 60
    invoke-static {p0, v0}, Lcom/reandroid/utils/collection/CombiningIterator;->singleOne(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 107
    :cond_0
    instance-of v1, p1, Lcom/reandroid/dex/key/MethodHandleKey;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 110
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/MethodHandleKey;

    .line 111
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodHandleKey;->getHandleType()Lcom/reandroid/dex/common/MethodHandleType;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodHandleKey;->getHandleType()Lcom/reandroid/dex/common/MethodHandleType;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 112
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodHandleKey;->getMember()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodHandleKey;->getMember()Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public getDeclaring()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodHandleKey;->getMember()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-interface {p0}, Lcom/reandroid/dex/key/Key;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method public getHandleType()Lcom/reandroid/dex/common/MethodHandleType;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/reandroid/dex/key/MethodHandleKey;->handleType:Lcom/reandroid/dex/common/MethodHandleType;

    return-object p0
.end method

.method public getMember()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/reandroid/dex/key/MethodHandleKey;->member:Lcom/reandroid/dex/key/Key;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    .line 116
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodHandleKey;->getHandleType()Lcom/reandroid/dex/common/MethodHandleType;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodHandleKey;->getMember()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 30
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/MethodHandleKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object p0

    return-object p0
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/MethodHandleKey;
    .locals 1

    .line 67
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/MethodHandleKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 68
    check-cast p2, Lcom/reandroid/dex/key/MethodHandleKey;

    return-object p2

    .line 70
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodHandleKey;->getMember()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/reandroid/dex/key/Key;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/MethodHandleKey;->changeMember(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 121
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodHandleKey;->getHandleType()Lcom/reandroid/dex/common/MethodHandleType;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/MethodHandleKey;->getMember()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
