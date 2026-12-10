.class public Lcom/reandroid/dex/smali/SmaliDirective;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliFormat;


# static fields
.field public static final ANNOTATION:Lcom/reandroid/dex/smali/SmaliDirective;

.field public static final ARRAY_DATA:Lcom/reandroid/dex/smali/SmaliDirective;

.field public static final CATCH:Lcom/reandroid/dex/smali/SmaliDirective;

.field public static final CATCH_ALL:Lcom/reandroid/dex/smali/SmaliDirective;

.field public static final CLASS:Lcom/reandroid/dex/smali/SmaliDirective;

.field private static final END_BYTES:[B

.field public static final END_LOCAL:Lcom/reandroid/dex/smali/SmaliDirective;

.field public static final ENUM:Lcom/reandroid/dex/smali/SmaliDirective;

.field public static final EPILOGUE:Lcom/reandroid/dex/smali/SmaliDirective;

.field public static final FIELD:Lcom/reandroid/dex/smali/SmaliDirective;

.field public static final IMPLEMENTS:Lcom/reandroid/dex/smali/SmaliDirective;

.field public static final LINE:Lcom/reandroid/dex/smali/SmaliDirective;

.field public static final LOCAL:Lcom/reandroid/dex/smali/SmaliDirective;

.field public static final LOCALS:Lcom/reandroid/dex/smali/SmaliDirective;

.field public static final METHOD:Lcom/reandroid/dex/smali/SmaliDirective;

.field public static final PACKED_SWITCH:Lcom/reandroid/dex/smali/SmaliDirective;

.field public static final PARAM:Lcom/reandroid/dex/smali/SmaliDirective;

.field public static final PROLOGUE:Lcom/reandroid/dex/smali/SmaliDirective;

.field public static final REGISTERS:Lcom/reandroid/dex/smali/SmaliDirective;

.field public static final RESTART_LOCAL:Lcom/reandroid/dex/smali/SmaliDirective;

.field public static final SET_SOURCE_FILE:Lcom/reandroid/dex/smali/SmaliDirective;

.field public static final SOURCE:Lcom/reandroid/dex/smali/SmaliDirective;

.field public static final SPARSE_SWITCH:Lcom/reandroid/dex/smali/SmaliDirective;

.field public static final SUB_ANNOTATION:Lcom/reandroid/dex/smali/SmaliDirective;

.field public static final SUPER:Lcom/reandroid/dex/smali/SmaliDirective;

.field private static final VALUES:[Lcom/reandroid/dex/smali/SmaliDirective;


# instance fields
.field private final methodCode:Z

.field private final name:Ljava/lang/String;

.field private final nameBytes:[B


# direct methods
.method static constructor <clinit>()V
    .locals 26

    const/4 v0, 0x4

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->END_BYTES:[B

    new-instance v1, Lcom/reandroid/dex/smali/SmaliDirective;

    const-string v0, "class"

    invoke-direct {v1, v0}, Lcom/reandroid/dex/smali/SmaliDirective;-><init>(Ljava/lang/String;)V

    sput-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->CLASS:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v2, Lcom/reandroid/dex/smali/SmaliDirective;

    const-string v0, "super"

    invoke-direct {v2, v0}, Lcom/reandroid/dex/smali/SmaliDirective;-><init>(Ljava/lang/String;)V

    sput-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->SUPER:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v3, Lcom/reandroid/dex/smali/SmaliDirective;

    const-string v0, "source"

    invoke-direct {v3, v0}, Lcom/reandroid/dex/smali/SmaliDirective;-><init>(Ljava/lang/String;)V

    sput-object v3, Lcom/reandroid/dex/smali/SmaliDirective;->SOURCE:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v4, Lcom/reandroid/dex/smali/SmaliDirective;

    const-string v0, "implements"

    invoke-direct {v4, v0}, Lcom/reandroid/dex/smali/SmaliDirective;-><init>(Ljava/lang/String;)V

    sput-object v4, Lcom/reandroid/dex/smali/SmaliDirective;->IMPLEMENTS:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v5, Lcom/reandroid/dex/smali/SmaliDirective;

    const-string v0, "annotation"

    invoke-direct {v5, v0}, Lcom/reandroid/dex/smali/SmaliDirective;-><init>(Ljava/lang/String;)V

    sput-object v5, Lcom/reandroid/dex/smali/SmaliDirective;->ANNOTATION:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v6, Lcom/reandroid/dex/smali/SmaliDirective;

    const-string v0, "subannotation"

    invoke-direct {v6, v0}, Lcom/reandroid/dex/smali/SmaliDirective;-><init>(Ljava/lang/String;)V

    sput-object v6, Lcom/reandroid/dex/smali/SmaliDirective;->SUB_ANNOTATION:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v7, Lcom/reandroid/dex/smali/SmaliDirective;

    const-string v0, "field"

    invoke-direct {v7, v0}, Lcom/reandroid/dex/smali/SmaliDirective;-><init>(Ljava/lang/String;)V

    sput-object v7, Lcom/reandroid/dex/smali/SmaliDirective;->FIELD:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v8, Lcom/reandroid/dex/smali/SmaliDirective;

    const-string v0, "method"

    invoke-direct {v8, v0}, Lcom/reandroid/dex/smali/SmaliDirective;-><init>(Ljava/lang/String;)V

    sput-object v8, Lcom/reandroid/dex/smali/SmaliDirective;->METHOD:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v9, Lcom/reandroid/dex/smali/SmaliDirective;

    const-string v0, "enum"

    invoke-direct {v9, v0}, Lcom/reandroid/dex/smali/SmaliDirective;-><init>(Ljava/lang/String;)V

    sput-object v9, Lcom/reandroid/dex/smali/SmaliDirective;->ENUM:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v10, Lcom/reandroid/dex/smali/SmaliDirective;

    const-string v0, "locals"

    invoke-direct {v10, v0}, Lcom/reandroid/dex/smali/SmaliDirective;-><init>(Ljava/lang/String;)V

    sput-object v10, Lcom/reandroid/dex/smali/SmaliDirective;->LOCALS:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v0, Lcom/reandroid/dex/smali/SmaliDirective;

    const-string v11, "registers"

    invoke-direct {v0, v11}, Lcom/reandroid/dex/smali/SmaliDirective;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->REGISTERS:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v12, Lcom/reandroid/dex/smali/SmaliDirective;

    const-string v11, "catch"

    const/4 v13, 0x1

    invoke-direct {v12, v11, v13}, Lcom/reandroid/dex/smali/SmaliDirective;-><init>(Ljava/lang/String;Z)V

    sput-object v12, Lcom/reandroid/dex/smali/SmaliDirective;->CATCH:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v11, Lcom/reandroid/dex/smali/SmaliDirective;

    const-string v14, "catchall"

    invoke-direct {v11, v14, v13}, Lcom/reandroid/dex/smali/SmaliDirective;-><init>(Ljava/lang/String;Z)V

    sput-object v11, Lcom/reandroid/dex/smali/SmaliDirective;->CATCH_ALL:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v14, Lcom/reandroid/dex/smali/SmaliDirective;

    const-string v15, "array-data"

    invoke-direct {v14, v15, v13}, Lcom/reandroid/dex/smali/SmaliDirective;-><init>(Ljava/lang/String;Z)V

    sput-object v14, Lcom/reandroid/dex/smali/SmaliDirective;->ARRAY_DATA:Lcom/reandroid/dex/smali/SmaliDirective;

    move-object v15, v14

    new-instance v14, Lcom/reandroid/dex/smali/SmaliDirective;

    move-object/from16 v24, v0

    const-string v0, "packed-switch"

    invoke-direct {v14, v0, v13}, Lcom/reandroid/dex/smali/SmaliDirective;-><init>(Ljava/lang/String;Z)V

    sput-object v14, Lcom/reandroid/dex/smali/SmaliDirective;->PACKED_SWITCH:Lcom/reandroid/dex/smali/SmaliDirective;

    move-object v0, v15

    new-instance v15, Lcom/reandroid/dex/smali/SmaliDirective;

    move-object/from16 v16, v0

    const-string v0, "sparse-switch"

    invoke-direct {v15, v0, v13}, Lcom/reandroid/dex/smali/SmaliDirective;-><init>(Ljava/lang/String;Z)V

    sput-object v15, Lcom/reandroid/dex/smali/SmaliDirective;->SPARSE_SWITCH:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v0, Lcom/reandroid/dex/smali/SmaliDirective;

    move-object/from16 v17, v1

    const-string v1, "line"

    invoke-direct {v0, v1, v13}, Lcom/reandroid/dex/smali/SmaliDirective;-><init>(Ljava/lang/String;Z)V

    sput-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->LINE:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v1, Lcom/reandroid/dex/smali/SmaliDirective;

    move-object/from16 v18, v0

    const-string v0, "restart local"

    invoke-direct {v1, v0, v13}, Lcom/reandroid/dex/smali/SmaliDirective;-><init>(Ljava/lang/String;Z)V

    sput-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->RESTART_LOCAL:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v0, Lcom/reandroid/dex/smali/SmaliDirective;

    move-object/from16 v19, v1

    const-string v1, "prologue"

    invoke-direct {v0, v1, v13}, Lcom/reandroid/dex/smali/SmaliDirective;-><init>(Ljava/lang/String;Z)V

    sput-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->PROLOGUE:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v1, Lcom/reandroid/dex/smali/SmaliDirective;

    move-object/from16 v20, v0

    const-string v0, "param"

    invoke-direct {v1, v0, v13}, Lcom/reandroid/dex/smali/SmaliDirective;-><init>(Ljava/lang/String;Z)V

    sput-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->PARAM:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v0, Lcom/reandroid/dex/smali/SmaliDirective;

    move-object/from16 v21, v1

    const-string v1, "end local"

    invoke-direct {v0, v1, v13}, Lcom/reandroid/dex/smali/SmaliDirective;-><init>(Ljava/lang/String;Z)V

    sput-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->END_LOCAL:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v1, Lcom/reandroid/dex/smali/SmaliDirective;

    move-object/from16 v22, v0

    const-string v0, "local"

    invoke-direct {v1, v0, v13}, Lcom/reandroid/dex/smali/SmaliDirective;-><init>(Ljava/lang/String;Z)V

    sput-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->LOCAL:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v0, Lcom/reandroid/dex/smali/SmaliDirective;

    move-object/from16 v23, v1

    const-string v1, "epilogue"

    invoke-direct {v0, v1, v13}, Lcom/reandroid/dex/smali/SmaliDirective;-><init>(Ljava/lang/String;Z)V

    sput-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->EPILOGUE:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v1, Lcom/reandroid/dex/smali/SmaliDirective;

    move-object/from16 v25, v0

    const-string v0, "set source file"

    invoke-direct {v1, v0, v13}, Lcom/reandroid/dex/smali/SmaliDirective;-><init>(Ljava/lang/String;Z)V

    sput-object v1, Lcom/reandroid/dex/smali/SmaliDirective;->SET_SOURCE_FILE:Lcom/reandroid/dex/smali/SmaliDirective;

    move-object/from16 v13, v19

    move-object/from16 v19, v1

    move-object/from16 v1, v17

    move-object/from16 v17, v13

    move-object/from16 v13, v16

    move-object/from16 v16, v18

    move-object/from16 v18, v25

    filled-new-array/range {v1 .. v24}, [Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->VALUES:[Lcom/reandroid/dex/smali/SmaliDirective;

    return-void

    :array_0
    .array-data 1
        0x2et
        0x65t
        0x6et
        0x64t
    .end array-data
.end method

.method constructor <init>(Ljava/lang/String;)V
    .locals 2

    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->getASCII(Ljava/lang/String;)[B

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lcom/reandroid/dex/smali/SmaliDirective;-><init>(Ljava/lang/String;[BZ)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Z)V
    .locals 1

    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->getASCII(Ljava/lang/String;)[B

    move-result-object v0

    invoke-direct {p0, p1, v0, p2}, Lcom/reandroid/dex/smali/SmaliDirective;-><init>(Ljava/lang/String;[BZ)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;[BZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/smali/SmaliDirective;->name:Ljava/lang/String;

    iput-object p2, p0, Lcom/reandroid/dex/smali/SmaliDirective;->nameBytes:[B

    iput-boolean p3, p0, Lcom/reandroid/dex/smali/SmaliDirective;->methodCode:Z

    return-void
.end method

.method private static directiveOf(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 5

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->VALUES:[Lcom/reandroid/dex/smali/SmaliDirective;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3, p0}, Lcom/reandroid/dex/smali/SmaliDirective;->readMatches(Lcom/reandroid/dex/smali/SmaliReader;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parse(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 1

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;Z)Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Lcom/reandroid/dex/smali/SmaliReader;Z)Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v1

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->finished()Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v0

    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->get()B

    move-result v2

    const/16 v3, 0x2e

    if-eq v2, v3, :cond_2

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    return-object v0

    :cond_2
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->END_BYTES:[B

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->startsWith([B)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_5

    invoke-virtual {p0, v3}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->END_LOCAL:Lcom/reandroid/dex/smali/SmaliDirective;

    invoke-virtual {v2, p0}, Lcom/reandroid/dex/smali/SmaliDirective;->readMatches(Lcom/reandroid/dex/smali/SmaliReader;)Z

    move-result v4

    if-eqz v4, :cond_4

    if-nez p1, :cond_3

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    :cond_3
    return-object v2

    :cond_4
    array-length v0, v0

    sub-int/2addr v0, v3

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    goto :goto_0

    :cond_5
    invoke-virtual {p0, v3}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    :goto_0
    invoke-static {p0}, Lcom/reandroid/dex/smali/SmaliDirective;->directiveOf(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    if-nez p1, :cond_6

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    :cond_6
    return-object v0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliDirective;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    const/16 p0, 0x20

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public appendEnd(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliWriter;->newLine()V

    const-string v0, ".end "

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliDirective;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/SmaliDirective;->name:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/SmaliDirective;->name:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    return p0
.end method

.method public is(Lcom/reandroid/dex/smali/SmaliDirective;)Z
    .locals 0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isEnd(Lcom/reandroid/dex/smali/SmaliReader;)Z
    .locals 2

    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->END_BYTES:[B

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->startsWith([B)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-static {p1, v1}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;Z)Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p1

    if-ne p1, p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method

.method public isMethodCode()Z
    .locals 0

    iget-boolean p0, p0, Lcom/reandroid/dex/smali/SmaliDirective;->methodCode:Z

    return p0
.end method

.method readMatches(Lcom/reandroid/dex/smali/SmaliReader;)Z
    .locals 0

    iget-object p0, p0, Lcom/reandroid/dex/smali/SmaliDirective;->nameBytes:[B

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliReader;->startsWithSqueezeSpaces([B)I

    move-result p0

    if-lez p0, :cond_0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public skipEnd(Lcom/reandroid/dex/smali/SmaliReader;)Z
    .locals 4

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->END_BYTES:[B

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->startsWith([B)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    const/4 v2, 0x1

    invoke-static {p1, v2}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;Z)Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v3

    if-ne v3, p0, :cond_1

    return v2

    :cond_1
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliDirective;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString(Z)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, ".end "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliDirective;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "."

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliDirective;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
