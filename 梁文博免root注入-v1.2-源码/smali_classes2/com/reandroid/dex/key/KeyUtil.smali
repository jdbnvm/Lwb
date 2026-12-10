.class public Lcom/reandroid/dex/key/KeyUtil;
.super Ljava/lang/Object;


# static fields
.field public static final ANY_NAME:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "*"

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/key/KeyUtil;->ANY_NAME:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getReturnTypeForValue(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/reandroid/dex/key/KeyUtil;->getReturnTypeForValue(Lcom/reandroid/dex/key/Key;I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0
.end method

.method private static getReturnTypeForValue(Lcom/reandroid/dex/key/Key;I)Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    instance-of v0, p0, Lcom/reandroid/dex/key/StringKey;

    if-eqz v0, :cond_0

    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->STRING:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->setArrayDimension(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_0
    instance-of v0, p0, Lcom/reandroid/dex/key/TypeKey;

    if-eqz v0, :cond_1

    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->CLASS:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->setArrayDimension(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_1
    instance-of v0, p0, Lcom/reandroid/dex/key/PrimitiveKey;

    if-eqz v0, :cond_2

    check-cast p0, Lcom/reandroid/dex/key/PrimitiveKey;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->valueType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->setArrayDimension(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_2
    instance-of v0, p0, Lcom/reandroid/dex/key/EnumKey;

    if-eqz v0, :cond_3

    check-cast p0, Lcom/reandroid/dex/key/EnumKey;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/EnumKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->setArrayDimension(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_3
    instance-of v0, p0, Lcom/reandroid/dex/key/AnnotationItemKey;

    if-eqz v0, :cond_4

    check-cast p0, Lcom/reandroid/dex/key/AnnotationItemKey;

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeKey;->setArrayDimension(I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_4
    instance-of v0, p0, Lcom/reandroid/dex/key/KeyList;

    if-eqz v0, :cond_5

    check-cast p0, Lcom/reandroid/dex/key/KeyList;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/KeyList;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object p0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/reandroid/dex/key/KeyUtil;->getReturnTypeForValue(Lcom/reandroid/dex/key/Key;I)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    return-object p0

    :cond_5
    const/4 p0, 0x0

    return-object p0
.end method

.method public static matches(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x1

    if-nez p0, :cond_1

    if-nez p1, :cond_0

    return v0

    :cond_0
    sget-object p0, Lcom/reandroid/dex/key/KeyUtil;->ANY_NAME:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    const/4 v1, 0x0

    if-nez p1, :cond_2

    return v1

    :cond_2
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    sget-object v2, Lcom/reandroid/dex/key/KeyUtil;->ANY_NAME:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    return v1

    :cond_3
    return v0
.end method

.method public static readKey(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/Key;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;Z)Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    if-eqz v0, :cond_2

    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->SUB_ANNOTATION:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne v0, v1, :cond_0

    invoke-static {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0

    :cond_0
    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->ENUM:Lcom/reandroid/dex/smali/SmaliDirective;

    if-ne v0, v1, :cond_1

    invoke-static {p0}, Lcom/reandroid/dex/key/EnumKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/EnumKey;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v1, "Unexpected directive"

    invoke-direct {v0, v1, p0}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0

    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->getASCII(I)C

    move-result v0

    const/16 v1, 0x7b

    if-ne v0, v1, :cond_3

    invoke-static {p0}, Lcom/reandroid/dex/key/ArrayValueKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p0

    return-object p0

    :cond_3
    const/16 v1, 0x22

    if-ne v0, v1, :cond_4

    invoke-static {p0}, Lcom/reandroid/dex/key/StringKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/StringKey;

    move-result-object p0

    return-object p0

    :cond_4
    const/16 v1, 0x28

    if-ne v0, v1, :cond_5

    invoke-static {p0}, Lcom/reandroid/dex/key/ProtoKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    return-object p0

    :cond_5
    const/16 v2, 0x6e

    if-ne v0, v2, :cond_6

    invoke-static {p0}, Lcom/reandroid/dex/key/NullValueKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/NullValueKey;

    move-result-object p0

    return-object p0

    :cond_6
    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->readSafe(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object v2

    if-eqz v2, :cond_7

    return-object v2

    :cond_7
    invoke-static {p0}, Lcom/reandroid/dex/key/MethodHandleKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/MethodHandleKey;

    move-result-object v2

    if-eqz v2, :cond_8

    return-object v2

    :cond_8
    invoke-static {v0}, Lcom/reandroid/dex/key/TypeKey;->primitiveType(C)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v2

    if-eqz v2, :cond_9

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->readASCII()C

    return-object v2

    :cond_9
    const/16 v2, 0x4c

    if-eq v0, v2, :cond_a

    const/16 v2, 0x5b

    if-eq v0, v2, :cond_a

    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v1, "Unrecognized value"

    invoke-direct {v0, v1, p0}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0

    :cond_a
    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v2

    if-nez v2, :cond_c

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v2

    const/16 v3, 0x2d

    if-ne v2, v3, :cond_c

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->readASCII()C

    const/16 v2, 0x3e

    invoke-static {p0, v2}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;C)V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    invoke-static {p0}, Lcom/reandroid/dex/key/StringKey;->readSimpleName(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/StringKey;

    move-result-object v2

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/16 v3, 0x3a

    invoke-static {p0, v1, v3}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;CC)C

    move-result v3

    if-ne v3, v1, :cond_b

    const/4 v1, -0x1

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    invoke-static {p0}, Lcom/reandroid/dex/key/ProtoKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/ProtoKey;

    move-result-object p0

    invoke-static {v0, v2, p0}, Lcom/reandroid/dex/key/MethodKey;->create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/ProtoKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0

    :cond_b
    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-static {v0, v2, p0}, Lcom/reandroid/dex/key/FieldKey;->create(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/StringKey;Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p0

    return-object p0

    :cond_c
    return-object v0
.end method
