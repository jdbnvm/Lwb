.class public Lcom/reandroid/dex/key/TypeListKey;
.super Lcom/reandroid/dex/key/TypeDescriptorList;
.source "TypeListKey.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/key/TypeDescriptorList<",
        "Lcom/reandroid/dex/key/TypeKey;",
        ">;"
    }
.end annotation


# static fields
.field private static final EMPTY:Lcom/reandroid/dex/key/TypeListKey;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 29
    new-instance v0, Lcom/reandroid/dex/key/TypeListKey;

    sget-object v1, Lcom/reandroid/dex/key/TypeListKey;->EMPTY_ARRAY:[Lcom/reandroid/dex/key/Key;

    invoke-direct {v0, v1}, Lcom/reandroid/dex/key/TypeListKey;-><init>([Lcom/reandroid/dex/key/Key;)V

    sput-object v0, Lcom/reandroid/dex/key/TypeListKey;->EMPTY:Lcom/reandroid/dex/key/TypeListKey;

    return-void
.end method

.method private constructor <init>([Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/reandroid/dex/key/TypeDescriptorList;-><init>([Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public static varargs create([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeListKey;
    .locals 1

    .line 127
    invoke-static {p0}, Lcom/reandroid/dex/key/TypeListKey;->removeNulls([Lcom/reandroid/dex/key/Key;)[Lcom/reandroid/dex/key/Key;

    move-result-object p0

    .line 128
    array-length v0, p0

    if-nez v0, :cond_0

    .line 129
    invoke-static {}, Lcom/reandroid/dex/key/TypeListKey;->empty()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0

    .line 131
    :cond_0
    new-instance v0, Lcom/reandroid/dex/key/TypeListKey;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/TypeListKey;-><init>([Lcom/reandroid/dex/key/Key;)V

    return-object v0
.end method

.method public static empty()Lcom/reandroid/dex/key/TypeListKey;
    .locals 1

    .line 124
    sget-object v0, Lcom/reandroid/dex/key/TypeListKey;->EMPTY:Lcom/reandroid/dex/key/TypeListKey;

    return-object v0
.end method

.method public static parseParameters(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeListKey;
    .locals 2

    const/4 v0, 0x0

    .line 155
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {p0, v0, v1}, Lcom/reandroid/dex/key/TypeListKey;->parseParameters(Ljava/lang/String;II)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0
.end method

.method public static parseParameters(Ljava/lang/String;II)Lcom/reandroid/dex/key/TypeListKey;
    .locals 3

    if-ne p2, p1, :cond_0

    .line 159
    invoke-static {}, Lcom/reandroid/dex/key/TypeListKey;->empty()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 v0, 0x0

    if-le p1, p2, :cond_1

    return-object v0

    .line 164
    :cond_1
    new-instance v1, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v1}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    :goto_0
    if-ge p1, p2, :cond_3

    .line 166
    invoke-static {p0, p1, p2}, Lcom/reandroid/dex/key/TypeKey;->parseBinaryType(Ljava/lang/String;II)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    if-nez v2, :cond_2

    return-object v0

    .line 170
    :cond_2
    invoke-virtual {v1, v2}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    .line 171
    invoke-virtual {v2}, Lcom/reandroid/dex/key/TypeKey;->getTypeName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr p1, v2

    goto :goto_0

    .line 173
    :cond_3
    invoke-virtual {v1}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p0

    new-array p0, p0, [Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v1, p0}, Lcom/reandroid/utils/collection/ArrayCollection;->toArrayFill([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/reandroid/dex/key/Key;

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeListKey;->create([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0
.end method

.method public static readParameters(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/TypeListKey;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 136
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/16 v0, 0x28

    .line 137
    invoke-static {p0, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    .line 138
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/4 v0, 0x0

    .line 140
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v1

    const/16 v2, 0x29

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v1

    if-eq v1, v2, :cond_1

    if-nez v0, :cond_0

    .line 142
    new-instance v0, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v0}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    .line 144
    :cond_0
    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/utils/collection/ArrayCollection;->add(Ljava/lang/Object;)Z

    .line 145
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    goto :goto_0

    .line 147
    :cond_1
    invoke-static {p0, v2}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    if-nez v0, :cond_2

    .line 149
    invoke-static {}, Lcom/reandroid/dex/key/TypeListKey;->empty()Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0

    .line 151
    :cond_2
    invoke-virtual {v0}, Lcom/reandroid/utils/collection/ArrayCollection;->size()I

    move-result p0

    new-array p0, p0, [Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/utils/collection/ArrayCollection;->toArrayFill([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/reandroid/dex/key/Key;

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeListKey;->create([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic add(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 27
    check-cast p2, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/TypeListKey;->add(ILcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic add(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 27
    check-cast p1, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeListKey;->add(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0
.end method

.method public add(ILcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/TypeListKey;
    .locals 0

    .line 52
    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/key/TypeDescriptorList;->add(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeListKey;

    return-object p0
.end method

.method public add(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/TypeListKey;
    .locals 0

    .line 48
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/TypeDescriptorList;->add(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeListKey;

    return-object p0
.end method

.method public appendInterfaces(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeListKey;->size()I

    move-result v0

    if-eqz v0, :cond_0

    .line 74
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 75
    const-string v1, "interfaces"

    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->appendCommentNewLine(Ljava/lang/String;)V

    .line 76
    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->IMPLEMENTS:Lcom/reandroid/dex/smali/SmaliDirective;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 78
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    .line 79
    invoke-virtual {v1, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 80
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/key/TypeListKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v3, p1}, Lcom/reandroid/dex/key/TypeKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public compareTo(Ljava/lang/Object;)I
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 89
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/TypeListKey;

    if-nez v0, :cond_1

    .line 90
    invoke-static {p0, p1}, Lcom/reandroid/utils/StringsUtil;->compareToString(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 92
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/TypeListKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeListKey;->compareElements(Lcom/reandroid/dex/key/KeyList;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 100
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/TypeListKey;

    if-eqz v0, :cond_1

    .line 101
    check-cast p1, Lcom/reandroid/dex/key/TypeListKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeListKey;->equalsElements(Lcom/reandroid/dex/key/KeyList;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method bridge synthetic newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 27
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeListKey;->newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0
.end method

.method bridge synthetic newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeDescriptorList;
    .locals 0

    .line 27
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeListKey;->newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0
.end method

.method newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeListKey;
    .locals 0

    .line 43
    invoke-static {p1}, Lcom/reandroid/dex/key/TypeListKey;->create([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic remove(I)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 27
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeListKey;->remove(I)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic remove(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 27
    check-cast p1, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeListKey;->remove(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0
.end method

.method public remove(I)Lcom/reandroid/dex/key/TypeListKey;
    .locals 0

    .line 38
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/TypeDescriptorList;->remove(I)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeListKey;

    return-object p0
.end method

.method public remove(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/TypeListKey;
    .locals 0

    .line 57
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/TypeDescriptorList;->remove(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeListKey;

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 27
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/TypeListKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 27
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/TypeListKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeDescriptorList;
    .locals 0

    .line 27
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/TypeListKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeListKey;
    .locals 0

    .line 66
    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/key/TypeDescriptorList;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeDescriptorList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeListKey;

    return-object p0
.end method

.method public bridge synthetic set(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 27
    check-cast p2, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/TypeListKey;->set(ILcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/TypeListKey;

    move-result-object p0

    return-object p0
.end method

.method public set(ILcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/TypeListKey;
    .locals 0

    .line 61
    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/key/TypeDescriptorList;->set(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeListKey;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 108
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeListKey;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    invoke-static {p0, v1}, Lcom/reandroid/utils/StringsUtil;->join(Ljava/util/Iterator;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0x29

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toStringInterface()Ljava/lang/String;
    .locals 4

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 112
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeListKey;->size()I

    move-result v1

    if-eqz v1, :cond_0

    .line 114
    const-string v2, "\n# interfaces"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 117
    const-string v3, "\n.implements "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/key/TypeListKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 120
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
