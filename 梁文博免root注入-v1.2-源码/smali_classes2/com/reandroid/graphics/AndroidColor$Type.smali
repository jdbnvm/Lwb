.class public Lcom/reandroid/graphics/AndroidColor$Type;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/graphics/AndroidColor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Type"
.end annotation


# static fields
.field public static final ARGB4:Lcom/reandroid/graphics/AndroidColor$Type;

.field public static final ARGB8:Lcom/reandroid/graphics/AndroidColor$Type;

.field public static final RGB4:Lcom/reandroid/graphics/AndroidColor$Type;

.field public static final RGB8:Lcom/reandroid/graphics/AndroidColor$Type;


# instance fields
.field private final eightBit:Z

.field private final hasAlpha:Z

.field private final name:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/reandroid/graphics/AndroidColor$Type;

    const-string v1, "RGB4"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/reandroid/graphics/AndroidColor$Type;-><init>(Ljava/lang/String;ZZ)V

    sput-object v0, Lcom/reandroid/graphics/AndroidColor$Type;->RGB4:Lcom/reandroid/graphics/AndroidColor$Type;

    new-instance v0, Lcom/reandroid/graphics/AndroidColor$Type;

    const-string v1, "ARGB4"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3, v2}, Lcom/reandroid/graphics/AndroidColor$Type;-><init>(Ljava/lang/String;ZZ)V

    sput-object v0, Lcom/reandroid/graphics/AndroidColor$Type;->ARGB4:Lcom/reandroid/graphics/AndroidColor$Type;

    new-instance v0, Lcom/reandroid/graphics/AndroidColor$Type;

    const-string v1, "RGB8"

    invoke-direct {v0, v1, v2, v3}, Lcom/reandroid/graphics/AndroidColor$Type;-><init>(Ljava/lang/String;ZZ)V

    sput-object v0, Lcom/reandroid/graphics/AndroidColor$Type;->RGB8:Lcom/reandroid/graphics/AndroidColor$Type;

    new-instance v0, Lcom/reandroid/graphics/AndroidColor$Type;

    const-string v1, "ARGB8"

    invoke-direct {v0, v1, v3, v3}, Lcom/reandroid/graphics/AndroidColor$Type;-><init>(Ljava/lang/String;ZZ)V

    sput-object v0, Lcom/reandroid/graphics/AndroidColor$Type;->ARGB8:Lcom/reandroid/graphics/AndroidColor$Type;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ZZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/graphics/AndroidColor$Type;->name:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/reandroid/graphics/AndroidColor$Type;->hasAlpha:Z

    iput-boolean p3, p0, Lcom/reandroid/graphics/AndroidColor$Type;->eightBit:Z

    return-void
.end method

.method public static getFor(IIII)Lcom/reandroid/graphics/AndroidColor$Type;
    .locals 2

    sget-object v0, Lcom/reandroid/graphics/AndroidColor$Type;->RGB4:Lcom/reandroid/graphics/AndroidColor$Type;

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/reandroid/graphics/AndroidColor$Type;->fits(IIII)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lcom/reandroid/graphics/AndroidColor$Type;->ARGB4:Lcom/reandroid/graphics/AndroidColor$Type;

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/reandroid/graphics/AndroidColor$Type;->fits(IIII)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    :cond_1
    sget-object v0, Lcom/reandroid/graphics/AndroidColor$Type;->RGB8:Lcom/reandroid/graphics/AndroidColor$Type;

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/reandroid/graphics/AndroidColor$Type;->fits(IIII)Z

    move-result p0

    if-eqz p0, :cond_2

    return-object v0

    :cond_2
    sget-object p0, Lcom/reandroid/graphics/AndroidColor$Type;->ARGB8:Lcom/reandroid/graphics/AndroidColor$Type;

    return-object p0
.end method

