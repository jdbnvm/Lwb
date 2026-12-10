.class public Lcom/reandroid/dex/value/DexValueType;
.super Ljava/lang/Object;
.source "DexValueType.java"

# interfaces
.implements Lcom/reandroid/arsc/base/BlockCreator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/value/DexValueBlock<",
        "*>;>",
        "Ljava/lang/Object;",
        "Lcom/reandroid/arsc/base/BlockCreator<",
        "TT;>;"
    }
.end annotation


# static fields
.field public static final ANNOTATION:Lcom/reandroid/dex/value/DexValueType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/value/DexValueType<",
            "Lcom/reandroid/dex/value/AnnotationValue;",
            ">;"
        }
    .end annotation
.end field

.field public static final ARRAY:Lcom/reandroid/dex/value/DexValueType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/value/DexValueType<",
            "Lcom/reandroid/dex/value/ArrayValue;",
            ">;"
        }
    .end annotation
.end field

.field public static final BOOLEAN:Lcom/reandroid/dex/value/DexValueType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/value/DexValueType<",
            "Lcom/reandroid/dex/value/BooleanValue;",
            ">;"
        }
    .end annotation
.end field

.field public static final BYTE:Lcom/reandroid/dex/value/DexValueType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/value/DexValueType<",
            "Lcom/reandroid/dex/value/ByteValue;",
            ">;"
        }
    .end annotation
.end field

.field public static final CHAR:Lcom/reandroid/dex/value/DexValueType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/value/DexValueType<",
            "Lcom/reandroid/dex/value/CharValue;",
            ">;"
        }
    .end annotation
.end field

.field public static final DOUBLE:Lcom/reandroid/dex/value/DexValueType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/value/DexValueType<",
            "Lcom/reandroid/dex/value/DoubleValue;",
            ">;"
        }
    .end annotation
.end field

.field public static final ENUM:Lcom/reandroid/dex/value/DexValueType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/value/DexValueType<",
            "Lcom/reandroid/dex/value/EnumValue;",
            ">;"
        }
    .end annotation
.end field

.field public static final FIELD:Lcom/reandroid/dex/value/DexValueType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/value/DexValueType<",
            "Lcom/reandroid/dex/value/FieldIdValue;",
            ">;"
        }
    .end annotation
.end field

.field public static final FLOAT:Lcom/reandroid/dex/value/DexValueType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/value/DexValueType<",
            "Lcom/reandroid/dex/value/FloatValue;",
            ">;"
        }
    .end annotation
.end field

.field public static final INT:Lcom/reandroid/dex/value/DexValueType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/value/DexValueType<",
            "Lcom/reandroid/dex/value/IntValue;",
            ">;"
        }
    .end annotation
.end field

.field public static final LONG:Lcom/reandroid/dex/value/DexValueType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/value/DexValueType<",
            "Lcom/reandroid/dex/value/LongValue;",
            ">;"
        }
    .end annotation
.end field

.field public static final METHOD:Lcom/reandroid/dex/value/DexValueType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/value/DexValueType<",
            "Lcom/reandroid/dex/value/MethodIdValue;",
            ">;"
        }
    .end annotation
.end field

.field public static final METHOD_HANDLE:Lcom/reandroid/dex/value/DexValueType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/value/DexValueType<",
            "Lcom/reandroid/dex/value/MethodHandleValue;",
            ">;"
        }
    .end annotation
.end field

.field public static final NULL:Lcom/reandroid/dex/value/DexValueType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/value/DexValueType<",
            "Lcom/reandroid/dex/value/NullValue;",
            ">;"
        }
    .end annotation
.end field

.field public static final PROTO:Lcom/reandroid/dex/value/DexValueType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/value/DexValueType<",
            "Lcom/reandroid/dex/value/ProtoValue;",
            ">;"
        }
    .end annotation
.end field

.field public static final SHORT:Lcom/reandroid/dex/value/DexValueType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/value/DexValueType<",
            "Lcom/reandroid/dex/value/ShortValue;",
            ">;"
        }
    .end annotation
.end field

.field public static final STRING:Lcom/reandroid/dex/value/DexValueType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/value/DexValueType<",
            "Lcom/reandroid/dex/value/StringValue;",
            ">;"
        }
    .end annotation
.end field

