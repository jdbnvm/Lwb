.class public Lcom/reandroid/archive/block/SignatureId;
.super Ljava/lang/Object;
.source "SignatureId.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/archive/block/SignatureId;",
        ">;"
    }
.end annotation


# static fields
.field public static final FILE_EXT_RAW:Ljava/lang/String; = ".signature.info.bin"

.field public static final NULL:Lcom/reandroid/archive/block/SignatureId;

.field public static final PADDING:Lcom/reandroid/archive/block/SignatureId;

.field public static final STAMP_V1:Lcom/reandroid/archive/block/SignatureId;

.field public static final STAMP_V2:Lcom/reandroid/archive/block/SignatureId;

.field public static final V2:Lcom/reandroid/archive/block/SignatureId;

.field public static final V3:Lcom/reandroid/archive/block/SignatureId;

.field public static final V31:Lcom/reandroid/archive/block/SignatureId;

.field private static final VALUES:[Lcom/reandroid/archive/block/SignatureId;


# instance fields
.field private final id:I

.field private final name:Ljava/lang/String;

.field private final sort:I


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 105
    new-instance v0, Lcom/reandroid/archive/block/SignatureId;

    const-string v1, "V2"

    const v2, 0x7109871a

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/reandroid/archive/block/SignatureId;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/reandroid/archive/block/SignatureId;->V2:Lcom/reandroid/archive/block/SignatureId;

    .line 106
    new-instance v1, Lcom/reandroid/archive/block/SignatureId;

    const v2, -0xfac9740

    const/4 v4, 0x1

    const-string v5, "V3"

    invoke-direct {v1, v5, v2, v4}, Lcom/reandroid/archive/block/SignatureId;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/reandroid/archive/block/SignatureId;->V3:Lcom/reandroid/archive/block/SignatureId;

    .line 107
    new-instance v2, Lcom/reandroid/archive/block/SignatureId;

    const v4, 0x1b93ad61

    const/4 v5, 0x2

    const-string v6, "V31"

    invoke-direct {v2, v6, v4, v5}, Lcom/reandroid/archive/block/SignatureId;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/reandroid/archive/block/SignatureId;->V31:Lcom/reandroid/archive/block/SignatureId;

    move v4, v3

    .line 108
    new-instance v3, Lcom/reandroid/archive/block/SignatureId;

    const v5, 0x2b09189e

    const/4 v6, 0x3

    const-string v7, "STAMP_V1"

    invoke-direct {v3, v7, v5, v6}, Lcom/reandroid/archive/block/SignatureId;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/reandroid/archive/block/SignatureId;->STAMP_V1:Lcom/reandroid/archive/block/SignatureId;

    move v5, v4

    .line 109
    new-instance v4, Lcom/reandroid/archive/block/SignatureId;

    const v6, 0x6dff800d

    const/4 v7, 0x4

    const-string v8, "STAMP_V2"

    invoke-direct {v4, v8, v6, v7}, Lcom/reandroid/archive/block/SignatureId;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/reandroid/archive/block/SignatureId;->STAMP_V2:Lcom/reandroid/archive/block/SignatureId;

    move v6, v5

    .line 110
    new-instance v5, Lcom/reandroid/archive/block/SignatureId;

    const v7, 0x42726577

    const/16 v8, 0x270f

    const-string v9, "PADDING"

    invoke-direct {v5, v9, v7, v8}, Lcom/reandroid/archive/block/SignatureId;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/reandroid/archive/block/SignatureId;->PADDING:Lcom/reandroid/archive/block/SignatureId;

    move v7, v6

    .line 111
    new-instance v6, Lcom/reandroid/archive/block/SignatureId;

    const-string v8, "NULL"

    const/16 v9, 0x3e7

    invoke-direct {v6, v8, v7, v9}, Lcom/reandroid/archive/block/SignatureId;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lcom/reandroid/archive/block/SignatureId;->NULL:Lcom/reandroid/archive/block/SignatureId;

    .line 113
    filled-new-array/range {v0 .. v6}, [Lcom/reandroid/archive/block/SignatureId;

    move-result-object v0

    sput-object v0, Lcom/reandroid/archive/block/SignatureId;->VALUES:[Lcom/reandroid/archive/block/SignatureId;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/reandroid/archive/block/SignatureId;->name:Ljava/lang/String;

    .line 31
    iput p2, p0, Lcom/reandroid/archive/block/SignatureId;->id:I

    .line 32
    iput p3, p0, Lcom/reandroid/archive/block/SignatureId;->sort:I

    return-void
.end method

.method public static valueOf(I)Lcom/reandroid/archive/block/SignatureId;
    .locals 5

    .line 93
    sget-object v0, Lcom/reandroid/archive/block/SignatureId;->VALUES:[Lcom/reandroid/archive/block/SignatureId;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 94
    invoke-virtual {v3}, Lcom/reandroid/archive/block/SignatureId;->getId()I

    move-result v4

    if-ne p0, v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 98
    :cond_1
    new-instance v0, Lcom/reandroid/archive/block/SignatureId;

    const/4 v1, 0x0

    const/16 v2, 0x63

    invoke-direct {v0, v1, p0, v2}, Lcom/reandroid/archive/block/SignatureId;-><init>(Ljava/lang/String;II)V

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/archive/block/SignatureId;
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 78
    :cond_0
    const-string v1, ".signature.info.bin"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    .line 79
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v2, v1

    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 81
    :cond_1
    sget-object v1, Lcom/reandroid/archive/block/SignatureId;->VALUES:[Lcom/reandroid/archive/block/SignatureId;

    array-length v2, v1

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 82
    invoke-virtual {v4}, Lcom/reandroid/archive/block/SignatureId;->name()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    return-object v4

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 86
    :cond_3
    sget-object v1, Lcom/reandroid/arsc/coder/CoderHex;->INS:Lcom/reandroid/arsc/coder/CoderHex;

    invoke-virtual {v1, p0}, Lcom/reandroid/arsc/coder/CoderHex;->encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 88
    new-instance v1, Lcom/reandroid/archive/block/SignatureId;

    iget p0, p0, Lcom/reandroid/arsc/coder/EncodeResult;->value:I

    const/16 v2, 0x63

    invoke-direct {v1, v0, p0, v2}, Lcom/reandroid/archive/block/SignatureId;-><init>(Ljava/lang/String;II)V

    return-object v1

    :cond_4
    return-object v0
.end method

.method public static values()[Lcom/reandroid/archive/block/SignatureId;
    .locals 1

    .line 102
    sget-object v0, Lcom/reandroid/archive/block/SignatureId;->VALUES:[Lcom/reandroid/archive/block/SignatureId;

    invoke-virtual {v0}, [Lcom/reandroid/archive/block/SignatureId;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/archive/block/SignatureId;

    return-object v0
.end method


# virtual methods
.method public compareTo(Lcom/reandroid/archive/block/SignatureId;)I
    .locals 0

    .line 59
    iget p0, p0, Lcom/reandroid/archive/block/SignatureId;->sort:I

    iget p1, p1, Lcom/reandroid/archive/block/SignatureId;->sort:I

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 24
    check-cast p1, Lcom/reandroid/archive/block/SignatureId;

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/SignatureId;->compareTo(Lcom/reandroid/archive/block/SignatureId;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 51
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 54
    check-cast p1, Lcom/reandroid/archive/block/SignatureId;

    .line 55
    iget p0, p0, Lcom/reandroid/archive/block/SignatureId;->id:I

    iget p1, p1, Lcom/reandroid/archive/block/SignatureId;->id:I

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public getId()I
    .locals 0

    .line 38
    iget p0, p0, Lcom/reandroid/archive/block/SignatureId;->id:I

    return p0
.end method

.method public hashCode()I
    .locals 0

    .line 63
    iget p0, p0, Lcom/reandroid/archive/block/SignatureId;->id:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public name()Ljava/lang/String;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/reandroid/archive/block/SignatureId;->name:Ljava/lang/String;

    return-object p0
.end method

.method public toFileName()Ljava/lang/String;
    .locals 2

    .line 41
    iget-object v0, p0, Lcom/reandroid/archive/block/SignatureId;->name:Ljava/lang/String;

    const-string v1, ".signature.info.bin"

    if-eqz v0, :cond_0

    .line 42
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/reandroid/archive/block/SignatureId;->name:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 44
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget p0, p0, Lcom/reandroid/archive/block/SignatureId;->id:I

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 67
    iget-object v0, p0, Lcom/reandroid/archive/block/SignatureId;->name:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    .line 71
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UNKNOWN("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/reandroid/archive/block/SignatureId;->id:I

    invoke-static {p0}, Lcom/reandroid/utils/HexUtil;->toHex8(I)Ljava/lang/String;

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