.method public static valueOf(I)Lcom/reandroid/graphics/AndroidColor$Type;
    .locals 1

    const/4 v0, 0x4

    if-ne p0, v0, :cond_0

    sget-object p0, Lcom/reandroid/graphics/AndroidColor$Type;->RGB4:Lcom/reandroid/graphics/AndroidColor$Type;

    return-object p0

    :cond_0
    const/4 v0, 0x5

    if-ne p0, v0, :cond_1

    sget-object p0, Lcom/reandroid/graphics/AndroidColor$Type;->ARGB4:Lcom/reandroid/graphics/AndroidColor$Type;

    return-object p0

    :cond_1
    const/4 v0, 0x7

    if-ne p0, v0, :cond_2

    sget-object p0, Lcom/reandroid/graphics/AndroidColor$Type;->RGB8:Lcom/reandroid/graphics/AndroidColor$Type;

    return-object p0

    :cond_2
    const/16 v0, 0x9

    if-ne p0, v0, :cond_3

    sget-object p0, Lcom/reandroid/graphics/AndroidColor$Type;->ARGB8:Lcom/reandroid/graphics/AndroidColor$Type;

    return-object p0

    :cond_3
    const/4 p0, 0x0

    return-object p0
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

.method public fit(I)I
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor$Type;->mask()I

    move-result p0

    if-le p1, p0, :cond_0

    return p0

    :cond_0
    if-gez p1, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    return p1
.end method

.method public fits(IIII)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iget-boolean v1, p0, Lcom/reandroid/graphics/AndroidColor$Type;->hasAlpha:Z

    if-nez v1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor$Type;->mask()I

    move-result p0

    and-int v1, p1, p0

    if-ne v1, p1, :cond_1

    and-int/2addr p0, p2

    if-ne p0, p2, :cond_1

    if-ne p0, p3, :cond_1

    if-ne p0, p4, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method public hasAlpha()Z
    .locals 0

    iget-boolean p0, p0, Lcom/reandroid/graphics/AndroidColor$Type;->hasAlpha:Z

    return p0
.end method

.method public hashCode()I
    .locals 0

    iget-object p0, p0, Lcom/reandroid/graphics/AndroidColor$Type;->name:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    return p0
.end method

.method public isEightBit()Z
    .locals 0

    iget-boolean p0, p0, Lcom/reandroid/graphics/AndroidColor$Type;->eightBit:Z

    return p0
.end method

.method public mask()I
    .locals 0

    iget-boolean p0, p0, Lcom/reandroid/graphics/AndroidColor$Type;->eightBit:Z

    if-eqz p0, :cond_0

    const/16 p0, 0xff

    return p0

    :cond_0
    const/16 p0, 0xf

    return p0
.end method

.method public toEightBit()Lcom/reandroid/graphics/AndroidColor$Type;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor$Type;->isEightBit()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    sget-object v0, Lcom/reandroid/graphics/AndroidColor$Type;->RGB4:Lcom/reandroid/graphics/AndroidColor$Type;

    if-ne p0, v0, :cond_1

    sget-object p0, Lcom/reandroid/graphics/AndroidColor$Type;->RGB8:Lcom/reandroid/graphics/AndroidColor$Type;

    return-object p0

    :cond_1
    sget-object p0, Lcom/reandroid/graphics/AndroidColor$Type;->ARGB8:Lcom/reandroid/graphics/AndroidColor$Type;

    return-object p0
.end method

.method public toFourBit()Lcom/reandroid/graphics/AndroidColor$Type;
    .locals 1

    invoke-virtual {p0}, Lcom/reandroid/graphics/AndroidColor$Type;->isEightBit()Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    :cond_0
    sget-object v0, Lcom/reandroid/graphics/AndroidColor$Type;->RGB8:Lcom/reandroid/graphics/AndroidColor$Type;

    if-ne p0, v0, :cond_1

    sget-object p0, Lcom/reandroid/graphics/AndroidColor$Type;->RGB4:Lcom/reandroid/graphics/AndroidColor$Type;

    return-object p0

    :cond_1
    sget-object p0, Lcom/reandroid/graphics/AndroidColor$Type;->ARGB4:Lcom/reandroid/graphics/AndroidColor$Type;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/reandroid/graphics/AndroidColor$Type;->name:Ljava/lang/String;

    return-object p0
.end method
