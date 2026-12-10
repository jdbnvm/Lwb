.class public Lcom/reandroid/dex/key/NamedTypeKey;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/reandroid/dex/key/Key;


# instance fields
.field private final declaring:Lcom/reandroid/dex/key/TypeKey;

.field private final nameKey:Lcom/reandroid/dex/key/StringKey;

.field private final type:Lcom/reandroid/dex/key/TypeDescriptorKey;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/key/NamedTypeKey;->declaring:Lcom/reandroid/dex/key/TypeKey;

    iput-object p2, p0, Lcom/reandroid/dex/key/NamedTypeKey;->nameKey:Lcom/reandroid/dex/key/StringKey;

    iput-object p3, p0, Lcom/reandroid/dex/key/NamedTypeKey;->type:Lcom/reandroid/dex/key/TypeDescriptorKey;

    return-void
.end method

.method public static create(Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 1

    const/4 v0, 0x0

    invoke-static {v0, p0, p1}, Lcom/reandroid/dex/key/NamedTypeKey;->create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    return-object p0
.end method

.method public static create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 1

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    sget-object v0, Lcom/reandroid/dex/key/StringKey;->EMPTY:Lcom/reandroid/dex/key/StringKey;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/StringKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Lcom/reandroid/dex/key/NamedTypeKey;

    invoke-direct {v0, p0, p1, p2}, Lcom/reandroid/dex/key/NamedTypeKey;-><init>(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static create(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 1

    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    if-eqz p2, :cond_0

    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-static {p0, p1, p2}, Lcom/reandroid/dex/key/NamedTypeKey;->create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static create(Ljava/lang/String;Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 1

    const/4 v0, 0x0

    invoke-static {v0, p0, p1}, Lcom/reandroid/dex/key/NamedTypeKey;->create(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    return-object p0
.end method

.method public static readCall(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    invoke-static {p0}, Lcom/reandroid/dex/key/StringKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/16 v1, 0x2c

    invoke-static {p0, v1}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v1

    const/16 v2, 0x28

    if-ne v1, v2, :cond_0

    invoke-static {p0}, Lcom/reandroid/dex/key/ProtoKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    :goto_0
    invoke-static {v0, p0}, Lcom/reandroid/dex/key/NamedTypeKey;->create(Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    return-object p0
.end method

.method public static readDefinition(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    invoke-static {p0}, Lcom/reandroid/dex/key/StringKey;->readSimpleName(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v1

    const/16 v2, 0x3a

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/16 v2, 0x28

    if-ne v1, v2, :cond_1

    invoke-static {p0}, Lcom/reandroid/dex/key/ProtoKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    :goto_0
    invoke-static {v0, p0}, Lcom/reandroid/dex/key/NamedTypeKey;->create(Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance v1, Lcom/reandroid/dex/smali/SmaliParseException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unexpected character after: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, p0}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v1
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/StringKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    const-string v0, ", "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/reandroid/dex/key/TypeDescriptorKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public appendDefinition(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/StringKey;->appendSimpleName(Lcom/reandroid/dex/smali/SmaliWriter;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object p0

    instance-of v0, p0, Lcom/reandroid/dex/key/TypeKey;

    if-eqz v0, :cond_0

    const/16 v0, 0x3a

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    :cond_0
    invoke-interface {p0, p1}, Lcom/reandroid/dex/key/TypeDescriptorKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public asNamedTypeKey()Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/dex/key/NamedTypeKey;->create(Ljava/lang/String;Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public changeDeclaring(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object v1

    invoke-virtual {p0, p1, v0, v1}, Lcom/reandroid/dex/key/NamedTypeKey;->newInstance(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    return-object p0
.end method

.method public changeName(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/StringKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object v1

    invoke-virtual {p0, v0, p1, v1}, Lcom/reandroid/dex/key/NamedTypeKey;->newInstance(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    return-object p0
.end method

.method public changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 0

    invoke-static {p1}, Lcom/reandroid/dex/key/StringKey;->create(Ljava/lang/String;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/NamedTypeKey;->changeName(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    return-object p0
.end method

.method public changeType(Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/reandroid/dex/key/NamedTypeKey;->newInstance(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    return-object p0
.end method

.method public compareTo(Ljava/lang/Object;)I
    .locals 2

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/NamedTypeKey;

    if-nez v0, :cond_1

    invoke-static {p0, p1}, Lcom/reandroid/utils/StringsUtil;->compareToString(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0

    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/NamedTypeKey;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/NamedTypeKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/key/StringKey;->compareTo(Ljava/lang/Object;)I

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/NamedTypeKey;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/reandroid/dex/key/TypeDescriptorKey;->compareTo(Ljava/lang/Object;)I

    move-result p0

    return p0

    :cond_2
    return v0
.end method

.method public contents()Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/key/Key;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/SingleIterator;->of(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/key/StringKey;->contents()Ljava/util/Iterator;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object v2

    invoke-interface {v2}, Lcom/reandroid/dex/key/TypeDescriptorKey;->contents()Ljava/util/Iterator;

    move-result-object v2

    invoke-static {p0, v0, v1, v2}, Lcom/reandroid/utils/collection/CombiningIterator;->singleThree(Ljava/lang/Object;Ljava/util/Iterator;Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/reandroid/dex/key/NamedTypeKey;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/NamedTypeKey;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/NamedTypeKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/reandroid/dex/key/StringKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/NamedTypeKey;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public equalsIgnoreDeclaring(Lcom/reandroid/dex/key/NamedTypeKey;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v2

    invoke-virtual {p1}, Lcom/reandroid/dex/key/NamedTypeKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/reandroid/dex/key/StringKey;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/NamedTypeKey;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v1

    :cond_2
    return v0
.end method

.method public equalsIgnoreName(Lcom/reandroid/dex/key/NamedTypeKey;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    invoke-virtual {p1}, Lcom/reandroid/dex/key/NamedTypeKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/NamedTypeKey;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v1

    :cond_2
    return v0
.end method

.method public getDeclaring()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/key/NamedTypeKey;->declaring:Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/key/NamedTypeKey;->nameKey:Lcom/reandroid/dex/key/StringKey;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/StringKey;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getNameKey()Lcom/reandroid/dex/key/StringKey;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/key/NamedTypeKey;->nameKey:Lcom/reandroid/dex/key/StringKey;

    return-object p0
.end method

.method public getType()Lcom/reandroid/dex/key/TypeDescriptorKey;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/key/NamedTypeKey;->type:Lcom/reandroid/dex/key/TypeDescriptorKey;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/key/StringKey;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method protected newInstance(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 0

    invoke-static {p1, p2, p3}, Lcom/reandroid/dex/key/NamedTypeKey;->create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/NamedTypeKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    return-object p0
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/NamedTypeKey;
    .locals 1

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    check-cast p2, Lcom/reandroid/dex/key/NamedTypeKey;

    return-object p2

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/reandroid/dex/key/StringKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/StringKey;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/NamedTypeKey;->changeName(Lcom/reandroid/dex/key/StringKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/reandroid/dex/key/TypeDescriptorKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeDescriptorKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/NamedTypeKey;->changeType(Lcom/reandroid/dex/key/TypeDescriptorKey;)Lcom/reandroid/dex/key/NamedTypeKey;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toStringDefinition()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getNameKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/dex/key/StringKey;->getAsSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/NamedTypeKey;->getType()Lcom/reandroid/dex/key/TypeDescriptorKey;

    move-result-object p0

    instance-of v1, p0, Lcom/reandroid/dex/key/TypeKey;

    if-eqz v1, :cond_0

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
