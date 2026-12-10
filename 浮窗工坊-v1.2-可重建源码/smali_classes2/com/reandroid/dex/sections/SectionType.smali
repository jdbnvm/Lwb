.class public abstract Lcom/reandroid/dex/sections/SectionType;
.super Ljava/lang/Object;
.source "SectionType.java"

# interfaces
.implements Lcom/reandroid/arsc/base/Creator;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/dex/sections/SectionType$OrderBasedComparator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/common/SectionItem;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/reandroid/arsc/base/Creator<",
        "TT;>;"
    }
.end annotation


# static fields
.field public static final ANNOTATION_DIRECTORY:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/data/AnnotationsDirectory;",
            ">;"
        }
    .end annotation
.end field

.field public static final ANNOTATION_GROUP:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/data/AnnotationGroup;",
            ">;"
        }
    .end annotation
.end field

.field public static final ANNOTATION_ITEM:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/data/AnnotationItem;",
            ">;"
        }
    .end annotation
.end field

.field public static final ANNOTATION_SET:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/data/AnnotationSet;",
            ">;"
        }
    .end annotation
.end field

.field public static final CALL_SITE_ID:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/id/CallSiteId;",
            ">;"
        }
    .end annotation
.end field

.field public static final CLASS_DATA:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/data/ClassData;",
            ">;"
        }
    .end annotation
.end field

.field public static final CLASS_ID:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/id/ClassId;",
            ">;"
        }
    .end annotation
.end field

.field public static final CODE:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/data/CodeItem;",
            ">;"
        }
    .end annotation
.end field

.field private static final DATA_REMOVE_ORDER:[Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;"
        }
    .end annotation
.end field

.field public static final DEBUG_INFO:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/data/DebugInfo;",
            ">;"
        }
    .end annotation
.end field

.field private static final DEX_LIB2_ORDER:[Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;"
        }
    .end annotation
.end field

.field public static final ENCODED_ARRAY:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/data/EncodedArray;",
            ">;"
        }
    .end annotation
.end field

.field public static final FIELD_ID:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/id/FieldId;",
            ">;"
        }
    .end annotation
.end field

.field public static final HEADER:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/header/DexHeader;",
            ">;"
        }
    .end annotation
.end field

.field public static final HIDDEN_API:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/data/HiddenApiRestrictions;",
            ">;"
        }
    .end annotation
.end field

.field public static final MAP_LIST:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/sections/MapList;",
            ">;"
        }
    .end annotation
.end field

.field public static final METHOD_HANDLE:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/id/MethodHandleId;",
            ">;"
        }
    .end annotation
.end field

.field public static final METHOD_ID:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/id/MethodId;",
            ">;"
        }
    .end annotation
.end field

.field public static final PROTO_ID:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/id/ProtoId;",
            ">;"
        }
    .end annotation
.end field

.field private static final R8_ORDER:[Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;"
        }
    .end annotation
.end field

.field private static final READ_ORDER:[Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;"
        }
    .end annotation
.end field

.field private static final SORT_SECTIONS_ORDER:[Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;"
        }
    .end annotation
.end field

.field public static final STRING_DATA:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/data/StringData;",
            ">;"
        }
    .end annotation
.end field

.field public static final STRING_ID:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/id/StringId;",
            ">;"
        }
    .end annotation
.end field

.field public static final TYPE_ID:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/id/TypeId;",
            ">;"
        }
    .end annotation
.end field

.field public static final TYPE_LIST:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/data/TypeList;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final name:Ljava/lang/String;

.field private final type:I


