.class public Lcom/reandroid/dex/key/AnnotationItemKey;
.super Lcom/reandroid/dex/key/KeyList;
.source "AnnotationItemKey.java"

# interfaces
.implements Lcom/reandroid/dex/key/Key;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/key/KeyList<",
        "Lcom/reandroid/dex/key/AnnotationElementKey;",
        ">;",
        "Lcom/reandroid/dex/key/Key;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/key/AnnotationElementKey;",
        ">;"
    }
.end annotation


# instance fields
.field private final type:Lcom/reandroid/dex/key/TypeKey;

.field private final visibility:Lcom/reandroid/dex/common/AnnotationVisibility;


# direct methods
.method private constructor <init>(Lcom/reandroid/dex/common/AnnotationVisibility;Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/Key;)V
    .locals 1

    const/4 v0, 0x1

    .line 41
    invoke-direct {p0, p3, v0}, Lcom/reandroid/dex/key/KeyList;-><init>([Lcom/reandroid/dex/key/Key;Z)V

    .line 42
    iput-object p1, p0, Lcom/reandroid/dex/key/AnnotationItemKey;->visibility:Lcom/reandroid/dex/common/AnnotationVisibility;

    .line 43
    iput-object p2, p0, Lcom/reandroid/dex/key/AnnotationItemKey;->type:Lcom/reandroid/dex/key/TypeKey;

    return-void
.end method

.method private addUnchecked(Lcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 0

    .line 136
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/KeyList;->add(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationItemKey;

    return-object p0
.end method

.method private static containsElementName(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 4

    .line 346
    invoke-static {p0}, Lcom/reandroid/utils/ObjectsStore;->size(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    .line 348
    invoke-static {p0, v2}, Lcom/reandroid/utils/ObjectsStore;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/AnnotationElementKey;

    .line 349
    invoke-virtual {v3}, Lcom/reandroid/dex/key/AnnotationElementKey;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static varargs create(Lcom/reandroid/dex/common/AnnotationVisibility;Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 0

    .line 297
    invoke-static {p0, p1, p2}, Lcom/reandroid/dex/key/AnnotationItemKey;->createKey(Lcom/reandroid/dex/common/AnnotationVisibility;Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method private static createKey(Lcom/reandroid/dex/common/AnnotationVisibility;Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 303
    :cond_0
    new-instance v0, Lcom/reandroid/dex/key/AnnotationItemKey;

    invoke-static {p2}, Lcom/reandroid/dex/key/AnnotationItemKey;->removeNulls([Lcom/reandroid/dex/key/Key;)[Lcom/reandroid/dex/key/Key;

    move-result-object p2

    invoke-direct {v0, p0, p1, p2}, Lcom/reandroid/dex/key/AnnotationItemKey;-><init>(Lcom/reandroid/dex/common/AnnotationVisibility;Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/Key;)V

    return-object v0
.end method

.method static synthetic lambda$getMethods$1(Lcom/reandroid/dex/key/TypeKey;Lcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/MethodKey;
    .locals 0

    .line 181
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->toMethod(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/MethodKey;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$remove$0(Ljava/lang/String;Lcom/reandroid/dex/key/AnnotationElementKey;)Z
    .locals 0

    .line 62
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationElementKey;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static parse(Ljava/lang/String;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 0

    if-eqz p0, :cond_0

    .line 358
    :try_start_0
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliReader;->of(Ljava/lang/String;)Lcom/reandroid/dex/smali/SmaliReader;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 307
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 308
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    .line 309
    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->ANNOTATION:Lcom/reandroid/dex/smali/SmaliDirective;

    if-eq v0, v1, :cond_0

    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->SUB_ANNOTATION:Lcom/reandroid/dex/smali/SmaliDirective;

    if-eq v0, v1, :cond_0

    .line 310
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v1, "Expecting annotation directive"

    invoke-direct {v0, v1, p0}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0

    .line 313
    :cond_0
    sget-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->ANNOTATION:Lcom/reandroid/dex/smali/SmaliDirective;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    .line 314
    invoke-static {p0}, Lcom/reandroid/dex/common/AnnotationVisibility;->parse(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/common/AnnotationVisibility;

    move-result-object v1

    if-nez v1, :cond_2

    .line 316
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v1, "Unrecognized annotation visibility"

    invoke-direct {v0, v1, p0}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0

    :cond_1
    move-object v1, v2

    .line 319
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 320
    invoke-static {p0}, Lcom/reandroid/dex/key/TypeKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object v3

    .line 321
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    move-object v4, v2

    .line 323
    :goto_0
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/SmaliDirective;->isEnd(Lcom/reandroid/dex/smali/SmaliReader;)Z

    move-result v5

    if-nez v5, :cond_4

    .line 324
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v5

    .line 325
    invoke-static {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object v6

    .line 326
    invoke-virtual {v6}, Lcom/reandroid/dex/key/AnnotationElementKey;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Lcom/reandroid/dex/key/AnnotationItemKey;->containsElementName(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_3

    .line 332
    invoke-static {v4, v6}, Lcom/reandroid/utils/ObjectsStore;->add(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 333
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    goto :goto_0

    .line 328
    :cond_3
    invoke-virtual {p0, v5}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    .line 329
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Duplicate element name: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Lcom/reandroid/dex/key/AnnotationElementKey;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0

    :cond_4
    const/4 v5, 0x1

    .line 335
    invoke-static {p0, v0, v5}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;Lcom/reandroid/dex/smali/SmaliDirective;Z)V

    if-eqz v4, :cond_5

    .line 338
    invoke-static {v4}, Lcom/reandroid/utils/ObjectsStore;->size(Ljava/lang/Object;)I

    move-result p0

    new-array v2, p0, [Lcom/reandroid/dex/key/Key;

    .line 339
    invoke-static {v4, v2}, Lcom/reandroid/utils/ObjectsStore;->collect(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 343
    :cond_5
    invoke-static {v1, v3, v2}, Lcom/reandroid/dex/key/AnnotationItemKey;->createKey(Lcom/reandroid/dex/common/AnnotationVisibility;Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method private replaceMethodKeys(Lcom/reandroid/dex/key/MethodKey;Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 2

    .line 210
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    .line 211
    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object p0

    .line 214
    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    .line 215
    invoke-virtual {v0, v1}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 216
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/key/AnnotationItemKey;->changeType(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, p0

    .line 218
    :goto_0
    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getName()Ljava/lang/String;

    move-result-object p1

    .line 219
    invoke-virtual {p2}, Lcom/reandroid/dex/key/MethodKey;->getName()Ljava/lang/String;

    move-result-object p2

    .line 220
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {p0, p2}, Lcom/reandroid/dex/key/AnnotationItemKey;->containsElement(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 221
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->get(Ljava/lang/String;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 224
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->indexOf(Ljava/lang/Object;)I

    move-result p0

    invoke-virtual {p1, p2}, Lcom/reandroid/dex/key/AnnotationElementKey;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object p1

    .line 223
    invoke-virtual {v0, p0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->set(ILcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0
.end method


# virtual methods
.method public add(Lcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 1

    if-nez p1, :cond_0

    return-object p0

    .line 131
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationElementKey;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/AnnotationItemKey;->remove(Ljava/lang/String;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    .line 132
    invoke-direct {p0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->addUnchecked(Lcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    .line 133
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->sorted()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public add(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 0

    .line 124
    invoke-static {p1, p2}, Lcom/reandroid/dex/key/AnnotationElementKey;->create(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->add(Lcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic add(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 35
    check-cast p1, Lcom/reandroid/dex/key/AnnotationElementKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->add(Lcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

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

    .line 240
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 241
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getVisibility()Lcom/reandroid/dex/common/AnnotationVisibility;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;)Z

    .line 242
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/TypeKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    .line 243
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentPlus()V

    .line 244
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendAllWithDoubleNewLine(Ljava/util/Iterator;)V

    .line 245
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->indentMinus()V

    .line 246
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->appendEnd(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public bridge synthetic asObject()Ljava/lang/Object;
    .locals 0

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->asObject()Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public asObject()Ljava/util/Map;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 186
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->size()I

    move-result v0

    .line 187
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1, v0}, Ljava/util/LinkedHashMap;-><init>(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 189
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/key/AnnotationItemKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/AnnotationElementKey;

    .line 190
    invoke-virtual {v3}, Lcom/reandroid/dex/key/AnnotationElementKey;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Lcom/reandroid/dex/key/AnnotationElementKey;->asObject()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public changeType(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 1

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 59
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getVisibility()Lcom/reandroid/dex/common/AnnotationVisibility;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getElements()[Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {v0, p1, p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->createKey(Lcom/reandroid/dex/common/AnnotationVisibility;Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public changeVisibility(Lcom/reandroid/dex/common/AnnotationVisibility;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 1

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getVisibility()Lcom/reandroid/dex/common/AnnotationVisibility;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 93
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getElements()[Lcom/reandroid/dex/key/Key;

    move-result-object p0

    invoke-static {p1, v0, p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->createKey(Lcom/reandroid/dex/common/AnnotationVisibility;Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public clearDuplicates()Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 0

    .line 160
    invoke-super {p0}, Lcom/reandroid/dex/key/KeyList;->clearDuplicates()Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationItemKey;

    return-object p0
.end method

.method public clearDuplicates(Ljava/util/Comparator;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-",
            "Lcom/reandroid/dex/key/AnnotationElementKey;",
            ">;)",
            "Lcom/reandroid/dex/key/AnnotationItemKey;"
        }
    .end annotation

    .line 164
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/KeyList;->clearDuplicates(Ljava/util/Comparator;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationItemKey;

    return-object p0
.end method

.method public bridge synthetic clearDuplicates()Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->clearDuplicates()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clearDuplicates(Ljava/util/Comparator;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 35
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->clearDuplicates(Ljava/util/Comparator;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public compareTo(Ljava/lang/Object;)I
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 254
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/AnnotationItemKey;

    if-nez v0, :cond_1

    const/4 p0, -0x1

    return p0

    .line 257
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/AnnotationItemKey;

    .line 258
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0
.end method

.method computeHash()I
    .locals 2

    .line 263
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getVisibility()Lcom/reandroid/dex/common/AnnotationVisibility;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    invoke-super {p0}, Lcom/reandroid/dex/key/KeyList;->computeHash()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public containsElement(Ljava/lang/String;)Z
    .locals 4

    .line 113
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    .line 115
    invoke-virtual {p0, v2}, Lcom/reandroid/dex/key/AnnotationItemKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/key/AnnotationElementKey;

    if-eqz v3, :cond_0

    .line 116
    invoke-virtual {v3}, Lcom/reandroid/dex/key/AnnotationElementKey;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public contents()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/key/Key;",
            ">;"
        }
    .end annotation

    .line 233
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    .line 234
    invoke-super {p0}, Lcom/reandroid/dex/key/KeyList;->contents()Ljava/util/Iterator;

    move-result-object v1

    .line 235
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getMethods()Ljava/util/Iterator;

    move-result-object p0

    .line 232
    invoke-static {v0, v1, p0}, Lcom/reandroid/utils/collection/CombiningIterator;->singleTwo(Ljava/lang/Object;Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 281
    :cond_0
    instance-of v1, p1, Lcom/reandroid/dex/key/AnnotationItemKey;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 284
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/AnnotationItemKey;

    .line 285
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->hashCode()I

    move-result v1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->hashCode()I

    move-result v3

    if-ne v1, v3, :cond_2

    .line 286
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getVisibility()Lcom/reandroid/dex/common/AnnotationVisibility;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->getVisibility()Lcom/reandroid/dex/common/AnnotationVisibility;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 287
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 288
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->equalsElements(Lcom/reandroid/dex/key/KeyList;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public equalsMethod(Lcom/reandroid/dex/key/MethodKey;)Z
    .locals 2

    if-eqz p1, :cond_0

    .line 272
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getDeclaring()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 273
    invoke-virtual {p1}, Lcom/reandroid/dex/key/MethodKey;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->containsElement(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public equalsType(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 0

    .line 267
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public get(Ljava/lang/String;)Lcom/reandroid/dex/key/AnnotationElementKey;
    .locals 4

    .line 96
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 98
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/key/AnnotationItemKey;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/key/AnnotationElementKey;

    if-eqz v2, :cond_0

    .line 99
    invoke-virtual {v2}, Lcom/reandroid/dex/key/AnnotationElementKey;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getMethods()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/MethodKey;",
            ">;"
        }
    .end annotation

    .line 180
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    .line 181
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v1, Lcom/reandroid/dex/key/AnnotationItemKey$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lcom/reandroid/dex/key/AnnotationItemKey$$ExternalSyntheticLambda1;-><init>(Lcom/reandroid/dex/key/TypeKey;)V

    invoke-static {p0, v1}, Lcom/reandroid/utils/collection/ComputeIterator;->of(Ljava/util/Iterator;Ljava/util/function/Function;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public getOrCreate(Ljava/lang/String;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 1

    .line 83
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->get(Ljava/lang/String;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    const/4 v0, 0x0

    .line 87
    invoke-static {p1, v0}, Lcom/reandroid/dex/key/AnnotationElementKey;->create(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->add(Lcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->sorted()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    .line 173
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->hasVisibility()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 174
    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->ANNOTATION:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0

    .line 176
    :cond_0
    sget-object p0, Lcom/reandroid/dex/smali/SmaliDirective;->SUB_ANNOTATION:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method public getType()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/reandroid/dex/key/AnnotationItemKey;->type:Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public getValue(Ljava/lang/String;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 106
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->get(Ljava/lang/String;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 108
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationElementKey;->getValue()Lcom/reandroid/dex/key/Key;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getVisibility()Lcom/reandroid/dex/common/AnnotationVisibility;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/reandroid/dex/key/AnnotationItemKey;->visibility:Lcom/reandroid/dex/common/AnnotationVisibility;

    return-object p0
.end method

.method public hasVisibility()Z
    .locals 0

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getVisibility()Lcom/reandroid/dex/common/AnnotationVisibility;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hashCode()I
    .locals 0

    .line 293
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getHashCode()I

    move-result p0

    return p0
.end method

.method newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 1

    .line 169
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getVisibility()Lcom/reandroid/dex/common/AnnotationVisibility;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object p0

    invoke-static {v0, p0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->createKey(Lcom/reandroid/dex/common/AnnotationVisibility;Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method bridge synthetic newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 35
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public remove(I)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 0

    .line 144
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/KeyList;->remove(I)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationItemKey;

    return-object p0
.end method

.method public remove(Lcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 0

    .line 140
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/KeyList;->remove(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationItemKey;

    return-object p0
.end method

.method public remove(Ljava/lang/String;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 1

    .line 62
    new-instance v0, Lcom/reandroid/dex/key/AnnotationItemKey$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/AnnotationItemKey;->removeIf(Ljava/util/function/Predicate;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic remove(I)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 35
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->remove(I)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic remove(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 35
    check-cast p1, Lcom/reandroid/dex/key/AnnotationElementKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->remove(Lcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public removeIf(Ljava/util/function/Predicate;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/AnnotationElementKey;",
            ">;)",
            "Lcom/reandroid/dex/key/AnnotationItemKey;"
        }
    .end annotation

    .line 148
    invoke-super {p0, p1}, Lcom/reandroid/dex/key/KeyList;->removeIf(Ljava/util/function/Predicate;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationItemKey;

    return-object p0
.end method

.method public bridge synthetic removeIf(Ljava/util/function/Predicate;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 35
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->removeIf(Ljava/util/function/Predicate;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public rename(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 1

    .line 66
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->get(Ljava/lang/String;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object p1

    if-nez p1, :cond_0

    return-object p0

    .line 70
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 71
    invoke-virtual {p1, p2}, Lcom/reandroid/dex/key/AnnotationElementKey;->changeName(Ljava/lang/String;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object p1

    .line 72
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->set(ILcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->sorted()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 2

    .line 197
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 198
    check-cast p2, Lcom/reandroid/dex/key/AnnotationItemKey;

    return-object p2

    .line 201
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/MethodKey;

    if-eqz v0, :cond_1

    .line 202
    move-object v0, p1

    check-cast v0, Lcom/reandroid/dex/key/MethodKey;

    move-object v1, p2

    check-cast v1, Lcom/reandroid/dex/key/MethodKey;

    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/key/AnnotationItemKey;->replaceMethodKeys(Lcom/reandroid/dex/key/MethodKey;Lcom/reandroid/dex/key/MethodKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    goto :goto_0

    .line 203
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 204
    move-object v0, p2

    check-cast v0, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/key/AnnotationItemKey;->changeType(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    .line 206
    :cond_2
    :goto_0
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/AnnotationItemKey;->replaceElements(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationItemKey;

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 35
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/AnnotationItemKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 35
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/AnnotationItemKey;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public set(ILcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 0

    .line 152
    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/key/KeyList;->set(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationItemKey;

    return-object p0
.end method

.method public bridge synthetic set(ILcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 35
    check-cast p2, Lcom/reandroid/dex/key/AnnotationElementKey;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/AnnotationItemKey;->set(ILcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public setValue(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 1

    .line 76
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->getOrCreate(Ljava/lang/String;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    .line 77
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->get(Ljava/lang/String;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object p1

    .line 78
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 79
    invoke-virtual {p1, p2}, Lcom/reandroid/dex/key/AnnotationElementKey;->changeValue(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object p1

    .line 80
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/key/AnnotationItemKey;->set(ILcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method

.method public sorted()Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 0

    .line 156
    invoke-super {p0}, Lcom/reandroid/dex/key/KeyList;->sorted()Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/AnnotationItemKey;

    return-object p0
.end method

.method public bridge synthetic sorted()Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 35
    invoke-virtual {p0}, Lcom/reandroid/dex/key/AnnotationItemKey;->sorted()Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p0

    return-object p0
.end method
