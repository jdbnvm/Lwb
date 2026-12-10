.class public interface abstract Lcom/reandroid/common/IntegerArray;
.super Ljava/lang/Object;
.source "IntegerArray.java"


# static fields
.field public static final EMPTY:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 156
    new-array v0, v0, [I

    sput-object v0, Lcom/reandroid/common/IntegerArray;->EMPTY:[I

    return-void
.end method

.method public static equals(Lcom/reandroid/common/IntegerArray;Lcom/reandroid/common/IntegerArray;)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 104
    :cond_0
    invoke-static {p0}, Lcom/reandroid/common/IntegerArray;->isEmpty(Lcom/reandroid/common/IntegerArray;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 105
    invoke-static {p1}, Lcom/reandroid/common/IntegerArray;->isEmpty(Lcom/reandroid/common/IntegerArray;)Z

    move-result p0

    return p0

    .line 107
    :cond_1
    invoke-static {p1}, Lcom/reandroid/common/IntegerArray;->isEmpty(Lcom/reandroid/common/IntegerArray;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 108
    invoke-static {p0}, Lcom/reandroid/common/IntegerArray;->isEmpty(Lcom/reandroid/common/IntegerArray;)Z

    move-result p0

    return p0

    .line 110
    :cond_2
    invoke-interface {p0}, Lcom/reandroid/common/IntegerArray;->size()I

    move-result v1

    .line 111
    invoke-interface {p1}, Lcom/reandroid/common/IntegerArray;->size()I

    move-result v2

    const/4 v3, 0x0

    if-eq v1, v2, :cond_3

    return v3

    :cond_3
    move v2, v3

    :goto_0
    if-ge v2, v1, :cond_5

    .line 115
    invoke-interface {p0, v2}, Lcom/reandroid/common/IntegerArray;->get(I)I

    move-result v4

    invoke-interface {p1, v2}, Lcom/reandroid/common/IntegerArray;->get(I)I

    move-result v5

    if-eq v4, v5, :cond_4

    return v3

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    return v0
.end method

.method public static hashCode(Lcom/reandroid/common/IntegerArray;)I
    .locals 4

    .line 90
    invoke-static {p0}, Lcom/reandroid/common/IntegerArray;->isEmpty(Lcom/reandroid/common/IntegerArray;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 94
    :cond_0
    invoke-interface {p0}, Lcom/reandroid/common/IntegerArray;->size()I

    move-result v0

    const/4 v2, 0x1

    :goto_0
    if-ge v1, v0, :cond_1

    .line 96
    invoke-interface {p0, v1}, Lcom/reandroid/common/IntegerArray;->get(I)I

    move-result v3

    mul-int/lit8 v3, v3, 0x1f

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method public static isEmpty(Lcom/reandroid/common/IntegerArray;)Z
    .locals 0

    if-eqz p0, :cond_0

    .line 153
    invoke-interface {p0}, Lcom/reandroid/common/IntegerArray;->size()I

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static isEmpty([I)Z
    .locals 0

    if-eqz p0, :cond_0

    .line 150
    array-length p0, p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static subArray(Lcom/reandroid/common/IntegerArray;II)Lcom/reandroid/common/IntegerArray;
    .locals 1

    .line 122
    invoke-static {p0}, Lcom/reandroid/common/IntegerArray;->isEmpty(Lcom/reandroid/common/IntegerArray;)Z

    move-result v0

    if-nez v0, :cond_0

    if-nez p1, :cond_1

    .line 125
    invoke-interface {p0}, Lcom/reandroid/common/IntegerArray;->size()I

    move-result v0

    if-ne p2, v0, :cond_1

    :cond_0
    return-object p0

    .line 128
    :cond_1
    new-instance v0, Lcom/reandroid/common/IntegerArray$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/reandroid/common/IntegerArray$1;-><init>(Lcom/reandroid/common/IntegerArray;II)V

    return-object v0
.end method

.method public static toArray(Lcom/reandroid/common/IntegerArray;)[I
    .locals 4

    .line 28
    invoke-static {p0}, Lcom/reandroid/common/IntegerArray;->isEmpty(Lcom/reandroid/common/IntegerArray;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 29
    sget-object p0, Lcom/reandroid/common/IntegerArray;->EMPTY:[I

    return-object p0

    .line 31
    :cond_0
    invoke-interface {p0}, Lcom/reandroid/common/IntegerArray;->size()I

    move-result v0

    .line 32
    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 34
    invoke-interface {p0, v2}, Lcom/reandroid/common/IntegerArray;->get(I)I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public static toString(Lcom/reandroid/common/IntegerArray;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    const/16 v1, 0xa

    .line 39
    invoke-static {p0, v0, v0, v1}, Lcom/reandroid/common/IntegerArray;->toString(Lcom/reandroid/common/IntegerArray;ZII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toString(Lcom/reandroid/common/IntegerArray;I)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    const/16 v1, 0xa

    .line 45
    invoke-static {p0, v0, p1, v1}, Lcom/reandroid/common/IntegerArray;->toString(Lcom/reandroid/common/IntegerArray;ZII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toString(Lcom/reandroid/common/IntegerArray;Z)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    const/16 v1, 0xa

    .line 42
    invoke-static {p0, p1, v0, v1}, Lcom/reandroid/common/IntegerArray;->toString(Lcom/reandroid/common/IntegerArray;ZII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toString(Lcom/reandroid/common/IntegerArray;ZI)Ljava/lang/String;
    .locals 1

    const/16 v0, 0xa

    .line 48
    invoke-static {p0, p1, p2, v0}, Lcom/reandroid/common/IntegerArray;->toString(Lcom/reandroid/common/IntegerArray;ZII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toString(Lcom/reandroid/common/IntegerArray;ZII)Ljava/lang/String;
    .locals 4

    if-nez p0, :cond_0

    .line 52
    const-string p0, "null"

    return-object p0

    .line 54
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "size="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 56
    invoke-interface {p0}, Lcom/reandroid/common/IntegerArray;->size()I

    move-result v1

    sub-int/2addr v1, p2

    .line 57
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-lez p2, :cond_1

    .line 59
    const-string v2, ", start="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_1
    if-gt v1, p3, :cond_2

    move p3, v1

    :cond_2
    const/4 p2, 0x0

    :goto_0
    if-ge p2, p3, :cond_5

    if-nez p2, :cond_3

    .line 68
    const-string v2, " ["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 70
    :cond_3
    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    :goto_1
    invoke-interface {p0, p2}, Lcom/reandroid/common/IntegerArray;->get(I)I

    move-result v2

    if-eqz p1, :cond_4

    const/4 v3, 0x2

    .line 74
    invoke-static {v2, v3}, Lcom/reandroid/utils/HexUtil;->toHex(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 76
    :cond_4
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :goto_2
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_5
    if-le v1, p3, :cond_6

    .line 80
    const-string p0, ", +"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-int p0, v1, p3

    .line 81
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 82
    const-string p0, " more"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    if-lez v1, :cond_7

    const/16 p0, 0x5d

    .line 85
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 87
    :cond_7
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public abstract get(I)I
.end method

.method public abstract put(II)V
.end method

.method public abstract setSize(I)V
.end method

.method public abstract size()I
.end method
