.class public Lcom/reandroid/dex/common/OperandType;
.super Ljava/lang/Object;
.source "OperandType.java"


# static fields
.field public static final CALL_SITE:Lcom/reandroid/dex/common/OperandType;

.field public static final DECIMAL:Lcom/reandroid/dex/common/OperandType;

.field public static final FIELD:Lcom/reandroid/dex/common/OperandType;

.field public static final HEX:Lcom/reandroid/dex/common/OperandType;

.field public static final LABEL:Lcom/reandroid/dex/common/OperandType;

.field public static final METHOD:Lcom/reandroid/dex/common/OperandType;

.field public static final METHOD_AND_PROTO:Lcom/reandroid/dex/common/OperandType;

.field public static final METHOD_HANDLE:Lcom/reandroid/dex/common/OperandType;

.field public static final NONE:Lcom/reandroid/dex/common/OperandType;

.field public static final PROTO:Lcom/reandroid/dex/common/OperandType;

.field public static final STRING:Lcom/reandroid/dex/common/OperandType;

.field public static final TYPE:Lcom/reandroid/dex/common/OperandType;


# instance fields
.field private final name:Ljava/lang/String;

.field private final sectionType:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "+",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation
.end field

.field private final sectionType2:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "+",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 37
    new-instance v0, Lcom/reandroid/dex/common/OperandType;

    const-string v1, "NONE"

    invoke-direct {v0, v1}, Lcom/reandroid/dex/common/OperandType;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/common/OperandType;->NONE:Lcom/reandroid/dex/common/OperandType;

    .line 38
    new-instance v0, Lcom/reandroid/dex/common/OperandType;

    const-string v1, "HEX"

    invoke-direct {v0, v1}, Lcom/reandroid/dex/common/OperandType;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/common/OperandType;->HEX:Lcom/reandroid/dex/common/OperandType;

    .line 39
    new-instance v0, Lcom/reandroid/dex/common/OperandType;

    const-string v1, "DECIMAL"

    invoke-direct {v0, v1}, Lcom/reandroid/dex/common/OperandType;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/common/OperandType;->DECIMAL:Lcom/reandroid/dex/common/OperandType;

    .line 40
    new-instance v0, Lcom/reandroid/dex/common/OperandType;

    const-string v1, "LABEL"

    invoke-direct {v0, v1}, Lcom/reandroid/dex/common/OperandType;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/common/OperandType;->LABEL:Lcom/reandroid/dex/common/OperandType;

    .line 41
    new-instance v0, Lcom/reandroid/dex/common/OperandType;

    const-string v1, "STRING"

    sget-object v2, Lcom/reandroid/dex/sections/SectionType;->STRING_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/common/OperandType;-><init>(Ljava/lang/String;Lcom/reandroid/dex/sections/SectionType;)V

    sput-object v0, Lcom/reandroid/dex/common/OperandType;->STRING:Lcom/reandroid/dex/common/OperandType;

    .line 42
    new-instance v0, Lcom/reandroid/dex/common/OperandType;

    const-string v1, "TYPE"

    sget-object v2, Lcom/reandroid/dex/sections/SectionType;->TYPE_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/common/OperandType;-><init>(Ljava/lang/String;Lcom/reandroid/dex/sections/SectionType;)V

    sput-object v0, Lcom/reandroid/dex/common/OperandType;->TYPE:Lcom/reandroid/dex/common/OperandType;

    .line 43
    new-instance v0, Lcom/reandroid/dex/common/OperandType;

    const-string v1, "FIELD"

    sget-object v2, Lcom/reandroid/dex/sections/SectionType;->FIELD_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/common/OperandType;-><init>(Ljava/lang/String;Lcom/reandroid/dex/sections/SectionType;)V

    sput-object v0, Lcom/reandroid/dex/common/OperandType;->FIELD:Lcom/reandroid/dex/common/OperandType;

    .line 44
    new-instance v0, Lcom/reandroid/dex/common/OperandType;

    const-string v1, "PROTO"

    sget-object v2, Lcom/reandroid/dex/sections/SectionType;->PROTO_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/common/OperandType;-><init>(Ljava/lang/String;Lcom/reandroid/dex/sections/SectionType;)V

    sput-object v0, Lcom/reandroid/dex/common/OperandType;->PROTO:Lcom/reandroid/dex/common/OperandType;

    .line 45
    new-instance v0, Lcom/reandroid/dex/common/OperandType;

    const-string v1, "METHOD"

    sget-object v2, Lcom/reandroid/dex/sections/SectionType;->METHOD_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/common/OperandType;-><init>(Ljava/lang/String;Lcom/reandroid/dex/sections/SectionType;)V

    sput-object v0, Lcom/reandroid/dex/common/OperandType;->METHOD:Lcom/reandroid/dex/common/OperandType;

    .line 46
    new-instance v0, Lcom/reandroid/dex/common/OperandType;

    const-string v1, "METHOD_HANDLE"

    sget-object v2, Lcom/reandroid/dex/sections/SectionType;->METHOD_HANDLE:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/common/OperandType;-><init>(Ljava/lang/String;Lcom/reandroid/dex/sections/SectionType;)V

    sput-object v0, Lcom/reandroid/dex/common/OperandType;->METHOD_HANDLE:Lcom/reandroid/dex/common/OperandType;

    .line 47
    new-instance v0, Lcom/reandroid/dex/common/OperandType;

    const-string v1, "CALL_SITE"

    sget-object v2, Lcom/reandroid/dex/sections/SectionType;->CALL_SITE_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/common/OperandType;-><init>(Ljava/lang/String;Lcom/reandroid/dex/sections/SectionType;)V

    sput-object v0, Lcom/reandroid/dex/common/OperandType;->CALL_SITE:Lcom/reandroid/dex/common/OperandType;

    .line 48
    new-instance v0, Lcom/reandroid/dex/common/OperandType;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->METHOD_ID:Lcom/reandroid/dex/sections/SectionType;

    sget-object v2, Lcom/reandroid/dex/sections/SectionType;->PROTO_ID:Lcom/reandroid/dex/sections/SectionType;

    const-string v3, "METHOD_AND_PROTO"

    invoke-direct {v0, v3, v1, v2}, Lcom/reandroid/dex/common/OperandType;-><init>(Ljava/lang/String;Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/sections/SectionType;)V

    sput-object v0, Lcom/reandroid/dex/common/OperandType;->METHOD_AND_PROTO:Lcom/reandroid/dex/common/OperandType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 56
    invoke-direct {p0, p1, v0, v0}, Lcom/reandroid/dex/common/OperandType;-><init>(Ljava/lang/String;Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/sections/SectionType;)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Lcom/reandroid/dex/sections/SectionType;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/reandroid/dex/sections/SectionType<",
            "+",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 59
    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/dex/common/OperandType;-><init>(Ljava/lang/String;Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/sections/SectionType;)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/sections/SectionType;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/reandroid/dex/sections/SectionType<",
            "+",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;",
            "Lcom/reandroid/dex/sections/SectionType<",
            "+",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;)V"
        }
    .end annotation

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iput-object p1, p0, Lcom/reandroid/dex/common/OperandType;->name:Ljava/lang/String;

    .line 64
    iput-object p2, p0, Lcom/reandroid/dex/common/OperandType;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    .line 65
    iput-object p3, p0, Lcom/reandroid/dex/common/OperandType;->sectionType2:Lcom/reandroid/dex/sections/SectionType;

    return-void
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

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "+",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 69
    iget-object p0, p0, Lcom/reandroid/dex/common/OperandType;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public getSectionType2()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "+",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 72
    iget-object p0, p0, Lcom/reandroid/dex/common/OperandType;->sectionType2:Lcom/reandroid/dex/sections/SectionType;

    return-object p0
.end method

.method public hasSectionId()Z
    .locals 0

    .line 75
    iget-object p0, p0, Lcom/reandroid/dex/common/OperandType;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasSectionId2()Z
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/reandroid/dex/common/OperandType;->sectionType2:Lcom/reandroid/dex/sections/SectionType;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hashCode()I
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/reandroid/dex/common/OperandType;->name:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 91
    iget-object p0, p0, Lcom/reandroid/dex/common/OperandType;->name:Ljava/lang/String;

    return-object p0
.end method
