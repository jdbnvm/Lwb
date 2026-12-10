.class public Lcom/reandroid/dex/common/MethodHandleType;
.super Ljava/lang/Object;
.source "MethodHandleType.java"

# interfaces
.implements Ljava/lang/Comparable;
.implements Lcom/reandroid/dex/smali/SmaliFormat;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/common/MethodHandleType;",
        ">;",
        "Lcom/reandroid/dex/smali/SmaliFormat;"
    }
.end annotation


# static fields
.field public static final INSTANCE_GET:Lcom/reandroid/dex/common/MethodHandleType;

.field public static final INSTANCE_PUT:Lcom/reandroid/dex/common/MethodHandleType;

.field public static final INVOKE_CONSTRUCTOR:Lcom/reandroid/dex/common/MethodHandleType;

.field public static final INVOKE_DIRECT:Lcom/reandroid/dex/common/MethodHandleType;

.field public static final INVOKE_INSTANCE:Lcom/reandroid/dex/common/MethodHandleType;

.field public static final INVOKE_INTERFACE:Lcom/reandroid/dex/common/MethodHandleType;

.field public static final INVOKE_STATIC:Lcom/reandroid/dex/common/MethodHandleType;

.field public static final STATIC_GET:Lcom/reandroid/dex/common/MethodHandleType;

.field public static final STATIC_PUT:Lcom/reandroid/dex/common/MethodHandleType;

