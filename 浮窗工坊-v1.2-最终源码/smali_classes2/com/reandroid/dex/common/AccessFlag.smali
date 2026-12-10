.class public Lcom/reandroid/dex/common/AccessFlag;
.super Lcom/reandroid/dex/common/Modifier;
.source "AccessFlag.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/common/AccessFlag$FlagsIterator;
    }
.end annotation


# static fields
.field public static final ABSTRACT:Lcom/reandroid/dex/common/AccessFlag;

.field public static final ANNOTATION:Lcom/reandroid/dex/common/AccessFlag;

.field public static final BRIDGE:Lcom/reandroid/dex/common/AccessFlag;

.field public static final CONSTRUCTOR:Lcom/reandroid/dex/common/AccessFlag;

.field public static final DECLARED_SYNCHRONIZED:Lcom/reandroid/dex/common/AccessFlag;

.field public static final ENUM:Lcom/reandroid/dex/common/AccessFlag;

.field public static final FINAL:Lcom/reandroid/dex/common/AccessFlag;

.field public static final INTERFACE:Lcom/reandroid/dex/common/AccessFlag;

.field public static final MANDATED:Lcom/reandroid/dex/common/AccessFlag;

.field private static final MASK:I

.field private static final METHOD_VALUES:[Lcom/reandroid/dex/common/AccessFlag;

.field public static final NATIVE:Lcom/reandroid/dex/common/AccessFlag;

.field public static final PRIVATE:Lcom/reandroid/dex/common/AccessFlag;

.field public static final PROTECTED:Lcom/reandroid/dex/common/AccessFlag;

.field public static final PUBLIC:Lcom/reandroid/dex/common/AccessFlag;

.field public static final STATIC:Lcom/reandroid/dex/common/AccessFlag;

.field public static final STRICTFP:Lcom/reandroid/dex/common/AccessFlag;

.field public static final SYNCHRONIZED:Lcom/reandroid/dex/common/AccessFlag;

.field public static final SYNTHETIC:Lcom/reandroid/dex/common/AccessFlag;

.field public static final TRANSIENT:Lcom/reandroid/dex/common/AccessFlag;

.field private static final VALUES:[Lcom/reandroid/dex/common/AccessFlag;

.field public static final VARARGS:Lcom/reandroid/dex/common/AccessFlag;

.field public static final VOLATILE:Lcom/reandroid/dex/common/AccessFlag;

.field private static final accessFlagsByName:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/reandroid/dex/common/AccessFlag;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final validForClass:Z

.field private final validForField:Z

.field private final validForMethod:Z


# direct methods
.method static constructor <clinit>()V
    .locals 24

    const/16 v0, 0x12

    .line 66
    new-array v1, v0, [Lcom/reandroid/dex/common/AccessFlag;

    .line 67
    sput-object v1, Lcom/reandroid/dex/common/AccessFlag;->VALUES:[Lcom/reandroid/dex/common/AccessFlag;

    .line 69
    new-instance v2, Lcom/reandroid/dex/common/AccessFlag;

    const/4 v6, 0x1

    const/4 v7, 0x1

    const/4 v3, 0x1

    const-string v4, "public"

    const/4 v5, 0x1

    invoke-direct/range {v2 .. v7}, Lcom/reandroid/dex/common/AccessFlag;-><init>(ILjava/lang/String;ZZZ)V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sput-object v2, Lcom/reandroid/dex/common/AccessFlag;->PUBLIC:Lcom/reandroid/dex/common/AccessFlag;

    .line 70
    new-instance v4, Lcom/reandroid/dex/common/AccessFlag;

    const/4 v8, 0x1

    const/4 v9, 0x1

    const/4 v5, 0x2

    const-string v6, "private"

    invoke-direct/range {v4 .. v9}, Lcom/reandroid/dex/common/AccessFlag;-><init>(ILjava/lang/String;ZZZ)V

    const/4 v2, 0x1

    aput-object v4, v1, v2

    sput-object v4, Lcom/reandroid/dex/common/AccessFlag;->PRIVATE:Lcom/reandroid/dex/common/AccessFlag;

    .line 71
    new-instance v5, Lcom/reandroid/dex/common/AccessFlag;

    const/4 v10, 0x1

    const/4 v6, 0x4

    const-string v7, "protected"

    invoke-direct/range {v5 .. v10}, Lcom/reandroid/dex/common/AccessFlag;-><init>(ILjava/lang/String;ZZZ)V

    const/4 v2, 0x2

    aput-object v5, v1, v2

    sput-object v5, Lcom/reandroid/dex/common/AccessFlag;->PROTECTED:Lcom/reandroid/dex/common/AccessFlag;

    .line 72
    new-instance v6, Lcom/reandroid/dex/common/AccessFlag;

    const/4 v11, 0x1

    const/16 v7, 0x8

    const-string v8, "static"

    invoke-direct/range {v6 .. v11}, Lcom/reandroid/dex/common/AccessFlag;-><init>(ILjava/lang/String;ZZZ)V

    const/4 v2, 0x3

    aput-object v6, v1, v2

    sput-object v6, Lcom/reandroid/dex/common/AccessFlag;->STATIC:Lcom/reandroid/dex/common/AccessFlag;

    .line 73
    new-instance v7, Lcom/reandroid/dex/common/AccessFlag;

    const/4 v12, 0x1

    const/16 v8, 0x10

    const-string v9, "final"

    invoke-direct/range {v7 .. v12}, Lcom/reandroid/dex/common/AccessFlag;-><init>(ILjava/lang/String;ZZZ)V

    const/4 v2, 0x4

    aput-object v7, v1, v2

    sput-object v7, Lcom/reandroid/dex/common/AccessFlag;->FINAL:Lcom/reandroid/dex/common/AccessFlag;

    .line 74
    new-instance v8, Lcom/reandroid/dex/common/AccessFlag;

    const/4 v13, 0x0

    const/16 v9, 0x20

    const-string v10, "synchronized"

    const/4 v11, 0x0

    invoke-direct/range {v8 .. v13}, Lcom/reandroid/dex/common/AccessFlag;-><init>(ILjava/lang/String;ZZZ)V

    const/4 v2, 0x5

    aput-object v8, v1, v2

    sput-object v8, Lcom/reandroid/dex/common/AccessFlag;->SYNCHRONIZED:Lcom/reandroid/dex/common/AccessFlag;

    .line 76
    new-instance v9, Lcom/reandroid/dex/common/AccessFlag;

    const/4 v14, 0x1

    const/16 v10, 0x40

    const-string v11, "volatile"

    const/4 v12, 0x0

    invoke-direct/range {v9 .. v14}, Lcom/reandroid/dex/common/AccessFlag;-><init>(ILjava/lang/String;ZZZ)V

    const/4 v2, 0x6

    aput-object v9, v1, v2

    sput-object v9, Lcom/reandroid/dex/common/AccessFlag;->VOLATILE:Lcom/reandroid/dex/common/AccessFlag;

    .line 77
    new-instance v10, Lcom/reandroid/dex/common/AccessFlag;

    const/4 v15, 0x0

    const/16 v11, 0x40

    const-string v12, "bridge"

    invoke-direct/range {v10 .. v15}, Lcom/reandroid/dex/common/AccessFlag;-><init>(ILjava/lang/String;ZZZ)V

    sput-object v10, Lcom/reandroid/dex/common/AccessFlag;->BRIDGE:Lcom/reandroid/dex/common/AccessFlag;

    .line 79
    new-instance v4, Lcom/reandroid/dex/common/AccessFlag;

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/16 v5, 0x80

    const-string v6, "transient"

    const/4 v7, 0x0

    invoke-direct/range {v4 .. v9}, Lcom/reandroid/dex/common/AccessFlag;-><init>(ILjava/lang/String;ZZZ)V

    const/4 v5, 0x7

    aput-object v4, v1, v5

    sput-object v4, Lcom/reandroid/dex/common/AccessFlag;->TRANSIENT:Lcom/reandroid/dex/common/AccessFlag;

    .line 80
    new-instance v11, Lcom/reandroid/dex/common/AccessFlag;

    const/4 v15, 0x1

    const/16 v16, 0x0

    const/16 v12, 0x80

    const-string v13, "varargs"

    const/4 v14, 0x0

    invoke-direct/range {v11 .. v16}, Lcom/reandroid/dex/common/AccessFlag;-><init>(ILjava/lang/String;ZZZ)V

    sput-object v11, Lcom/reandroid/dex/common/AccessFlag;->VARARGS:Lcom/reandroid/dex/common/AccessFlag;

    .line 82
    new-instance v12, Lcom/reandroid/dex/common/AccessFlag;

    const/16 v16, 0x1

    const/16 v17, 0x0

    const/16 v13, 0x100

    const-string v14, "native"

    const/4 v15, 0x0

    invoke-direct/range {v12 .. v17}, Lcom/reandroid/dex/common/AccessFlag;-><init>(ILjava/lang/String;ZZZ)V

    const/16 v4, 0x8

    aput-object v12, v1, v4

    sput-object v12, Lcom/reandroid/dex/common/AccessFlag;->NATIVE:Lcom/reandroid/dex/common/AccessFlag;

    .line 83
    new-instance v13, Lcom/reandroid/dex/common/AccessFlag;

    const/16 v18, 0x0

    const/16 v14, 0x200

    const-string v15, "interface"

    invoke-direct/range {v13 .. v18}, Lcom/reandroid/dex/common/AccessFlag;-><init>(ILjava/lang/String;ZZZ)V

    const/16 v4, 0x9

    aput-object v13, v1, v4

    sput-object v13, Lcom/reandroid/dex/common/AccessFlag;->INTERFACE:Lcom/reandroid/dex/common/AccessFlag;

    .line 84
    new-instance v14, Lcom/reandroid/dex/common/AccessFlag;

    const/16 v18, 0x1

    const/16 v19, 0x0

    const/16 v15, 0x400

    const-string v16, "abstract"

    const/16 v17, 0x1

    invoke-direct/range {v14 .. v19}, Lcom/reandroid/dex/common/AccessFlag;-><init>(ILjava/lang/String;ZZZ)V

    const/16 v4, 0xa

    aput-object v14, v1, v4

    sput-object v14, Lcom/reandroid/dex/common/AccessFlag;->ABSTRACT:Lcom/reandroid/dex/common/AccessFlag;

    .line 85
    new-instance v15, Lcom/reandroid/dex/common/AccessFlag;

    const/16 v19, 0x1

    const/16 v20, 0x0

    const/16 v16, 0x800

    const-string v17, "strictfp"

    const/16 v18, 0x0

    invoke-direct/range {v15 .. v20}, Lcom/reandroid/dex/common/AccessFlag;-><init>(ILjava/lang/String;ZZZ)V

    const/16 v4, 0xb

    aput-object v15, v1, v4

    sput-object v15, Lcom/reandroid/dex/common/AccessFlag;->STRICTFP:Lcom/reandroid/dex/common/AccessFlag;

    .line 86
    new-instance v16, Lcom/reandroid/dex/common/AccessFlag;

    const/16 v20, 0x1

    const/16 v21, 0x1

    const/16 v17, 0x1000

    const-string v18, "synthetic"

    invoke-direct/range {v16 .. v21}, Lcom/reandroid/dex/common/AccessFlag;-><init>(ILjava/lang/String;ZZZ)V

    const/16 v4, 0xc

    aput-object v16, v1, v4

    sput-object v16, Lcom/reandroid/dex/common/AccessFlag;->SYNTHETIC:Lcom/reandroid/dex/common/AccessFlag;

    .line 87
    new-instance v17, Lcom/reandroid/dex/common/AccessFlag;

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v18, 0x2000

    const-string v19, "annotation"

    invoke-direct/range {v17 .. v22}, Lcom/reandroid/dex/common/AccessFlag;-><init>(ILjava/lang/String;ZZZ)V

    const/16 v4, 0xd

    aput-object v17, v1, v4

    sput-object v17, Lcom/reandroid/dex/common/AccessFlag;->ANNOTATION:Lcom/reandroid/dex/common/AccessFlag;

    .line 88
    new-instance v18, Lcom/reandroid/dex/common/AccessFlag;

    const/16 v23, 0x1

    const/16 v19, 0x4000

    const-string v20, "enum"

    const/16 v21, 0x1

    invoke-direct/range {v18 .. v23}, Lcom/reandroid/dex/common/AccessFlag;-><init>(ILjava/lang/String;ZZZ)V

    const/16 v4, 0xe

    aput-object v18, v1, v4

    sput-object v18, Lcom/reandroid/dex/common/AccessFlag;->ENUM:Lcom/reandroid/dex/common/AccessFlag;

    .line 89
    new-instance v12, Lcom/reandroid/dex/common/AccessFlag;

    const/16 v16, 0x0

    const/16 v17, 0x0

    const v13, 0x8000

    const-string v14, "mandated"

    const/4 v15, 0x0

    invoke-direct/range {v12 .. v17}, Lcom/reandroid/dex/common/AccessFlag;-><init>(ILjava/lang/String;ZZZ)V

    const/16 v4, 0xf

    aput-object v12, v1, v4

    sput-object v12, Lcom/reandroid/dex/common/AccessFlag;->MANDATED:Lcom/reandroid/dex/common/AccessFlag;

    .line 90
    new-instance v13, Lcom/reandroid/dex/common/AccessFlag;

    const/16 v17, 0x1

    const/16 v18, 0x0

    const/high16 v14, 0x10000

    const-string v15, "constructor"

    invoke-direct/range {v13 .. v18}, Lcom/reandroid/dex/common/AccessFlag;-><init>(ILjava/lang/String;ZZZ)V

    const/16 v4, 0x10

    aput-object v13, v1, v4

    sput-object v13, Lcom/reandroid/dex/common/AccessFlag;->CONSTRUCTOR:Lcom/reandroid/dex/common/AccessFlag;

    .line 91
    new-instance v14, Lcom/reandroid/dex/common/AccessFlag;

    const/16 v18, 0x1

    const/16 v19, 0x0

    const/high16 v15, 0x20000

    const-string v16, "declared-synchronized"

    const/16 v17, 0x0

    invoke-direct/range {v14 .. v19}, Lcom/reandroid/dex/common/AccessFlag;-><init>(ILjava/lang/String;ZZZ)V

    const/16 v4, 0x11

    aput-object v14, v1, v4

    sput-object v14, Lcom/reandroid/dex/common/AccessFlag;->DECLARED_SYNCHRONIZED:Lcom/reandroid/dex/common/AccessFlag;

    const v4, 0x3ffff

    .line 93
    sput v4, Lcom/reandroid/dex/common/AccessFlag;->MASK:I

    .line 95
    invoke-virtual {v1}, [Lcom/reandroid/dex/common/AccessFlag;->clone()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Lcom/reandroid/dex/common/AccessFlag;

    .line 96
    aput-object v10, v4, v2

    .line 97
    aput-object v11, v4, v5

    .line 98
    sput-object v4, Lcom/reandroid/dex/common/AccessFlag;->METHOD_VALUES:[Lcom/reandroid/dex/common/AccessFlag;

    .line 100
    new-instance v2, Ljava/util/HashMap;

    const/16 v4, 0x14

    invoke-direct {v2, v4}, Ljava/util/HashMap;-><init>(I)V

    .line 101
    sput-object v2, Lcom/reandroid/dex/common/AccessFlag;->accessFlagsByName:Ljava/util/HashMap;

    :goto_0
    if-ge v3, v0, :cond_0

    .line 103
    aget-object v4, v1, v3

    .line 104
    invoke-virtual {v4}, Lcom/reandroid/dex/common/AccessFlag;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 106
    :cond_0
    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->BRIDGE:Lcom/reandroid/dex/common/AccessFlag;

    invoke-virtual {v0}, Lcom/reandroid/dex/common/AccessFlag;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->VARARGS:Lcom/reandroid/dex/common/AccessFlag;

    invoke-virtual {v0}, Lcom/reandroid/dex/common/AccessFlag;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(ILjava/lang/String;ZZZ)V
    .locals 0

    .line 116
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/common/Modifier;-><init>(ILjava/lang/String;)V

    .line 117
    iput-boolean p3, p0, Lcom/reandroid/dex/common/AccessFlag;->validForClass:Z

    .line 118
    iput-boolean p4, p0, Lcom/reandroid/dex/common/AccessFlag;->validForMethod:Z

    .line 119
    iput-boolean p5, p0, Lcom/reandroid/dex/common/AccessFlag;->validForField:Z

    return-void
.end method

.method public static append(ILjava/lang/Appendable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 187
    invoke-static {v0, p0, p1}, Lcom/reandroid/dex/common/AccessFlag;->append(ZILjava/lang/Appendable;)V

    return-void
.end method

.method public static append(ZILjava/lang/Appendable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 190
    sget v0, Lcom/reandroid/dex/common/AccessFlag;->MASK:I

    and-int/2addr p1, v0

    if-eqz p1, :cond_2

    if-eqz p0, :cond_0

    .line 196
    sget-object p0, Lcom/reandroid/dex/common/AccessFlag;->METHOD_VALUES:[Lcom/reandroid/dex/common/AccessFlag;

    goto :goto_0

    .line 198
    :cond_0
    sget-object p0, Lcom/reandroid/dex/common/AccessFlag;->VALUES:[Lcom/reandroid/dex/common/AccessFlag;

    :goto_0
    const/4 v0, 0x0

    :goto_1
    if-eqz p1, :cond_2

    and-int/lit8 v1, p1, 0x1

    if-eqz v1, :cond_1

    .line 203
    aget-object v1, p0, v0

    invoke-virtual {v1}, Lcom/reandroid/dex/common/AccessFlag;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    const/16 v1, 0x20

    .line 204
    invoke-interface {p2, v1}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    :cond_1
    ushr-int/lit8 p1, p1, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public static combineAccessFlags(Ljava/util/Iterator;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/common/Modifier;",
            ">;)I"
        }
    .end annotation

    const/4 v0, 0x0

    .line 245
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 246
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/common/Modifier;

    .line 247
    instance-of v2, v1, Lcom/reandroid/dex/common/AccessFlag;

    if-eqz v2, :cond_0

    .line 248
    invoke-virtual {v1}, Lcom/reandroid/dex/common/Modifier;->getValue()I

    move-result v1

    or-int/2addr v0, v1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static getValues()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/common/AccessFlag;",
            ">;"
        }
    .end annotation

    .line 164
    new-instance v0, Lcom/reandroid/utils/collection/ArrayIterator;

    sget-object v1, Lcom/reandroid/dex/common/AccessFlag;->VALUES:[Lcom/reandroid/dex/common/AccessFlag;

    invoke-direct {v0, v1}, Lcom/reandroid/utils/collection/ArrayIterator;-><init>([Ljava/lang/Object;)V

    return-object v0
.end method

.method public static getValues(Ljava/util/function/Predicate;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/common/AccessFlag;",
            ">;)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/common/AccessFlag;",
            ">;"
        }
    .end annotation

    .line 167
    new-instance v0, Lcom/reandroid/utils/collection/ArrayIterator;

    sget-object v1, Lcom/reandroid/dex/common/AccessFlag;->VALUES:[Lcom/reandroid/dex/common/AccessFlag;

    invoke-direct {v0, v1, p0}, Lcom/reandroid/utils/collection/ArrayIterator;-><init>([Ljava/lang/Object;Ljava/util/function/Predicate;)V

    return-object v0
.end method

.method public static parse(Lcom/reandroid/dex/smali/SmaliReader;)[Lcom/reandroid/dex/common/AccessFlag;
    .locals 3

    const/4 v0, 0x0

    move-object v1, v0

    .line 213
    :goto_0
    invoke-static {p0}, Lcom/reandroid/dex/common/AccessFlag;->parseNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/common/AccessFlag;

    move-result-object v2

    if-eqz v2, :cond_1

    if-nez v1, :cond_0

    .line 215
    new-instance v1, Lcom/reandroid/utils/collection/ArrayCollection;

    invoke-direct {v1}, Lcom/reandroid/utils/collection/ArrayCollection;-><init>()V

    .line 217
    :cond_0
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    if-nez v1, :cond_2

    return-object v0

    .line 222
    :cond_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_3

    return-object v0

    .line 226
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    .line 227
    new-array p0, v2, [Lcom/reandroid/dex/common/AccessFlag;

    invoke-interface {v1, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/reandroid/dex/common/AccessFlag;

    return-object p0
.end method

.method private static parseNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/common/AccessFlag;
    .locals 3

    .line 230
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    const/16 v0, 0x20

    .line 231
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->indexOf(C)I

    move-result v0

    if-gez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 235
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v1

    .line 236
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v2

    sub-int/2addr v0, v2

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->readString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/dex/common/AccessFlag;->valueOf(Ljava/lang/String;)Lcom/reandroid/dex/common/AccessFlag;

    move-result-object v0

    if-nez v0, :cond_1

    .line 238
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    :cond_1
    return-object v0
.end method

.method public static toString(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 170
    invoke-static {v0, p0}, Lcom/reandroid/dex/common/AccessFlag;->toString(ZI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toString(ZI)Ljava/lang/String;
    .locals 1

    .line 173
    sget v0, Lcom/reandroid/dex/common/AccessFlag;->MASK:I

    and-int/2addr p1, v0

    if-nez p1, :cond_0

    .line 175
    sget-object p0, Lcom/reandroid/utils/StringsUtil;->EMPTY:Ljava/lang/String;

    return-object p0

    .line 177
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 179
    :try_start_0
    invoke-static {p0, p1, v0}, Lcom/reandroid/dex/common/AccessFlag;->append(ZILjava/lang/Appendable;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 181
    const-string p1, " # Unexpected AccessFlags.append: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 182
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 184
    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/dex/common/AccessFlag;
    .locals 1

    .line 161
    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->accessFlagsByName:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/common/AccessFlag;

    return-object p0
.end method

.method public static valuesOf(I)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/common/AccessFlag;",
            ">;"
        }
    .end annotation

    .line 141
    sget v0, Lcom/reandroid/dex/common/AccessFlag;->MASK:I

    and-int/2addr p0, v0

    if-nez p0, :cond_0

    .line 143
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    .line 145
    :cond_0
    new-instance v0, Lcom/reandroid/dex/common/AccessFlag$FlagsIterator;

    sget-object v1, Lcom/reandroid/dex/common/AccessFlag;->VALUES:[Lcom/reandroid/dex/common/AccessFlag;

    invoke-direct {v0, v1, p0}, Lcom/reandroid/dex/common/AccessFlag$FlagsIterator;-><init>([Lcom/reandroid/dex/common/AccessFlag;I)V

    return-object v0
.end method

.method public static valuesOf(Ljava/lang/annotation/ElementType;I)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/annotation/ElementType;",
            "I)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/common/AccessFlag;",
            ">;"
        }
    .end annotation

    .line 138
    sget-object v0, Ljava/lang/annotation/ElementType;->METHOD:Ljava/lang/annotation/ElementType;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0, p1}, Lcom/reandroid/dex/common/AccessFlag;->valuesOf(ZI)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public static valuesOf(ZI)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZI)",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/common/AccessFlag;",
            ">;"
        }
    .end annotation

    .line 148
    sget v0, Lcom/reandroid/dex/common/AccessFlag;->MASK:I

    and-int/2addr p1, v0

    if-nez p1, :cond_0

    .line 150
    invoke-static {}, Lcom/reandroid/utils/collection/EmptyIterator;->of()Lcom/reandroid/utils/collection/EmptyIterator;

    move-result-object p0

    return-object p0

    :cond_0
    if-eqz p0, :cond_1

    .line 154
    sget-object p0, Lcom/reandroid/dex/common/AccessFlag;->METHOD_VALUES:[Lcom/reandroid/dex/common/AccessFlag;

    goto :goto_0

    .line 156
    :cond_1
    sget-object p0, Lcom/reandroid/dex/common/AccessFlag;->VALUES:[Lcom/reandroid/dex/common/AccessFlag;

    .line 158
    :goto_0
    new-instance v0, Lcom/reandroid/dex/common/AccessFlag$FlagsIterator;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/common/AccessFlag$FlagsIterator;-><init>([Lcom/reandroid/dex/common/AccessFlag;I)V

    return-object v0
.end method


# virtual methods
.method public isSet(I)Z
    .locals 0

    .line 134
    invoke-virtual {p0}, Lcom/reandroid/dex/common/AccessFlag;->getValue()I

    move-result p0

    and-int/2addr p0, p1

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isValidForClass()Z
    .locals 0

    .line 123
    iget-boolean p0, p0, Lcom/reandroid/dex/common/AccessFlag;->validForClass:Z

    return p0
.end method

.method public isValidForField()Z
    .locals 0

    .line 126
    iget-boolean p0, p0, Lcom/reandroid/dex/common/AccessFlag;->validForField:Z

    return p0
.end method

.method public isValidForMethod()Z
    .locals 0

    .line 129
    iget-boolean p0, p0, Lcom/reandroid/dex/common/AccessFlag;->validForMethod:Z

    return p0
.end method
