.class public final enum Lcom/reandroid/arsc/chunk/ChunkType;
.super Ljava/lang/Enum;
.source "ChunkType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/reandroid/arsc/chunk/ChunkType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/reandroid/arsc/chunk/ChunkType;

.field public static final enum LIBRARY:Lcom/reandroid/arsc/chunk/ChunkType;

.field public static final enum NULL:Lcom/reandroid/arsc/chunk/ChunkType;

.field public static final enum OVERLAYABLE:Lcom/reandroid/arsc/chunk/ChunkType;

.field public static final enum OVERLAYABLE_POLICY:Lcom/reandroid/arsc/chunk/ChunkType;

.field public static final enum PACKAGE:Lcom/reandroid/arsc/chunk/ChunkType;

.field public static final enum SPEC:Lcom/reandroid/arsc/chunk/ChunkType;

.field public static final enum STAGED_ALIAS:Lcom/reandroid/arsc/chunk/ChunkType;

.field public static final enum STRING:Lcom/reandroid/arsc/chunk/ChunkType;

.field public static final enum TABLE:Lcom/reandroid/arsc/chunk/ChunkType;

.field public static final enum TYPE:Lcom/reandroid/arsc/chunk/ChunkType;

.field public static final enum XML:Lcom/reandroid/arsc/chunk/ChunkType;

.field public static final enum XML_CDATA:Lcom/reandroid/arsc/chunk/ChunkType;

.field public static final enum XML_END_ELEMENT:Lcom/reandroid/arsc/chunk/ChunkType;

.field public static final enum XML_END_NAMESPACE:Lcom/reandroid/arsc/chunk/ChunkType;

.field public static final enum XML_LAST_CHUNK:Lcom/reandroid/arsc/chunk/ChunkType;

.field public static final enum XML_RESOURCE_MAP:Lcom/reandroid/arsc/chunk/ChunkType;

.field public static final enum XML_START_ELEMENT:Lcom/reandroid/arsc/chunk/ChunkType;

.field public static final enum XML_START_NAMESPACE:Lcom/reandroid/arsc/chunk/ChunkType;