.field private static final VALUES:[Lcom/reandroid/dex/common/MethodHandleType;

.field private static final nameMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/reandroid/dex/common/MethodHandleType;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final field:Z

.field private final name:Ljava/lang/String;

.field private final type:I


# direct methods
.method static constructor <clinit>()V
    .locals 12

    .line 44
    new-instance v0, Lcom/reandroid/dex/common/MethodHandleType;

    const/4 v9, 0x0

    const-string v1, "static-put"

    const/4 v2, 0x1

    invoke-direct {v0, v9, v1, v2}, Lcom/reandroid/dex/common/MethodHandleType;-><init>(ILjava/lang/String;Z)V

    sput-object v0, Lcom/reandroid/dex/common/MethodHandleType;->STATIC_PUT:Lcom/reandroid/dex/common/MethodHandleType;

    .line 45
    new-instance v1, Lcom/reandroid/dex/common/MethodHandleType;

    const-string v3, "static-get"

    invoke-direct {v1, v2, v3, v2}, Lcom/reandroid/dex/common/MethodHandleType;-><init>(ILjava/lang/String;Z)V

    sput-object v1, Lcom/reandroid/dex/common/MethodHandleType;->STATIC_GET:Lcom/reandroid/dex/common/MethodHandleType;

    move v3, v2

    .line 46
    new-instance v2, Lcom/reandroid/dex/common/MethodHandleType;

    const/4 v4, 0x2

    const-string v5, "instance-put"

    invoke-direct {v2, v4, v5, v3}, Lcom/reandroid/dex/common/MethodHandleType;-><init>(ILjava/lang/String;Z)V

    sput-object v2, Lcom/reandroid/dex/common/MethodHandleType;->INSTANCE_PUT:Lcom/reandroid/dex/common/MethodHandleType;

    move v4, v3

    .line 47
    new-instance v3, Lcom/reandroid/dex/common/MethodHandleType;

    const/4 v5, 0x3

    const-string v6, "instance-get"

    invoke-direct {v3, v5, v6, v4}, Lcom/reandroid/dex/common/MethodHandleType;-><init>(ILjava/lang/String;Z)V

    sput-object v3, Lcom/reandroid/dex/common/MethodHandleType;->INSTANCE_GET:Lcom/reandroid/dex/common/MethodHandleType;

    .line 48
    new-instance v4, Lcom/reandroid/dex/common/MethodHandleType;

    const/4 v5, 0x4

    const-string v6, "invoke-static"

    invoke-direct {v4, v5, v6, v9}, Lcom/reandroid/dex/common/MethodHandleType;-><init>(ILjava/lang/String;Z)V

    sput-object v4, Lcom/reandroid/dex/common/MethodHandleType;->INVOKE_STATIC:Lcom/reandroid/dex/common/MethodHandleType;

    .line 49
    new-instance v5, Lcom/reandroid/dex/common/MethodHandleType;

    const/4 v6, 0x5

    const-string v7, "invoke-instance"

    invoke-direct {v5, v6, v7, v9}, Lcom/reandroid/dex/common/MethodHandleType;-><init>(ILjava/lang/String;Z)V

    sput-object v5, Lcom/reandroid/dex/common/MethodHandleType;->INVOKE_INSTANCE:Lcom/reandroid/dex/common/MethodHandleType;

    .line 50
    new-instance v6, Lcom/reandroid/dex/common/MethodHandleType;

    const/4 v7, 0x6

    const-string v8, "invoke-constructor"

    invoke-direct {v6, v7, v8, v9}, Lcom/reandroid/dex/common/MethodHandleType;-><init>(ILjava/lang/String;Z)V

    sput-object v6, Lcom/reandroid/dex/common/MethodHandleType;->INVOKE_CONSTRUCTOR:Lcom/reandroid/dex/common/MethodHandleType;

    .line 51
    new-instance v7, Lcom/reandroid/dex/common/MethodHandleType;

    const/4 v8, 0x7

    const-string v10, "invoke-direct"

    invoke-direct {v7, v8, v10, v9}, Lcom/reandroid/dex/common/MethodHandleType;-><init>(ILjava/lang/String;Z)V

    sput-object v7, Lcom/reandroid/dex/common/MethodHandleType;->INVOKE_DIRECT:Lcom/reandroid/dex/common/MethodHandleType;

    .line 52
    new-instance v8, Lcom/reandroid/dex/common/MethodHandleType;

    const/16 v10, 0x8

    const-string v11, "invoke-interface"

    invoke-direct {v8, v10, v11, v9}, Lcom/reandroid/dex/common/MethodHandleType;-><init>(ILjava/lang/String;Z)V

    sput-object v8, Lcom/reandroid/dex/common/MethodHandleType;->INVOKE_INTERFACE:Lcom/reandroid/dex/common/MethodHandleType;

    .line 54
    filled-new-array/range {v0 .. v8}, [Lcom/reandroid/dex/common/MethodHandleType;

    move-result-object v0

    .line 65
    sput-object v0, Lcom/reandroid/dex/common/MethodHandleType;->VALUES:[Lcom/reandroid/dex/common/MethodHandleType;

    .line 67
    new-instance v1, Ljava/util/HashMap;

    const/16 v2, 0x9

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(I)V

    .line 68
    sput-object v1, Lcom/reandroid/dex/common/MethodHandleType;->nameMap:Ljava/util/Map;

    :goto_0
    if-ge v9, v2, :cond_0

    .line 70
    aget-object v3, v0, v9

    .line 71
    iget-object v4, v3, Lcom/reandroid/dex/common/MethodHandleType;->name:Ljava/lang/String;

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private constructor <init>(ILjava/lang/String;Z)V
    .locals 0

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    iput p1, p0, Lcom/reandroid/dex/common/MethodHandleType;->type:I

    .line 81
    iput-object p2, p0, Lcom/reandroid/dex/common/MethodHandleType;->name:Ljava/lang/String;

    .line 82
    iput-boolean p3, p0, Lcom/reandroid/dex/common/MethodHandleType;->field:Z

    return-void
.end method

.method public static get(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/common/MethodHandleType;
    .locals 2

    .line 140
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->available()I

    move-result v0

    const/16 v1, 0xa

    if-ge v0, v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 143
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 144
    invoke-static {p0}, Lcom/reandroid/dex/common/MethodHandleType;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/common/MethodHandleType;

    move-result-object v1

    .line 145
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    return-object v1
.end method

.method public static read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/common/MethodHandleType;
    .locals 4

    .line 150
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespaces()Z

    .line 151
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 152
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->getASCII(I)C

    move-result v1

    const/16 v2, 0x73

    const/4 v3, 0x0

    if-eq v1, v2, :cond_0

    const/16 v2, 0x69

    if-eq v1, v2, :cond_0

    return-object v3

    :cond_0
    const/16 v1, 0x40

    .line 156
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/SmaliReader;->indexOfBeforeLineEnd(C)I

    move-result v1

    if-gez v1, :cond_1

    return-object v3

    :cond_1
    sub-int/2addr v1, v0

    .line 160
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/SmaliReader;->readString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/dex/common/MethodHandleType;->valueOf(Ljava/lang/String;)Lcom/reandroid/dex/common/MethodHandleType;

    move-result-object v1

    if-nez v1, :cond_2

    .line 162
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    :cond_2
    return-object v1
.end method

.method public static startsWithHandleType(Lcom/reandroid/dex/smali/SmaliReader;)Z
    .locals 0

    .line 137
    invoke-static {p0}, Lcom/reandroid/dex/common/MethodHandleType;->get(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/common/MethodHandleType;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static valueOf(I)Lcom/reandroid/dex/common/MethodHandleType;
    .locals 1

    if-ltz p0, :cond_0

    const/16 v0, 0x9

    if-ge p0, v0, :cond_0

    .line 128
    sget-object v0, Lcom/reandroid/dex/common/MethodHandleType;->VALUES:[Lcom/reandroid/dex/common/MethodHandleType;

    aget-object p0, v0, p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/dex/common/MethodHandleType;
    .locals 1

    .line 133
    sget-object v0, Lcom/reandroid/dex/common/MethodHandleType;->nameMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/common/MethodHandleType;

    return-object p0
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 98
    invoke-virtual {p0}, Lcom/reandroid/dex/common/MethodHandleType;->name()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public compareTo(Lcom/reandroid/dex/common/MethodHandleType;)I
    .locals 0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-nez p1, :cond_1

    const/4 p0, -0x1

    return p0

    .line 109
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/common/MethodHandleType;->type()I

    move-result p0

    invoke-virtual {p1}, Lcom/reandroid/dex/common/MethodHandleType;->type()I

    move-result p1

    invoke-static {p0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 27
    check-cast p1, Lcom/reandroid/dex/common/MethodHandleType;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/common/MethodHandleType;->compareTo(Lcom/reandroid/dex/common/MethodHandleType;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public hashCode()I
    .locals 0

    .line 118
    iget p0, p0, Lcom/reandroid/dex/common/MethodHandleType;->type:I

    return p0
.end method

.method public isField()Z
    .locals 0

    .line 93
    iget-boolean p0, p0, Lcom/reandroid/dex/common/MethodHandleType;->field:Z

    return p0
.end method

.method public name()Ljava/lang/String;
    .locals 0

    .line 86
    iget-object p0, p0, Lcom/reandroid/dex/common/MethodHandleType;->name:Ljava/lang/String;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 123
    iget-object p0, p0, Lcom/reandroid/dex/common/MethodHandleType;->name:Ljava/lang/String;

    return-object p0
.end method

.method public type()I
    .locals 0

    .line 89
    iget p0, p0, Lcom/reandroid/dex/common/MethodHandleType;->type:I

    return p0
.end method