# direct methods
.method static constructor <clinit>()V
    .locals 44

    .line 103
    new-instance v0, Lcom/reandroid/dex/sections/SectionType$1;

    const-string v1, "HEADER"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/sections/SectionType$1;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/reandroid/dex/sections/SectionType;->HEADER:Lcom/reandroid/dex/sections/SectionType;

    .line 128
    new-instance v1, Lcom/reandroid/dex/sections/SectionType$2;

    const-string v3, "MAP_LIST"

    const/16 v4, 0x1000

    invoke-direct {v1, v3, v4}, Lcom/reandroid/dex/sections/SectionType$2;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/reandroid/dex/sections/SectionType;->MAP_LIST:Lcom/reandroid/dex/sections/SectionType;

    .line 152
    new-instance v3, Lcom/reandroid/dex/sections/SectionType$3;

    const-string v4, "STRING_ID"

    const/4 v5, 0x1

    invoke-direct {v3, v4, v5}, Lcom/reandroid/dex/sections/SectionType$3;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    .line 180
    new-instance v4, Lcom/reandroid/dex/sections/SectionType$4;

    const-string v6, "STRING_DATA"

    const/16 v7, 0x2002

    invoke-direct {v4, v6, v7}, Lcom/reandroid/dex/sections/SectionType$4;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/reandroid/dex/sections/SectionType;->STRING_DATA:Lcom/reandroid/dex/sections/SectionType;

    .line 202
    new-instance v6, Lcom/reandroid/dex/sections/SectionType$5;

    const-string v7, "TYPE_ID"

    const/4 v8, 0x2

    invoke-direct {v6, v7, v8}, Lcom/reandroid/dex/sections/SectionType$5;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    .line 221
    new-instance v7, Lcom/reandroid/dex/sections/SectionType$6;

    const-string v9, "TYPE_LIST"

    const/16 v10, 0x1001

    invoke-direct {v7, v9, v10}, Lcom/reandroid/dex/sections/SectionType$6;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/reandroid/dex/sections/SectionType;->TYPE_LIST:Lcom/reandroid/dex/sections/SectionType;

    .line 242
    new-instance v9, Lcom/reandroid/dex/sections/SectionType$7;

    const-string v10, "PROTO_ID"

    const/4 v11, 0x3

    invoke-direct {v9, v10, v11}, Lcom/reandroid/dex/sections/SectionType$7;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/reandroid/dex/sections/SectionType;->PROTO_ID:Lcom/reandroid/dex/sections/SectionType;

    .line 262
    new-instance v10, Lcom/reandroid/dex/sections/SectionType$8;

    const-string v12, "FIELD_ID"

    const/4 v13, 0x4

    invoke-direct {v10, v12, v13}, Lcom/reandroid/dex/sections/SectionType$8;-><init>(Ljava/lang/String;I)V

    sput-object v10, Lcom/reandroid/dex/sections/SectionType;->FIELD_ID:Lcom/reandroid/dex/sections/SectionType;

    .line 283
    new-instance v12, Lcom/reandroid/dex/sections/SectionType$9;

    const-string v14, "METHOD_ID"

    const/4 v15, 0x5

    invoke-direct {v12, v14, v15}, Lcom/reandroid/dex/sections/SectionType$9;-><init>(Ljava/lang/String;I)V

    sput-object v12, Lcom/reandroid/dex/sections/SectionType;->METHOD_ID:Lcom/reandroid/dex/sections/SectionType;

    .line 303
    new-instance v14, Lcom/reandroid/dex/sections/SectionType$10;

    move/from16 v16, v2

    const-string v2, "ANNOTATION_ITEM"

    move/from16 v17, v5

    const/16 v5, 0x2004

    invoke-direct {v14, v2, v5}, Lcom/reandroid/dex/sections/SectionType$10;-><init>(Ljava/lang/String;I)V

    sput-object v14, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_ITEM:Lcom/reandroid/dex/sections/SectionType;

    .line 320
    new-instance v2, Lcom/reandroid/dex/sections/SectionType$11;

    const-string v5, "ANNOTATION_SET"

    move/from16 v18, v8

    const/16 v8, 0x1003

    invoke-direct {v2, v5, v8}, Lcom/reandroid/dex/sections/SectionType$11;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_SET:Lcom/reandroid/dex/sections/SectionType;

    .line 341
    new-instance v5, Lcom/reandroid/dex/sections/SectionType$12;

    const-string v8, "ANNOTATION_GROUP"

    move/from16 v19, v11

    const/16 v11, 0x1002

    invoke-direct {v5, v8, v11}, Lcom/reandroid/dex/sections/SectionType$12;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_GROUP:Lcom/reandroid/dex/sections/SectionType;

    .line 363
    new-instance v8, Lcom/reandroid/dex/sections/SectionType$13;

    const-string v11, "ANNOTATIONS_DIRECTORY"

    move/from16 v20, v13

    const/16 v13, 0x2006

    invoke-direct {v8, v11, v13}, Lcom/reandroid/dex/sections/SectionType$13;-><init>(Ljava/lang/String;I)V

    sput-object v8, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_DIRECTORY:Lcom/reandroid/dex/sections/SectionType;

    .line 383
    new-instance v11, Lcom/reandroid/dex/sections/SectionType$14;

    const-string v13, "CALL_SITE_ID"

    move/from16 v21, v15

    const/4 v15, 0x7

    invoke-direct {v11, v13, v15}, Lcom/reandroid/dex/sections/SectionType$14;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/reandroid/dex/sections/SectionType;->CALL_SITE_ID:Lcom/reandroid/dex/sections/SectionType;

    .line 404
    new-instance v13, Lcom/reandroid/dex/sections/SectionType$15;

    move/from16 v22, v15

    const-string v15, "METHOD_HANDLE"

    move-object/from16 v23, v0

    const/16 v0, 0x8

    invoke-direct {v13, v15, v0}, Lcom/reandroid/dex/sections/SectionType$15;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lcom/reandroid/dex/sections/SectionType;->METHOD_HANDLE:Lcom/reandroid/dex/sections/SectionType;

    .line 424
    new-instance v15, Lcom/reandroid/dex/sections/SectionType$16;

    move/from16 v24, v0

    const-string v0, "DEBUG_INFO"

    move-object/from16 v25, v1

    const/16 v1, 0x2003

    invoke-direct {v15, v0, v1}, Lcom/reandroid/dex/sections/SectionType$16;-><init>(Ljava/lang/String;I)V

    sput-object v15, Lcom/reandroid/dex/sections/SectionType;->DEBUG_INFO:Lcom/reandroid/dex/sections/SectionType;

    .line 440
    new-instance v0, Lcom/reandroid/dex/sections/SectionType$17;

    const-string v1, "CODE"

    move-object/from16 v26, v2

    const/16 v2, 0x2001

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/sections/SectionType$17;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/reandroid/dex/sections/SectionType;->CODE:Lcom/reandroid/dex/sections/SectionType;

    .line 462
    new-instance v1, Lcom/reandroid/dex/sections/SectionType$18;

    const-string v2, "ENCODED_ARRAY"

    move-object/from16 v27, v0

    const/16 v0, 0x2005

    invoke-direct {v1, v2, v0}, Lcom/reandroid/dex/sections/SectionType$18;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/reandroid/dex/sections/SectionType;->ENCODED_ARRAY:Lcom/reandroid/dex/sections/SectionType;

    .line 478
    new-instance v0, Lcom/reandroid/dex/sections/SectionType$19;

    const-string v2, "CLASS_DATA"

    move-object/from16 v28, v1

    const/16 v1, 0x2000

    invoke-direct {v0, v2, v1}, Lcom/reandroid/dex/sections/SectionType$19;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/reandroid/dex/sections/SectionType;->CLASS_DATA:Lcom/reandroid/dex/sections/SectionType;

    .line 494
    new-instance v1, Lcom/reandroid/dex/sections/SectionType$20;

    const-string v2, "CLASS_ID"

    move-object/from16 v29, v0

    const/4 v0, 0x6

    invoke-direct {v1, v2, v0}, Lcom/reandroid/dex/sections/SectionType$20;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/reandroid/dex/sections/SectionType;->CLASS_ID:Lcom/reandroid/dex/sections/SectionType;

    .line 514
    new-instance v2, Lcom/reandroid/dex/sections/SectionType$21;

    move/from16 v30, v0

    const-string v0, "HIDDEN_API"

    move-object/from16 v31, v1

    const v1, 0xf000

    invoke-direct {v2, v0, v1}, Lcom/reandroid/dex/sections/SectionType$21;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/reandroid/dex/sections/SectionType;->HIDDEN_API:Lcom/reandroid/dex/sections/SectionType;

    const/16 v0, 0x15

    .line 535
    new-array v1, v0, [Lcom/reandroid/dex/sections/SectionType;

    aput-object v23, v1, v16

    aput-object v25, v1, v17

    aput-object v3, v1, v18

    aput-object v4, v1, v19

    aput-object v6, v1, v20

    aput-object v7, v1, v21

    aput-object v9, v1, v30

    aput-object v10, v1, v22

    aput-object v12, v1, v24

    const/16 v32, 0x9

    aput-object v13, v1, v32

    const/16 v33, 0xa

    aput-object v14, v1, v33

    const/16 v34, 0xb

    aput-object v26, v1, v34

    const/16 v35, 0xc

    aput-object v5, v1, v35

    const/16 v36, 0xd

    aput-object v8, v1, v36

    const/16 v37, 0xe

    aput-object v28, v1, v37

    const/16 v38, 0xf

    aput-object v11, v1, v38

    const/16 v39, 0x10

    aput-object v15, v1, v39

    const/16 v0, 0x11

    aput-object v27, v1, v0

    const/16 v40, 0x12

    aput-object v29, v1, v40

    const/16 v41, 0x13

    aput-object v31, v1, v41

    const/16 v0, 0x14

    aput-object v2, v1, v0

    sput-object v1, Lcom/reandroid/dex/sections/SectionType;->READ_ORDER:[Lcom/reandroid/dex/sections/SectionType;

    move/from16 v43, v0

    const/16 v1, 0x11

    .line 559
    new-array v0, v1, [Lcom/reandroid/dex/sections/SectionType;

    aput-object v29, v0, v16

    aput-object v27, v0, v17

    aput-object v15, v0, v18

    aput-object v8, v0, v19

    aput-object v5, v0, v20

    aput-object v26, v0, v21

    aput-object v14, v0, v30

    aput-object v28, v0, v22

    aput-object v11, v0, v24

    aput-object v13, v0, v32

    aput-object v12, v0, v33

    aput-object v10, v0, v34

    aput-object v9, v0, v35

    aput-object v7, v0, v36

    aput-object v6, v0, v37

    aput-object v3, v0, v38

    aput-object v4, v0, v39

    sput-object v0, Lcom/reandroid/dex/sections/SectionType;->DATA_REMOVE_ORDER:[Lcom/reandroid/dex/sections/SectionType;

    const/16 v0, 0x15

    .line 579
    new-array v1, v0, [Lcom/reandroid/dex/sections/SectionType;

    aput-object v23, v1, v16

    aput-object v3, v1, v17

    aput-object v6, v1, v18

    aput-object v9, v1, v19

    aput-object v10, v1, v20

    aput-object v12, v1, v21

    aput-object v31, v1, v30

    aput-object v11, v1, v22

    aput-object v13, v1, v24

    aput-object v27, v1, v32

    aput-object v15, v1, v33

    aput-object v7, v1, v34

    aput-object v4, v1, v35

    aput-object v14, v1, v36

    aput-object v29, v1, v37

    aput-object v28, v1, v38

    aput-object v26, v1, v39

    const/16 v42, 0x11

    aput-object v5, v1, v42

    aput-object v8, v1, v40

    aput-object v2, v1, v41

    aput-object v25, v1, v43

    sput-object v1, Lcom/reandroid/dex/sections/SectionType;->R8_ORDER:[Lcom/reandroid/dex/sections/SectionType;

    const/16 v0, 0x15

    .line 603
    new-array v0, v0, [Lcom/reandroid/dex/sections/SectionType;

    aput-object v4, v0, v16

    aput-object v3, v0, v17

    aput-object v6, v0, v18

    aput-object v7, v0, v19

    aput-object v9, v0, v20

    aput-object v10, v0, v21

    aput-object v12, v0, v30

    aput-object v13, v0, v22

    aput-object v14, v0, v24

    aput-object v26, v0, v32

    aput-object v5, v0, v33

    aput-object v8, v0, v34

    aput-object v28, v0, v35

    aput-object v11, v0, v36

    aput-object v15, v0, v37

    aput-object v27, v0, v38

    aput-object v29, v0, v39

    const/16 v42, 0x11

    aput-object v31, v0, v42

    aput-object v2, v0, v40

    aput-object v25, v0, v41

    aput-object v23, v0, v43

    sput-object v0, Lcom/reandroid/dex/sections/SectionType;->SORT_SECTIONS_ORDER:[Lcom/reandroid/dex/sections/SectionType;

    move/from16 v0, v43

    .line 627
    new-array v0, v0, [Lcom/reandroid/dex/sections/SectionType;

    aput-object v23, v0, v16

    aput-object v3, v0, v17

    aput-object v6, v0, v18

    aput-object v9, v0, v19

    aput-object v10, v0, v20

    aput-object v12, v0, v21

    aput-object v31, v0, v30

    aput-object v4, v0, v22

    aput-object v7, v0, v24

    aput-object v28, v0, v32

    aput-object v11, v0, v33

    aput-object v14, v0, v34

    aput-object v26, v0, v35

    aput-object v5, v0, v36

    aput-object v8, v0, v37

    aput-object v15, v0, v38

    aput-object v27, v0, v39

    const/16 v42, 0x11

    aput-object v29, v0, v42

    aput-object v2, v0, v40

    aput-object v25, v0, v41

    sput-object v0, Lcom/reandroid/dex/sections/SectionType;->DEX_LIB2_ORDER:[Lcom/reandroid/dex/sections/SectionType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 654
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 655
    iput-object p1, p0, Lcom/reandroid/dex/sections/SectionType;->name:Ljava/lang/String;

    .line 656
    iput p2, p0, Lcom/reandroid/dex/sections/SectionType;->type:I

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILcom/reandroid/dex/sections/SectionType$1;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/sections/SectionType;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static comparator([Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Function;)Ljava/util/Comparator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">([",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;",
            "Ljava/util/function/Function<",
            "-TT1;",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;>;)",
            "Ljava/util/Comparator<",
            "TT1;>;"
        }
    .end annotation

    .line 790
    new-instance v0, Lcom/reandroid/dex/sections/SectionType$OrderBasedComparator;

    invoke-direct {v0, p0, p1}, Lcom/reandroid/dex/sections/SectionType$OrderBasedComparator;-><init>([Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Function;)V

    return-object v0
.end method

.method public static varargs except([Lcom/reandroid/dex/sections/SectionType;)Ljava/util/function/Predicate;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;)",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;>;"
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 837
    array-length v0, p0

    if-eqz v0, :cond_0

    .line 840
    new-instance v0, Lcom/reandroid/dex/sections/SectionType$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/sections/SectionType$$ExternalSyntheticLambda1;-><init>([Lcom/reandroid/dex/sections/SectionType;)V

    return-object v0

    .line 838
    :cond_0
    invoke-static {}, Lcom/reandroid/utils/collection/CollectionUtil;->getAcceptAll()Ljava/util/function/Predicate;

    move-result-object p0

    return-object p0
.end method

.method public static exceptDebug()Ljava/util/function/Predicate;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;>;"
        }
    .end annotation

    .line 810
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->DEBUG_INFO:Lcom/reandroid/dex/sections/SectionType;

    filled-new-array {v0}, [Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/dex/sections/SectionType;->except([Lcom/reandroid/dex/sections/SectionType;)Ljava/util/function/Predicate;

    move-result-object v0

    return-object v0
.end method

.method public static exceptDebugCodeAnnotations()Ljava/util/function/Predicate;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;>;"
        }
    .end annotation

    .line 813
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->DEBUG_INFO:Lcom/reandroid/dex/sections/SectionType;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->CODE:Lcom/reandroid/dex/sections/SectionType;

    sget-object v2, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_ITEM:Lcom/reandroid/dex/sections/SectionType;

    sget-object v3, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_SET:Lcom/reandroid/dex/sections/SectionType;

    sget-object v4, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_GROUP:Lcom/reandroid/dex/sections/SectionType;

    sget-object v5, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_DIRECTORY:Lcom/reandroid/dex/sections/SectionType;

    filled-new-array/range {v0 .. v5}, [Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/dex/sections/SectionType;->except([Lcom/reandroid/dex/sections/SectionType;)Ljava/util/function/Predicate;

    move-result-object v0

    return-object v0
.end method

.method public static get(I)Lcom/reandroid/dex/sections/SectionType;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/common/SectionItem;",
            ">(I)",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;"
        }
    .end annotation

    .line 713
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->R8_ORDER:[Lcom/reandroid/dex/sections/SectionType;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 714
    iget v4, v3, Lcom/reandroid/dex/sections/SectionType;->type:I

    if-ne p0, v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getDexLib2Order()[Lcom/reandroid/dex/sections/SectionType;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;"
        }
    .end annotation

    .line 796
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->DEX_LIB2_ORDER:[Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {v0}, [Lcom/reandroid/dex/sections/SectionType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/dex/sections/SectionType;

    return-object v0
.end method

.method public static getIdSectionType(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/sections/SectionType;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Lcom/reandroid/dex/sections/SectionType<",
            "+",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 742
    instance-of v0, p0, Lcom/reandroid/dex/key/StringKey;

    if-eqz v0, :cond_0

    .line 743
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    return-object p0

    .line 745
    :cond_0
    instance-of v0, p0, Lcom/reandroid/dex/key/TypeKey;

    if-eqz v0, :cond_1

    .line 746
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    return-object p0

    .line 748
    :cond_1
    instance-of v0, p0, Lcom/reandroid/dex/key/ProtoKey;

    if-eqz v0, :cond_2

    .line 749
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->PROTO_ID:Lcom/reandroid/dex/sections/SectionType;

    return-object p0

    .line 751
    :cond_2
    instance-of v0, p0, Lcom/reandroid/dex/key/FieldKey;

    if-eqz v0, :cond_3

    .line 752
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->FIELD_ID:Lcom/reandroid/dex/sections/SectionType;

    return-object p0

    .line 754
    :cond_3
    instance-of v0, p0, Lcom/reandroid/dex/key/MethodKey;

    if-eqz v0, :cond_4

    .line 755
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->METHOD_ID:Lcom/reandroid/dex/sections/SectionType;

    return-object p0

    .line 757
    :cond_4
    instance-of v0, p0, Lcom/reandroid/dex/key/MethodHandleKey;

    if-eqz v0, :cond_5

    .line 758
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->METHOD_HANDLE:Lcom/reandroid/dex/sections/SectionType;

    return-object p0

    .line 760
    :cond_5
    instance-of p0, p0, Lcom/reandroid/dex/key/CallSiteKey;

    if-eqz p0, :cond_6

    .line 761
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->CALL_SITE_ID:Lcom/reandroid/dex/sections/SectionType;

    return-object p0

    :cond_6
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getIdSectionTypes()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;>;"
        }
    .end annotation

    .line 806
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->R8_ORDER:[Lcom/reandroid/dex/sections/SectionType;

    new-instance v1, Lcom/reandroid/dex/sections/SectionType$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/reandroid/dex/sections/SectionType$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/ArrayIterator;->of([Ljava/lang/Object;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public static getR8Order()[Lcom/reandroid/dex/sections/SectionType;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;"
        }
    .end annotation

    .line 793
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->R8_ORDER:[Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {v0}, [Lcom/reandroid/dex/sections/SectionType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/dex/sections/SectionType;

    return-object v0
.end method

.method public static getReadComparator(Ljava/util/function/Function;)Ljava/util/Comparator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/Function<",
            "-TT1;",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;>;)",
            "Ljava/util/Comparator<",
            "TT1;>;"
        }
    .end annotation

    .line 787
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->READ_ORDER:[Lcom/reandroid/dex/sections/SectionType;

    invoke-static {v0, p0}, Lcom/reandroid/dex/sections/SectionType;->comparator([Lcom/reandroid/dex/sections/SectionType;Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object p0

    return-object p0
.end method

.method public static getReferenceType(I)Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/reandroid/dex/sections/SectionType<",
            "+",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    return-object p0

    .line 735
    :pswitch_0
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->METHOD_HANDLE:Lcom/reandroid/dex/sections/SectionType;

    return-object p0

    .line 733
    :pswitch_1
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->CALL_SITE_ID:Lcom/reandroid/dex/sections/SectionType;

    return-object p0

    .line 731
    :pswitch_2
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->PROTO_ID:Lcom/reandroid/dex/sections/SectionType;

    return-object p0

    .line 729
    :pswitch_3
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->METHOD_ID:Lcom/reandroid/dex/sections/SectionType;

    return-object p0

    .line 727
    :pswitch_4
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->FIELD_ID:Lcom/reandroid/dex/sections/SectionType;

    return-object p0

    .line 725
    :pswitch_5
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    return-object p0

    .line 723
    :pswitch_6
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getRemoveOrderList()[Lcom/reandroid/dex/sections/SectionType;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;"
        }
    .end annotation

    .line 799
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->DATA_REMOVE_ORDER:[Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {v0}, [Lcom/reandroid/dex/sections/SectionType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/dex/sections/SectionType;

    return-object v0
.end method

.method public static getSectionType(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/sections/SectionType;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;"
        }
    .end annotation

    if-eqz p0, :cond_3

    .line 769
    invoke-static {p0}, Lcom/reandroid/dex/sections/SectionType;->getIdSectionType(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    if-nez v0, :cond_2

    .line 771
    instance-of v1, p0, Lcom/reandroid/dex/key/AnnotationItemKey;

    if-eqz v1, :cond_0

    .line 772
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_ITEM:Lcom/reandroid/dex/sections/SectionType;

    return-object p0

    .line 773
    :cond_0
    instance-of v1, p0, Lcom/reandroid/dex/key/AnnotationSetKey;

    if-eqz v1, :cond_1

    .line 774
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_SET:Lcom/reandroid/dex/sections/SectionType;

    return-object p0

    .line 775
    :cond_1
    instance-of p0, p0, Lcom/reandroid/dex/key/AnnotationGroupKey;

    if-eqz p0, :cond_2

    .line 776
    sget-object p0, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_GROUP:Lcom/reandroid/dex/sections/SectionType;

    return-object p0

    :cond_2
    return-object v0

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getSectionTypes()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;>;"
        }
    .end annotation

    .line 784
    new-instance v0, Lcom/reandroid/utils/collection/ArrayIterator;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->R8_ORDER:[Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {v0, v1}, Lcom/reandroid/utils/collection/ArrayIterator;-><init>([Ljava/lang/Object;)V

    return-object v0
.end method

.method public static getSortSectionsOrder()[Lcom/reandroid/dex/sections/SectionType;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;"
        }
    .end annotation

    .line 802
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->SORT_SECTIONS_ORDER:[Lcom/reandroid/dex/sections/SectionType;

    invoke-virtual {v0}, [Lcom/reandroid/dex/sections/SectionType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/dex/sections/SectionType;

    return-object v0
.end method

.method static synthetic lambda$except$0([Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/sections/SectionType;)Z
    .locals 4

    .line 841
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p0, v2

    if-ne p1, v3, :cond_0

    return v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public static minimal()Ljava/util/function/Predicate;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/Predicate<",
            "Lcom/reandroid/dex/sections/SectionType<",
            "*>;>;"
        }
    .end annotation

    .line 823
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->DEBUG_INFO:Lcom/reandroid/dex/sections/SectionType;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->CODE:Lcom/reandroid/dex/sections/SectionType;

    sget-object v2, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_ITEM:Lcom/reandroid/dex/sections/SectionType;

    sget-object v3, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_SET:Lcom/reandroid/dex/sections/SectionType;

    sget-object v4, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_GROUP:Lcom/reandroid/dex/sections/SectionType;

    sget-object v5, Lcom/reandroid/dex/sections/SectionType;->ANNOTATION_DIRECTORY:Lcom/reandroid/dex/sections/SectionType;

    sget-object v6, Lcom/reandroid/dex/sections/SectionType;->ENCODED_ARRAY:Lcom/reandroid/dex/sections/SectionType;

    sget-object v7, Lcom/reandroid/dex/sections/SectionType;->METHOD_HANDLE:Lcom/reandroid/dex/sections/SectionType;

    sget-object v8, Lcom/reandroid/dex/sections/SectionType;->CALL_SITE_ID:Lcom/reandroid/dex/sections/SectionType;

    sget-object v9, Lcom/reandroid/dex/sections/SectionType;->HIDDEN_API:Lcom/reandroid/dex/sections/SectionType;

    filled-new-array/range {v0 .. v9}, [Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/dex/sections/SectionType;->except([Lcom/reandroid/dex/sections/SectionType;)Ljava/util/function/Predicate;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public createSection(Lcom/reandroid/dex/base/IntegerPair;)Lcom/reandroid/dex/sections/Section;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/base/IntegerPair;",
            ")",
            "Lcom/reandroid/dex/sections/Section<",
            "TT;>;"
        }
    .end annotation

    const/4 p0, 0x0

    return-object p0
.end method

.method public createSpecialSection(Lcom/reandroid/arsc/item/IntegerReference;)Lcom/reandroid/dex/sections/Section;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/item/IntegerReference;",
            ")",
            "Lcom/reandroid/dex/sections/Section<",
            "TT;>;"
        }
    .end annotation

    .line 681
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Not implemented for: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionType;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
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

.method public getCreator()Lcom/reandroid/arsc/base/Creator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/arsc/base/Creator<",
            "TT;>;"
        }
    .end annotation

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 660
    iget-object p0, p0, Lcom/reandroid/dex/sections/SectionType;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getReferenceType()I
    .locals 0

    const/4 p0, 0x7

    return p0
.end method

.method public getType()I
    .locals 0

    .line 663
    iget p0, p0, Lcom/reandroid/dex/sections/SectionType;->type:I

    return p0
.end method

.method public hashCode()I
    .locals 0

    .line 697
    iget p0, p0, Lcom/reandroid/dex/sections/SectionType;->type:I

    return p0
.end method

.method public isDataSection()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isIdSection()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isSharedSection()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isSpecialSection()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionType;->newInstance()Lcom/reandroid/dex/common/SectionItem;

    move-result-object p0

    return-object p0
.end method

.method public abstract newInstance()Lcom/reandroid/dex/common/SectionItem;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public sectionAlignment()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 701
    invoke-virtual {p0}, Lcom/reandroid/dex/sections/SectionType;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
