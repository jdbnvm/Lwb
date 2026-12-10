.class public Lcom/reandroid/dex/key/ArrayKey;
.super Lcom/reandroid/dex/key/KeyList;
.source "ArrayKey.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lcom/reandroid/dex/key/Key;",
        ">",
        "Lcom/reandroid/dex/key/KeyList<",
        "TT;>;"
    }
.end annotation


# static fields
.field private static final EMPTY:Lcom/reandroid/dex/key/ArrayKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/key/ArrayKey<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 31
    new-instance v0, Lcom/reandroid/dex/key/ArrayKey;

    sget-object v1, Lcom/reandroid/dex/key/ArrayKey;->EMPTY_ARRAY:[Lcom/reandroid/dex/key/Key;

    invoke-direct {v0, v1}, Lcom/reandroid/dex/key/ArrayKey;-><init>([Lcom/reandroid/dex/key/Key;)V

    sput-object v0, Lcom/reandroid/dex/key/ArrayKey;->EMPTY:Lcom/reandroid/dex/key/ArrayKey;

    return-void
.end method

.method protected constructor <init>([Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/reandroid/dex/key/KeyList;-><init>([Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public static varargs create([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E::",
            "Lcom/reandroid/dex/key/Key;",
            ">([",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "TE;>;"
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 169
    array-length v0, p0

    if-eqz v0, :cond_0

    .line 172
    new-instance v0, Lcom/reandroid/dex/key/ArrayKey;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/ArrayKey;-><init>([Lcom/reandroid/dex/key/Key;)V

    return-object v0

    .line 170
    :cond_0
    invoke-static {}, Lcom/reandroid/dex/key/ArrayKey;->empty()Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    return-object p0
.end method

.method public static empty()Lcom/reandroid/dex/key/ArrayKey;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E::",
            "Lcom/reandroid/dex/key/Key;",
            ">()",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "TE;>;"
        }
    .end annotation

    .line 166
    sget-object v0, Lcom/reandroid/dex/key/ArrayKey;->EMPTY:Lcom/reandroid/dex/key/ArrayKey;

    return-object v0
.end method

.method public static parse(Ljava/lang/String;)Lcom/reandroid/dex/key/ArrayKey;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E::",
            "Lcom/reandroid/dex/key/Key;",
            ">(",
            "Ljava/lang/String;",
            ")",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "TE;>;"
        }
    .end annotation

    .line 199
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "ArrayKey.parse not implemented"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static read(Lcom/reandroid/dex/smali/SmaliReader;C)Lcom/reandroid/dex/key/ArrayKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E::",
            "Lcom/reandroid/dex/key/Key;",
            ">(",
            "Lcom/reandroid/dex/smali/SmaliReader;",
            "C)",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "TE;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 175
    invoke-static {p0, p1}, Lcom/reandroid/dex/key/ArrayKey;->readElements(Lcom/reandroid/dex/smali/SmaliReader;C)[Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayKey;->create([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    return-object p0
.end method

.method public static readElements(Lcom/reandroid/dex/smali/SmaliReader;C)[Lcom/reandroid/dex/key/Key;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 178
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 179
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->getASCII(I)C

    move-result v0

    if-ne v0, p1, :cond_0

    .line 180
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->readASCII()C

    .line 181
    sget-object p0, Lcom/reandroid/dex/key/ArrayKey;->EMPTY_ARRAY:[Lcom/reandroid/dex/key/Key;

    return-object p0

    .line 183
    :cond_0
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    .line 185
    :goto_0
    invoke-static {p0}, Lcom/reandroid/dex/key/KeyUtil;->readKey(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/Key;

    move-result-object v1

    .line 186
    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    .line 187
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 188
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/SmaliReader;->getASCII(I)C

    move-result v1

    if-ne v1, p1, :cond_1

    .line 193
    invoke-static {p0, p1}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 194
    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p0

    new-array p0, p0, [Lcom/reandroid/dex/key/Key;

    invoke-virtual {v0, p0}, Lcom/reandroid/utils/collection/ArrayCollection;->toArrayFill([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/reandroid/dex/key/Key;

    return-object p0

    :cond_1
    const/16 v1, 0x2c

    .line 191
    invoke-static {p0, v1}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    goto :goto_0
.end method


# virtual methods
.method public add(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "TT;>;"
        }
    .end annotation

    .line 45
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/KeyList;->add(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ArrayKey;

    return-object p0
.end method

.method public bridge synthetic add(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 29
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayKey;->add(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    return-object p0
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 95
    const-string v0, ", "

    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/key/ArrayKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;Ljava/lang/String;)V

    return-void
.end method

.method public append(Lcom/reandroid/dex/smali/SmaliWriter;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ArrayKey;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_2

    .line 102
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/key/ArrayKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    if-eqz v2, :cond_0

    .line 104
    invoke-virtual {p1, p2}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    :cond_0
    if-nez v3, :cond_1

    .line 107
    const-string v2, "# null"

    invoke-virtual {p1, v2}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    goto :goto_1

    .line 109
    :cond_1
    invoke-interface {v3, p1}, Lcom/reandroid/dex/key/Key;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    const/4 v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public bridge synthetic asObject()Ljava/lang/Object;
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ArrayKey;->asObject()[Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public asObject()[Ljava/lang/Object;
    .locals 1

    .line 90
    invoke-super {p0}, Lcom/reandroid/dex/key/KeyList;->asObject()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, [Ljava/lang/Object;

    return-object p0
.end method

.method public clearDuplicates()Lcom/reandroid/dex/key/ArrayKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "TT;>;"
        }
    .end annotation

    .line 73
    invoke-super {p0}, Lcom/reandroid/dex/key/KeyList;->clearDuplicates()Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ArrayKey;

    return-object p0
.end method

.method public clearDuplicates(Ljava/util/Comparator;)Lcom/reandroid/dex/key/ArrayKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TT;>;)",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "TT;>;"
        }
    .end annotation

    .line 77
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/KeyList;->clearDuplicates(Ljava/util/Comparator;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ArrayKey;

    return-object p0
.end method

.method public bridge synthetic clearDuplicates()Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ArrayKey;->clearDuplicates()Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clearDuplicates(Ljava/util/Comparator;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 29
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayKey;->clearDuplicates(Ljava/util/Comparator;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    return-object p0
.end method

.method public compareTo(Ljava/lang/Object;)I
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 142
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/ArrayKey;

    if-nez v0, :cond_1

    .line 143
    invoke-static {p0, p1}, Lcom/reandroid/utils/StringsUtil;->compareToString(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 145
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/ArrayKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayKey;->compareElements(Lcom/reandroid/dex/key/KeyList;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 158
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/ArrayKey;

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 161
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/ArrayKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayKey;->equalsElements(Lcom/reandroid/dex/key/KeyList;)Z

    move-result p0

    return p0
.end method

.method public getInt(I)I
    .locals 0

    .line 38
    invoke-static {p0, p1}, Lcom/reandroid/dex/key/ArrayKeyHelper;->getInt(Lcom/reandroid/dex/key/ArrayKey;I)I

    move-result p0

    return p0
.end method

.method public getString(I)Ljava/lang/String;
    .locals 0

    .line 41
    invoke-static {p0, p1}, Lcom/reandroid/dex/key/ArrayKeyHelper;->getString(Lcom/reandroid/dex/key/ArrayKey;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 150
    invoke-virtual {p0}, Lcom/reandroid/dex/key/ArrayKey;->getHashCode()I

    move-result p0

    return p0
.end method

.method protected newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "TT;>;"
        }
    .end annotation

    .line 82
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-class v0, Lcom/reandroid/dex/key/ArrayKey;

    if-ne p0, v0, :cond_0

    .line 85
    invoke-static {p1}, Lcom/reandroid/dex/key/ArrayKey;->create([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    return-object p0

    .line 83
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Method not implemented"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected bridge synthetic newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 29
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayKey;->newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    return-object p0
.end method

.method public remove(I)Lcom/reandroid/dex/key/ArrayKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "TT;>;"
        }
    .end annotation

    .line 53
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/KeyList;->remove(I)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ArrayKey;

    return-object p0
.end method

.method public remove(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "TT;>;"
        }
    .end annotation

    .line 49
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/KeyList;->remove(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ArrayKey;

    return-object p0
.end method

.method public bridge synthetic remove(I)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 29
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayKey;->remove(I)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic remove(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 29
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayKey;->remove(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    return-object p0
.end method

.method public removeIf(Ljava/util/function/Predicate;)Lcom/reandroid/dex/key/ArrayKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-TT;>;)",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "TT;>;"
        }
    .end annotation

    .line 57
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/KeyList;->removeIf(Ljava/util/function/Predicate;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ArrayKey;

    return-object p0
.end method

.method public bridge synthetic removeIf(Ljava/util/function/Predicate;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 29
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayKey;->removeIf(Ljava/util/function/Predicate;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    return-object p0
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "TT;>;"
        }
    .end annotation

    .line 134
    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/key/KeyList;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ArrayKey;

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 29
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/ArrayKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 29
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/ArrayKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    return-object p0
.end method

.method public set(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "TT;>;"
        }
    .end annotation

    .line 61
    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/key/KeyList;->set(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ArrayKey;

    return-object p0
.end method

.method public bridge synthetic set(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 29
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/ArrayKey;->set(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    return-object p0
.end method

.method public setSize(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "TT;>;"
        }
    .end annotation

    .line 65
    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/key/KeyList;->setSize(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ArrayKey;

    return-object p0
.end method

.method public bridge synthetic setSize(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 29
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/ArrayKey;->setSize(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    return-object p0
.end method

.method public sort(Ljava/util/Comparator;)Lcom/reandroid/dex/key/ArrayKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TT;>;)",
            "Lcom/reandroid/dex/key/ArrayKey<",
            "TT;>;"
        }
    .end annotation

    .line 69
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/KeyList;->sort(Ljava/util/Comparator;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/ArrayKey;

    return-object p0
.end method

.method public bridge synthetic sort(Ljava/util/Comparator;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 29
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/ArrayKey;->sort(Ljava/util/Comparator;)Lcom/reandroid/dex/key/ArrayKey;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 117
    const-string v0, ", "

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/ArrayKey;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 121
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 122
    new-instance v1, Lcom/reandroid/dex/smali/SmaliWriter;

    invoke-direct {v1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;-><init>(Ljava/io/Writer;)V

    .line 124
    :try_start_0
    invoke-virtual {p0, v1, p1}, Lcom/reandroid/dex/key/ArrayKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;Ljava/lang/String;)V

    .line 125
    invoke-virtual {v1}, Lcom/reandroid/dex/smali/SmaliWriter;->close()V

    .line 126
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 128
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "# "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