.field public static final TYPE:Lcom/reandroid/dex/value/DexValueType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/value/DexValueType<",
            "Lcom/reandroid/dex/value/TypeValue;",
            ">;"
        }
    .end annotation
.end field

.field private static final VALUES:[Lcom/reandroid/dex/value/DexValueType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lcom/reandroid/dex/value/DexValueType<",
            "*>;"
        }
    .end annotation
.end field

.field private static final VALUES_COPY:[Lcom/reandroid/dex/value/DexValueType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lcom/reandroid/dex/value/DexValueType<",
            "*>;"
        }
    .end annotation
.end field


# instance fields
.field private final creator:Lcom/reandroid/arsc/base/BlockCreator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/BlockCreator<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final flag:I

.field private final name:Ljava/lang/String;

.field private final size:I

.field private final type:I


# direct methods
.method static constructor <clinit>()V
    .locals 10

    const/16 v0, 0x20

    .line 54
    new-array v1, v0, [Lcom/reandroid/dex/value/DexValueType;

    .line 55
    sput-object v1, Lcom/reandroid/dex/value/DexValueType;->VALUES:[Lcom/reandroid/dex/value/DexValueType;

    .line 57
    new-instance v2, Lcom/reandroid/dex/value/DexValueType;

    new-instance v3, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda0;-><init>()V

    const-string v4, "BYTE"

    const/4 v5, 0x0

    invoke-direct {v2, v4, v5, v5, v3}, Lcom/reandroid/dex/value/DexValueType;-><init>(Ljava/lang/String;IILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v2, Lcom/reandroid/dex/value/DexValueType;->BYTE:Lcom/reandroid/dex/value/DexValueType;

    .line 59
    aput-object v2, v1, v5

    .line 60
    new-instance v2, Lcom/reandroid/dex/value/DexValueType;

    new-instance v3, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda17;

    invoke-direct {v3}, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda17;-><init>()V

    const-string v4, "SHORT"

    const/4 v6, 0x2

    const/4 v7, 0x1

    invoke-direct {v2, v4, v6, v7, v3}, Lcom/reandroid/dex/value/DexValueType;-><init>(Ljava/lang/String;IILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v2, Lcom/reandroid/dex/value/DexValueType;->SHORT:Lcom/reandroid/dex/value/DexValueType;

    .line 62
    aput-object v2, v1, v6

    .line 63
    new-instance v2, Lcom/reandroid/dex/value/DexValueType;

    new-instance v3, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda1;-><init>()V

    const-string v4, "CHAR"

    const/4 v6, 0x3

    invoke-direct {v2, v4, v6, v7, v3}, Lcom/reandroid/dex/value/DexValueType;-><init>(Ljava/lang/String;IILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v2, Lcom/reandroid/dex/value/DexValueType;->CHAR:Lcom/reandroid/dex/value/DexValueType;

    .line 65
    aput-object v2, v1, v6

    .line 66
    new-instance v2, Lcom/reandroid/dex/value/DexValueType;

    new-instance v3, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda2;

    invoke-direct {v3}, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda2;-><init>()V

    const-string v4, "INT"

    const/4 v8, 0x4

    invoke-direct {v2, v4, v8, v6, v3}, Lcom/reandroid/dex/value/DexValueType;-><init>(Ljava/lang/String;IILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v2, Lcom/reandroid/dex/value/DexValueType;->INT:Lcom/reandroid/dex/value/DexValueType;

    .line 68
    aput-object v2, v1, v8

    .line 69
    new-instance v2, Lcom/reandroid/dex/value/DexValueType;

    new-instance v3, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda3;

    invoke-direct {v3}, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda3;-><init>()V

    const-string v4, "LONG"

    const/4 v8, 0x6

    const/4 v9, 0x7

    invoke-direct {v2, v4, v8, v9, v3}, Lcom/reandroid/dex/value/DexValueType;-><init>(Ljava/lang/String;IILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v2, Lcom/reandroid/dex/value/DexValueType;->LONG:Lcom/reandroid/dex/value/DexValueType;

    .line 71
    aput-object v2, v1, v8

    .line 72
    new-instance v2, Lcom/reandroid/dex/value/DexValueType;

    new-instance v3, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda4;

    invoke-direct {v3}, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda4;-><init>()V

    const-string v4, "FLOAT"

    const/16 v8, 0x10

    invoke-direct {v2, v4, v8, v6, v3}, Lcom/reandroid/dex/value/DexValueType;-><init>(Ljava/lang/String;IILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v2, Lcom/reandroid/dex/value/DexValueType;->FLOAT:Lcom/reandroid/dex/value/DexValueType;

    .line 74
    aput-object v2, v1, v8

    .line 75
    new-instance v2, Lcom/reandroid/dex/value/DexValueType;

    new-instance v3, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda5;

    invoke-direct {v3}, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda5;-><init>()V

    const-string v4, "DOUBLE"

    const/16 v8, 0x11

    invoke-direct {v2, v4, v8, v9, v3}, Lcom/reandroid/dex/value/DexValueType;-><init>(Ljava/lang/String;IILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v2, Lcom/reandroid/dex/value/DexValueType;->DOUBLE:Lcom/reandroid/dex/value/DexValueType;

    .line 77
    aput-object v2, v1, v8

    .line 79
    new-instance v2, Lcom/reandroid/dex/value/DexValueType;

    new-instance v3, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda6;

    invoke-direct {v3}, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda6;-><init>()V

    const-string v4, "PROTO"

    const/16 v8, 0x15

    invoke-direct {v2, v4, v8, v6, v3}, Lcom/reandroid/dex/value/DexValueType;-><init>(Ljava/lang/String;IILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v2, Lcom/reandroid/dex/value/DexValueType;->PROTO:Lcom/reandroid/dex/value/DexValueType;

    .line 81
    aput-object v2, v1, v8

    .line 83
    new-instance v2, Lcom/reandroid/dex/value/DexValueType;

    new-instance v3, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda7;

    invoke-direct {v3}, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda7;-><init>()V

    const-string v4, "METHOD_HANDLE"

    const/16 v8, 0x16

    invoke-direct {v2, v4, v8, v6, v3}, Lcom/reandroid/dex/value/DexValueType;-><init>(Ljava/lang/String;IILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v2, Lcom/reandroid/dex/value/DexValueType;->METHOD_HANDLE:Lcom/reandroid/dex/value/DexValueType;

    .line 85
    aput-object v2, v1, v8

    .line 87
    new-instance v2, Lcom/reandroid/dex/value/DexValueType;

    new-instance v3, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda8;

    invoke-direct {v3}, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda8;-><init>()V

    const-string v4, "STRING"

    const/16 v8, 0x17

    invoke-direct {v2, v4, v8, v6, v3}, Lcom/reandroid/dex/value/DexValueType;-><init>(Ljava/lang/String;IILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v2, Lcom/reandroid/dex/value/DexValueType;->STRING:Lcom/reandroid/dex/value/DexValueType;

    .line 89
    aput-object v2, v1, v8

    .line 91
    new-instance v2, Lcom/reandroid/dex/value/DexValueType;

    new-instance v3, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda9;

    invoke-direct {v3}, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda9;-><init>()V

    const-string v4, "TYPE"

    const/16 v8, 0x18

    invoke-direct {v2, v4, v8, v6, v3}, Lcom/reandroid/dex/value/DexValueType;-><init>(Ljava/lang/String;IILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v2, Lcom/reandroid/dex/value/DexValueType;->TYPE:Lcom/reandroid/dex/value/DexValueType;

    .line 93
    aput-object v2, v1, v8

    .line 95
    new-instance v2, Lcom/reandroid/dex/value/DexValueType;

    new-instance v3, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda10;

    invoke-direct {v3}, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda10;-><init>()V

    const-string v4, "FIELD"

    const/16 v8, 0x19

    invoke-direct {v2, v4, v8, v6, v3}, Lcom/reandroid/dex/value/DexValueType;-><init>(Ljava/lang/String;IILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v2, Lcom/reandroid/dex/value/DexValueType;->FIELD:Lcom/reandroid/dex/value/DexValueType;

    .line 97
    aput-object v2, v1, v8

    .line 99
    new-instance v2, Lcom/reandroid/dex/value/DexValueType;

    new-instance v3, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda11;

    invoke-direct {v3}, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda11;-><init>()V

    const-string v4, "METHOD"

    const/16 v8, 0x1a

    invoke-direct {v2, v4, v8, v6, v3}, Lcom/reandroid/dex/value/DexValueType;-><init>(Ljava/lang/String;IILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v2, Lcom/reandroid/dex/value/DexValueType;->METHOD:Lcom/reandroid/dex/value/DexValueType;

    .line 101
    aput-object v2, v1, v8

    .line 103
    new-instance v2, Lcom/reandroid/dex/value/DexValueType;

    new-instance v3, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda12;

    invoke-direct {v3}, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda12;-><init>()V

    const-string v4, "ENUM"

    const/16 v8, 0x1b

    invoke-direct {v2, v4, v8, v6, v3}, Lcom/reandroid/dex/value/DexValueType;-><init>(Ljava/lang/String;IILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v2, Lcom/reandroid/dex/value/DexValueType;->ENUM:Lcom/reandroid/dex/value/DexValueType;

    .line 105
    aput-object v2, v1, v8

    .line 107
    new-instance v2, Lcom/reandroid/dex/value/DexValueType;

    new-instance v3, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda13;

    invoke-direct {v3}, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda13;-><init>()V

    const-string v4, "ARRAY"

    const/16 v6, 0x1c

    invoke-direct {v2, v4, v6, v5, v3}, Lcom/reandroid/dex/value/DexValueType;-><init>(Ljava/lang/String;IILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v2, Lcom/reandroid/dex/value/DexValueType;->ARRAY:Lcom/reandroid/dex/value/DexValueType;

    .line 109
    aput-object v2, v1, v6

    .line 111
    new-instance v2, Lcom/reandroid/dex/value/DexValueType;

    new-instance v3, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda14;

    invoke-direct {v3}, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda14;-><init>()V

    const-string v4, "ANNOTATION"

    const/16 v6, 0x1d

    invoke-direct {v2, v4, v6, v5, v3}, Lcom/reandroid/dex/value/DexValueType;-><init>(Ljava/lang/String;IILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v2, Lcom/reandroid/dex/value/DexValueType;->ANNOTATION:Lcom/reandroid/dex/value/DexValueType;

    .line 113
    aput-object v2, v1, v6

    .line 115
    new-instance v2, Lcom/reandroid/dex/value/DexValueType;

    new-instance v3, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda15;

    invoke-direct {v3}, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda15;-><init>()V

    const-string v4, "NULL"

    const/16 v6, 0x1e

    invoke-direct {v2, v4, v6, v5, v3}, Lcom/reandroid/dex/value/DexValueType;-><init>(Ljava/lang/String;IILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v2, Lcom/reandroid/dex/value/DexValueType;->NULL:Lcom/reandroid/dex/value/DexValueType;

    .line 117
    aput-object v2, v1, v6

    .line 119
    new-instance v2, Lcom/reandroid/dex/value/DexValueType;

    new-instance v3, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda16;

    invoke-direct {v3}, Lcom/reandroid/dex/value/DexValueType$$ExternalSyntheticLambda16;-><init>()V

    const-string v4, "BOOLEAN"

    const/16 v6, 0x1f

    invoke-direct {v2, v4, v6, v7, v3}, Lcom/reandroid/dex/value/DexValueType;-><init>(Ljava/lang/String;IILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v2, Lcom/reandroid/dex/value/DexValueType;->BOOLEAN:Lcom/reandroid/dex/value/DexValueType;

    .line 121
    aput-object v2, v1, v6

    move v2, v5

    move v3, v2

    :goto_0
    if-ge v2, v0, :cond_1

    .line 125
    aget-object v4, v1, v2

    if-eqz v4, :cond_0

    add-int/lit8 v3, v3, 0x1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 129
    :cond_1
    new-array v2, v3, [Lcom/reandroid/dex/value/DexValueType;

    sput-object v2, Lcom/reandroid/dex/value/DexValueType;->VALUES_COPY:[Lcom/reandroid/dex/value/DexValueType;

    move v2, v5

    :goto_1
    if-ge v5, v0, :cond_3

    .line 132
    aget-object v3, v1, v5

    if-eqz v3, :cond_2

    .line 133
    sget-object v4, Lcom/reandroid/dex/value/DexValueType;->VALUES_COPY:[Lcom/reandroid/dex/value/DexValueType;

    aput-object v3, v4, v2

    add-int/lit8 v2, v2, 0x1

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILcom/reandroid/arsc/base/BlockCreator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "II",
            "Lcom/reandroid/arsc/base/BlockCreator<",
            "TT;>;)V"
        }
    .end annotation

    .line 146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 147
    iput-object p1, p0, Lcom/reandroid/dex/value/DexValueType;->name:Ljava/lang/String;

    .line 148
    iput p2, p0, Lcom/reandroid/dex/value/DexValueType;->type:I

    .line 149
    iput p3, p0, Lcom/reandroid/dex/value/DexValueType;->size:I

    .line 150
    iput-object p4, p0, Lcom/reandroid/dex/value/DexValueType;->creator:Lcom/reandroid/arsc/base/BlockCreator;

    shl-int/lit8 p3, p3, 0x5

    or-int/2addr p3, p2

    .line 152
    iput p3, p0, Lcom/reandroid/dex/value/DexValueType;->flag:I

    return-void
.end method

.method public static create(Lcom/reandroid/arsc/io/BlockReader;)Lcom/reandroid/dex/value/DexValueBlock;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/io/BlockReader;",
            ")",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 192
    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->read()I

    move-result v0

    const/4 v1, -0x1

    .line 193
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/io/BlockReader;->offset(I)V

    .line 194
    invoke-static {v0}, Lcom/reandroid/dex/value/DexValueType;->fromFlag(I)Lcom/reandroid/dex/value/DexValueType;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 199
    invoke-virtual {v1}, Lcom/reandroid/dex/value/DexValueType;->newInstance()Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p0

    return-object p0

    .line 196
    :cond_0
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid value type: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-byte v0, v0

    .line 197
    invoke-static {v0}, Lcom/reandroid/utils/HexUtil;->toHex2(B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static createDefaultValue(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/Key;
    .locals 3

    .line 265
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey;->isPrimitive()Z

    move-result v0

    if-nez v0, :cond_0

    .line 266
    sget-object p0, Lcom/reandroid/dex/key/NullValueKey;->INSTANCE:Lcom/reandroid/dex/key/NullValueKey;

    return-object p0

    .line 268
    :cond_0
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_B:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 269
    invoke-static {v1}, Lcom/reandroid/dex/key/PrimitiveKey;->of(B)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    .line 271
    :cond_1
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_C:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 272
    invoke-static {v1}, Lcom/reandroid/dex/key/PrimitiveKey;->of(C)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    .line 274
    :cond_2
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_D:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-wide/16 v0, 0x0

    .line 275
    invoke-static {v0, v1}, Lcom/reandroid/dex/key/PrimitiveKey;->of(D)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    .line 277
    :cond_3
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_F:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 p0, 0x0

    .line 278
    invoke-static {p0}, Lcom/reandroid/dex/key/PrimitiveKey;->of(F)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    .line 280
    :cond_4
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_I:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 281
    invoke-static {v1}, Lcom/reandroid/dex/key/PrimitiveKey;->of(I)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    .line 283
    :cond_5
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_J:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-wide/16 v0, 0x0

    .line 284
    invoke-static {v0, v1}, Lcom/reandroid/dex/key/PrimitiveKey;->of(J)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    .line 286
    :cond_6
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_S:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 287
    invoke-static {v1}, Lcom/reandroid/dex/key/PrimitiveKey;->of(S)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    .line 289
    :cond_7
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_Z:Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, p0}, Lcom/reandroid/dex/key/TypeKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 290
    invoke-static {v1}, Lcom/reandroid/dex/key/PrimitiveKey;->of(Z)Lcom/reandroid/dex/key/PrimitiveKey;

    move-result-object p0

    return-object p0

    .line 292
    :cond_8
    new-instance v0, Lcom/reandroid/dex/base/DexException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown key type: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static decodeSize(I)I
    .locals 0

    ushr-int/lit8 p0, p0, 0x5

    return p0
.end method

.method public static forKey(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/value/DexValueType;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Lcom/reandroid/dex/value/DexValueType<",
            "*>;"
        }
    .end annotation

    .line 208
    instance-of v0, p0, Lcom/reandroid/dex/key/TypeKey;

    if-eqz v0, :cond_0

    .line 209
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->TYPE:Lcom/reandroid/dex/value/DexValueType;

    return-object p0

    .line 211
    :cond_0
    instance-of v0, p0, Lcom/reandroid/dex/key/FieldKey;

    if-eqz v0, :cond_1

    .line 212
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->ENUM:Lcom/reandroid/dex/value/DexValueType;

    return-object p0

    .line 214
    :cond_1
    instance-of v0, p0, Lcom/reandroid/dex/key/MethodKey;

    if-eqz v0, :cond_2

    .line 215
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->METHOD:Lcom/reandroid/dex/value/DexValueType;

    return-object p0

    .line 217
    :cond_2
    instance-of v0, p0, Lcom/reandroid/dex/key/StringKey;

    if-eqz v0, :cond_3

    .line 218
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->STRING:Lcom/reandroid/dex/value/DexValueType;

    return-object p0

    .line 220
    :cond_3
    instance-of v0, p0, Lcom/reandroid/dex/key/AnnotationItemKey;

    if-eqz v0, :cond_4

    .line 221
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->ANNOTATION:Lcom/reandroid/dex/value/DexValueType;

    return-object p0

    .line 223
    :cond_4
    instance-of v0, p0, Lcom/reandroid/dex/key/ArrayKey;

    if-eqz v0, :cond_5

    .line 224
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->ARRAY:Lcom/reandroid/dex/value/DexValueType;

    return-object p0

    .line 226
    :cond_5
    instance-of v0, p0, Lcom/reandroid/dex/key/NullValueKey;

    if-eqz v0, :cond_6

    .line 227
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->NULL:Lcom/reandroid/dex/value/DexValueType;

    return-object p0

    .line 229
    :cond_6
    instance-of v0, p0, Lcom/reandroid/dex/key/PrimitiveKey;

    if-eqz v0, :cond_e

    .line 230
    move-object v0, p0

    check-cast v0, Lcom/reandroid/dex/key/PrimitiveKey;

    .line 231
    invoke-virtual {v0}, Lcom/reandroid/dex/key/PrimitiveKey;->isBoolean()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 232
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->BOOLEAN:Lcom/reandroid/dex/value/DexValueType;

    return-object p0

    .line 234
    :cond_7
    invoke-virtual {v0}, Lcom/reandroid/dex/key/PrimitiveKey;->isByte()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 235
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->BYTE:Lcom/reandroid/dex/value/DexValueType;

    return-object p0

    .line 237
    :cond_8
    invoke-virtual {v0}, Lcom/reandroid/dex/key/PrimitiveKey;->isChar()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 238
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->CHAR:Lcom/reandroid/dex/value/DexValueType;

    return-object p0

    .line 240
    :cond_9
    invoke-virtual {v0}, Lcom/reandroid/dex/key/PrimitiveKey;->isShort()Z

    move-result v1

    if-eqz v1, :cond_a

    .line 241
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->SHORT:Lcom/reandroid/dex/value/DexValueType;

    return-object p0

    .line 243
    :cond_a
    invoke-virtual {v0}, Lcom/reandroid/dex/key/PrimitiveKey;->isInteger()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 244
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->INT:Lcom/reandroid/dex/value/DexValueType;

    return-object p0

    .line 246
    :cond_b
    invoke-virtual {v0}, Lcom/reandroid/dex/key/PrimitiveKey;->isFloat()Z

    move-result v1

    if-eqz v1, :cond_c

    .line 247
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->FLOAT:Lcom/reandroid/dex/value/DexValueType;

    return-object p0

    .line 249
    :cond_c
    invoke-virtual {v0}, Lcom/reandroid/dex/key/PrimitiveKey;->isDouble()Z

    move-result v1

    if-eqz v1, :cond_d

    .line 250
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->DOUBLE:Lcom/reandroid/dex/value/DexValueType;

    return-object p0

    .line 252
    :cond_d
    invoke-virtual {v0}, Lcom/reandroid/dex/key/PrimitiveKey;->isLong()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 253
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->LONG:Lcom/reandroid/dex/value/DexValueType;

    return-object p0

    .line 256
    :cond_e
    instance-of v0, p0, Lcom/reandroid/dex/key/MethodHandleKey;

    if-eqz v0, :cond_f

    .line 257
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->METHOD_HANDLE:Lcom/reandroid/dex/value/DexValueType;

    return-object p0

    .line 259
    :cond_f
    instance-of v0, p0, Lcom/reandroid/dex/key/ProtoKey;

    if-eqz v0, :cond_10

    .line 260
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->PROTO:Lcom/reandroid/dex/value/DexValueType;

    return-object p0

    .line 262
    :cond_10
    new-instance v0, Lcom/reandroid/dex/base/DexException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown value type: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static fromFlag(I)Lcom/reandroid/dex/value/DexValueType;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/reandroid/dex/value/DexValueType<",
            "*>;"
        }
    .end annotation

    .line 188
    sget-object v0, Lcom/reandroid/dex/value/DexValueType;->VALUES:[Lcom/reandroid/dex/value/DexValueType;

    and-int/lit8 p0, p0, 0x1f

    aget-object p0, v0, p0

    return-object p0
.end method

.method public static get(Lcom/reandroid/dex/sections/SectionType;)Lcom/reandroid/dex/value/DexValueType;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/dex/id/IdItem;",
            ">(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT1;>;)",
            "Lcom/reandroid/dex/value/DexValueType<",
            "+",
            "Lcom/reandroid/dex/value/SectionValue<",
            "TT1;>;>;"
        }
    .end annotation

    .line 298
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    if-ne p0, v0, :cond_0

    .line 299
    sget-object v0, Lcom/reandroid/dex/value/DexValueType;->STRING:Lcom/reandroid/dex/value/DexValueType;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 301
    :goto_0
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    if-ne p0, v1, :cond_1

    .line 302
    sget-object v0, Lcom/reandroid/dex/value/DexValueType;->TYPE:Lcom/reandroid/dex/value/DexValueType;

    .line 304
    :cond_1
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->FIELD_ID:Lcom/reandroid/dex/sections/SectionType;

    if-ne p0, v1, :cond_2

    .line 307
    sget-object v0, Lcom/reandroid/dex/value/DexValueType;->ENUM:Lcom/reandroid/dex/value/DexValueType;

    .line 309
    :cond_2
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->METHOD_ID:Lcom/reandroid/dex/sections/SectionType;

    if-ne p0, v1, :cond_3

    .line 310
    sget-object v0, Lcom/reandroid/dex/value/DexValueType;->METHOD:Lcom/reandroid/dex/value/DexValueType;

    .line 312
    :cond_3
    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->METHOD_HANDLE:Lcom/reandroid/dex/sections/SectionType;

    if-ne p0, v1, :cond_4

    .line 313
    sget-object v0, Lcom/reandroid/dex/value/DexValueType;->METHOD_HANDLE:Lcom/reandroid/dex/value/DexValueType;

    .line 315
    :cond_4
    check-cast v0, Lcom/reandroid/dex/value/DexValueType;

    return-object v0
.end method

.method public static values()[Lcom/reandroid/dex/value/DexValueType;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[",
            "Lcom/reandroid/dex/value/DexValueType<",
            "*>;"
        }
    .end annotation

    .line 205
    sget-object v0, Lcom/reandroid/dex/value/DexValueType;->VALUES_COPY:[Lcom/reandroid/dex/value/DexValueType;

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getFlag()I
    .locals 0

    .line 163
    iget p0, p0, Lcom/reandroid/dex/value/DexValueType;->flag:I

    return p0
.end method

.method public getFlag(I)I
    .locals 0

    shl-int/lit8 p1, p1, 0x5

    .line 166
    iget p0, p0, Lcom/reandroid/dex/value/DexValueType;->type:I

    or-int/2addr p1, p0

    return p1
.end method

.method public getSize()I
    .locals 0

    .line 156
    iget p0, p0, Lcom/reandroid/dex/value/DexValueType;->size:I

    return p0
.end method

.method public getType()I
    .locals 0

    .line 159
    iget p0, p0, Lcom/reandroid/dex/value/DexValueType;->type:I

    return p0
.end method

.method public hashCode()I
    .locals 0

    .line 184
    iget p0, p0, Lcom/reandroid/dex/value/DexValueType;->flag:I

    return p0
.end method

.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 28
    invoke-virtual {p0}, Lcom/reandroid/dex/value/DexValueType;->newInstance()Lcom/reandroid/dex/value/DexValueBlock;

    move-result-object p0

    return-object p0
.end method

.method public newInstance()Lcom/reandroid/dex/value/DexValueBlock;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 171
    iget-object p0, p0, Lcom/reandroid/dex/value/DexValueType;->creator:Lcom/reandroid/arsc/base/BlockCreator;

    invoke-interface {p0}, Lcom/reandroid/arsc/base/BlockCreator;->newInstance()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/value/DexValueBlock;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 176
    iget-object p0, p0, Lcom/reandroid/dex/value/DexValueType;->name:Ljava/lang/String;

    return-object p0
.end method