.field private static final table_chunk_types:[Lcom/reandroid/arsc/chunk/ChunkType;

.field private static final xml_chunk_types:[Lcom/reandroid/arsc/chunk/ChunkType;


# instance fields
.field public final ID:S


# direct methods
.method static constructor <clinit>()V
    .locals 21

    .line 21
    new-instance v1, Lcom/reandroid/arsc/chunk/ChunkType;

    const-string v0, "NULL"

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2, v2}, Lcom/reandroid/arsc/chunk/ChunkType;-><init>(Ljava/lang/String;IS)V

    sput-object v1, Lcom/reandroid/arsc/chunk/ChunkType;->NULL:Lcom/reandroid/arsc/chunk/ChunkType;

    .line 23
    new-instance v2, Lcom/reandroid/arsc/chunk/ChunkType;

    const-string v0, "STRING"

    const/4 v3, 0x1

    invoke-direct {v2, v0, v3, v3}, Lcom/reandroid/arsc/chunk/ChunkType;-><init>(Ljava/lang/String;IS)V

    sput-object v2, Lcom/reandroid/arsc/chunk/ChunkType;->STRING:Lcom/reandroid/arsc/chunk/ChunkType;

    .line 24
    new-instance v3, Lcom/reandroid/arsc/chunk/ChunkType;

    const-string v0, "TABLE"

    const/4 v4, 0x2

    invoke-direct {v3, v0, v4, v4}, Lcom/reandroid/arsc/chunk/ChunkType;-><init>(Ljava/lang/String;IS)V

    sput-object v3, Lcom/reandroid/arsc/chunk/ChunkType;->TABLE:Lcom/reandroid/arsc/chunk/ChunkType;

    .line 25
    new-instance v4, Lcom/reandroid/arsc/chunk/ChunkType;

    const-string v0, "XML"

    const/4 v5, 0x3

    invoke-direct {v4, v0, v5, v5}, Lcom/reandroid/arsc/chunk/ChunkType;-><init>(Ljava/lang/String;IS)V

    sput-object v4, Lcom/reandroid/arsc/chunk/ChunkType;->XML:Lcom/reandroid/arsc/chunk/ChunkType;

    .line 27
    new-instance v5, Lcom/reandroid/arsc/chunk/ChunkType;

    const/4 v0, 0x4

    const/16 v6, 0x100

    const-string v7, "XML_START_NAMESPACE"

    invoke-direct {v5, v7, v0, v6}, Lcom/reandroid/arsc/chunk/ChunkType;-><init>(Ljava/lang/String;IS)V

    sput-object v5, Lcom/reandroid/arsc/chunk/ChunkType;->XML_START_NAMESPACE:Lcom/reandroid/arsc/chunk/ChunkType;

    .line 28
    new-instance v6, Lcom/reandroid/arsc/chunk/ChunkType;

    const/4 v0, 0x5

    const/16 v7, 0x101

    const-string v8, "XML_END_NAMESPACE"

    invoke-direct {v6, v8, v0, v7}, Lcom/reandroid/arsc/chunk/ChunkType;-><init>(Ljava/lang/String;IS)V

    sput-object v6, Lcom/reandroid/arsc/chunk/ChunkType;->XML_END_NAMESPACE:Lcom/reandroid/arsc/chunk/ChunkType;

    .line 29
    new-instance v7, Lcom/reandroid/arsc/chunk/ChunkType;

    const/4 v0, 0x6

    const/16 v8, 0x102

    const-string v9, "XML_START_ELEMENT"

    invoke-direct {v7, v9, v0, v8}, Lcom/reandroid/arsc/chunk/ChunkType;-><init>(Ljava/lang/String;IS)V

    sput-object v7, Lcom/reandroid/arsc/chunk/ChunkType;->XML_START_ELEMENT:Lcom/reandroid/arsc/chunk/ChunkType;

    .line 30
    new-instance v8, Lcom/reandroid/arsc/chunk/ChunkType;

    const/4 v0, 0x7

    const/16 v9, 0x103

    const-string v10, "XML_END_ELEMENT"

    invoke-direct {v8, v10, v0, v9}, Lcom/reandroid/arsc/chunk/ChunkType;-><init>(Ljava/lang/String;IS)V

    sput-object v8, Lcom/reandroid/arsc/chunk/ChunkType;->XML_END_ELEMENT:Lcom/reandroid/arsc/chunk/ChunkType;

    .line 31
    new-instance v9, Lcom/reandroid/arsc/chunk/ChunkType;

    const/16 v0, 0x8

    const/16 v10, 0x104

    const-string v11, "XML_CDATA"

    invoke-direct {v9, v11, v0, v10}, Lcom/reandroid/arsc/chunk/ChunkType;-><init>(Ljava/lang/String;IS)V

    sput-object v9, Lcom/reandroid/arsc/chunk/ChunkType;->XML_CDATA:Lcom/reandroid/arsc/chunk/ChunkType;

    .line 32
    new-instance v10, Lcom/reandroid/arsc/chunk/ChunkType;

    const/16 v0, 0x9

    const/16 v11, 0x17f

    const-string v12, "XML_LAST_CHUNK"

    invoke-direct {v10, v12, v0, v11}, Lcom/reandroid/arsc/chunk/ChunkType;-><init>(Ljava/lang/String;IS)V

    sput-object v10, Lcom/reandroid/arsc/chunk/ChunkType;->XML_LAST_CHUNK:Lcom/reandroid/arsc/chunk/ChunkType;

    .line 33
    new-instance v11, Lcom/reandroid/arsc/chunk/ChunkType;

    const/16 v0, 0xa

    const/16 v12, 0x180

    const-string v13, "XML_RESOURCE_MAP"

    invoke-direct {v11, v13, v0, v12}, Lcom/reandroid/arsc/chunk/ChunkType;-><init>(Ljava/lang/String;IS)V

    sput-object v11, Lcom/reandroid/arsc/chunk/ChunkType;->XML_RESOURCE_MAP:Lcom/reandroid/arsc/chunk/ChunkType;

    .line 35
    new-instance v12, Lcom/reandroid/arsc/chunk/ChunkType;

    const/16 v0, 0xb

    const/16 v13, 0x200

    const-string v14, "PACKAGE"

    invoke-direct {v12, v14, v0, v13}, Lcom/reandroid/arsc/chunk/ChunkType;-><init>(Ljava/lang/String;IS)V

    sput-object v12, Lcom/reandroid/arsc/chunk/ChunkType;->PACKAGE:Lcom/reandroid/arsc/chunk/ChunkType;

    .line 36
    new-instance v13, Lcom/reandroid/arsc/chunk/ChunkType;

    const/16 v0, 0xc

    const/16 v14, 0x201

    const-string v15, "TYPE"

    invoke-direct {v13, v15, v0, v14}, Lcom/reandroid/arsc/chunk/ChunkType;-><init>(Ljava/lang/String;IS)V

    sput-object v13, Lcom/reandroid/arsc/chunk/ChunkType;->TYPE:Lcom/reandroid/arsc/chunk/ChunkType;

    .line 37
    new-instance v14, Lcom/reandroid/arsc/chunk/ChunkType;

    const/16 v0, 0xd

    const/16 v15, 0x202

    move-object/from16 v16, v1

    const-string v1, "SPEC"

    invoke-direct {v14, v1, v0, v15}, Lcom/reandroid/arsc/chunk/ChunkType;-><init>(Ljava/lang/String;IS)V

    sput-object v14, Lcom/reandroid/arsc/chunk/ChunkType;->SPEC:Lcom/reandroid/arsc/chunk/ChunkType;

    .line 38
    new-instance v15, Lcom/reandroid/arsc/chunk/ChunkType;

    const/16 v0, 0xe

    const/16 v1, 0x203

    move-object/from16 v17, v2

    const-string v2, "LIBRARY"

    invoke-direct {v15, v2, v0, v1}, Lcom/reandroid/arsc/chunk/ChunkType;-><init>(Ljava/lang/String;IS)V

    sput-object v15, Lcom/reandroid/arsc/chunk/ChunkType;->LIBRARY:Lcom/reandroid/arsc/chunk/ChunkType;

    .line 39
    new-instance v0, Lcom/reandroid/arsc/chunk/ChunkType;

    const/16 v1, 0xf

    const/16 v2, 0x204

    move-object/from16 v18, v3

    const-string v3, "OVERLAYABLE"

    invoke-direct {v0, v3, v1, v2}, Lcom/reandroid/arsc/chunk/ChunkType;-><init>(Ljava/lang/String;IS)V

    sput-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->OVERLAYABLE:Lcom/reandroid/arsc/chunk/ChunkType;

    .line 40
    new-instance v1, Lcom/reandroid/arsc/chunk/ChunkType;

    const/16 v2, 0x10

    const/16 v3, 0x205

    move-object/from16 v19, v0

    const-string v0, "OVERLAYABLE_POLICY"

    invoke-direct {v1, v0, v2, v3}, Lcom/reandroid/arsc/chunk/ChunkType;-><init>(Ljava/lang/String;IS)V

    sput-object v1, Lcom/reandroid/arsc/chunk/ChunkType;->OVERLAYABLE_POLICY:Lcom/reandroid/arsc/chunk/ChunkType;

    .line 41
    new-instance v0, Lcom/reandroid/arsc/chunk/ChunkType;

    const/16 v2, 0x11

    const/16 v3, 0x206

    move-object/from16 v20, v1

    const-string v1, "STAGED_ALIAS"

    invoke-direct {v0, v1, v2, v3}, Lcom/reandroid/arsc/chunk/ChunkType;-><init>(Ljava/lang/String;IS)V

    sput-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->STAGED_ALIAS:Lcom/reandroid/arsc/chunk/ChunkType;

    move-object/from16 v1, v16

    move-object/from16 v2, v17

    move-object/from16 v3, v18

    move-object/from16 v16, v19

    move-object/from16 v17, v20

    move-object/from16 v18, v0

    .line 20
    filled-new-array/range {v1 .. v18}, [Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->$VALUES:[Lcom/reandroid/arsc/chunk/ChunkType;

    .line 80
    filled-new-array {v12, v13, v14, v15}, [Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->table_chunk_types:[Lcom/reandroid/arsc/chunk/ChunkType;

    move-object v12, v11

    move-object v11, v10

    move-object v10, v9

    move-object v9, v8

    move-object v8, v7

    move-object v7, v6

    move-object v6, v5

    .line 86
    filled-new-array/range {v6 .. v12}, [Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->xml_chunk_types:[Lcom/reandroid/arsc/chunk/ChunkType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IS)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(S)V"
        }
    .end annotation

    .line 44
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 45
    iput-short p3, p0, Lcom/reandroid/arsc/chunk/ChunkType;->ID:S

    return-void
.end method

.method public static get(S)Lcom/reandroid/arsc/chunk/ChunkType;
    .locals 5

    .line 54
    invoke-static {}, Lcom/reandroid/arsc/chunk/ChunkType;->values()[Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object v0

    .line 55
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 56
    iget-short v4, v3, Lcom/reandroid/arsc/chunk/ChunkType;->ID:S

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getTable(S)Lcom/reandroid/arsc/chunk/ChunkType;
    .locals 5

    .line 64
    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->table_chunk_types:[Lcom/reandroid/arsc/chunk/ChunkType;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 65
    iget-short v4, v3, Lcom/reandroid/arsc/chunk/ChunkType;->ID:S

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getXml(S)Lcom/reandroid/arsc/chunk/ChunkType;
    .locals 5

    .line 72
    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->xml_chunk_types:[Lcom/reandroid/arsc/chunk/ChunkType;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 73
    iget-short v4, v3, Lcom/reandroid/arsc/chunk/ChunkType;->ID:S

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/ChunkType;
    .locals 1

    .line 20
    const-class v0, Lcom/reandroid/arsc/chunk/ChunkType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/reandroid/arsc/chunk/ChunkType;

    return-object p0
.end method

.method public static values()[Lcom/reandroid/arsc/chunk/ChunkType;
    .locals 1

    .line 20
    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->$VALUES:[Lcom/reandroid/arsc/chunk/ChunkType;

    invoke-virtual {v0}, [Lcom/reandroid/arsc/chunk/ChunkType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/arsc/chunk/ChunkType;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 50
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/ChunkType;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-short p0, p0, Lcom/reandroid/arsc/chunk/ChunkType;->ID:S

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHex4(S)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
