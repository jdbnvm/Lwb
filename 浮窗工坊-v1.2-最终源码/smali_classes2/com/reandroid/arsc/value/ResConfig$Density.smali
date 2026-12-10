.class public final Lcom/reandroid/arsc/value/ResConfig$Density;
.super Lcom/reandroid/arsc/value/ResConfig$Flag;
.source "ResConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/value/ResConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Density"
.end annotation


# static fields
.field public static final ANYDPI:Lcom/reandroid/arsc/value/ResConfig$Density;

.field public static final HDPI:Lcom/reandroid/arsc/value/ResConfig$Density;

.field public static final LDPI:Lcom/reandroid/arsc/value/ResConfig$Density;

.field public static final MASK:I = 0xffff

.field public static final MDPI:Lcom/reandroid/arsc/value/ResConfig$Density;

.field public static final NODPI:Lcom/reandroid/arsc/value/ResConfig$Density;

.field public static final TVDPI:Lcom/reandroid/arsc/value/ResConfig$Density;

.field public static final VALUES:[Lcom/reandroid/arsc/value/ResConfig$Density;

.field public static final XHDPI:Lcom/reandroid/arsc/value/ResConfig$Density;

.field public static final XXHDPI:Lcom/reandroid/arsc/value/ResConfig$Density;

.field public static final XXXHDPI:Lcom/reandroid/arsc/value/ResConfig$Density;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 745
    new-instance v0, Lcom/reandroid/arsc/value/ResConfig$Density;

    const-string v1, "ldpi"

    const/16 v2, 0x78

    invoke-direct {v0, v1, v2}, Lcom/reandroid/arsc/value/ResConfig$Density;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$Density;->LDPI:Lcom/reandroid/arsc/value/ResConfig$Density;

    .line 746
    new-instance v1, Lcom/reandroid/arsc/value/ResConfig$Density;

    const-string v2, "mdpi"

    const/16 v3, 0xa0

    invoke-direct {v1, v2, v3}, Lcom/reandroid/arsc/value/ResConfig$Density;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/reandroid/arsc/value/ResConfig$Density;->MDPI:Lcom/reandroid/arsc/value/ResConfig$Density;

    .line 747
    new-instance v2, Lcom/reandroid/arsc/value/ResConfig$Density;

    const-string v3, "tvdpi"

    const/16 v4, 0xd5

    invoke-direct {v2, v3, v4}, Lcom/reandroid/arsc/value/ResConfig$Density;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/reandroid/arsc/value/ResConfig$Density;->TVDPI:Lcom/reandroid/arsc/value/ResConfig$Density;

    .line 748
    new-instance v3, Lcom/reandroid/arsc/value/ResConfig$Density;

    const-string v4, "hdpi"

    const/16 v5, 0xf0

    invoke-direct {v3, v4, v5}, Lcom/reandroid/arsc/value/ResConfig$Density;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/reandroid/arsc/value/ResConfig$Density;->HDPI:Lcom/reandroid/arsc/value/ResConfig$Density;

    .line 749
    new-instance v4, Lcom/reandroid/arsc/value/ResConfig$Density;

    const-string v5, "xhdpi"

    const/16 v6, 0x140

    invoke-direct {v4, v5, v6}, Lcom/reandroid/arsc/value/ResConfig$Density;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/reandroid/arsc/value/ResConfig$Density;->XHDPI:Lcom/reandroid/arsc/value/ResConfig$Density;

    .line 750
    new-instance v5, Lcom/reandroid/arsc/value/ResConfig$Density;

    const-string v6, "xxhdpi"

    const/16 v7, 0x1e0

    invoke-direct {v5, v6, v7}, Lcom/reandroid/arsc/value/ResConfig$Density;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/reandroid/arsc/value/ResConfig$Density;->XXHDPI:Lcom/reandroid/arsc/value/ResConfig$Density;

    .line 751
    new-instance v6, Lcom/reandroid/arsc/value/ResConfig$Density;

    const-string v7, "xxxhdpi"

    const/16 v8, 0x280

    invoke-direct {v6, v7, v8}, Lcom/reandroid/arsc/value/ResConfig$Density;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lcom/reandroid/arsc/value/ResConfig$Density;->XXXHDPI:Lcom/reandroid/arsc/value/ResConfig$Density;

    .line 752
    new-instance v7, Lcom/reandroid/arsc/value/ResConfig$Density;

    const-string v8, "anydpi"

    const v9, 0xfffe

    invoke-direct {v7, v8, v9}, Lcom/reandroid/arsc/value/ResConfig$Density;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/reandroid/arsc/value/ResConfig$Density;->ANYDPI:Lcom/reandroid/arsc/value/ResConfig$Density;

    .line 753
    new-instance v8, Lcom/reandroid/arsc/value/ResConfig$Density;

    const-string v9, "nodpi"

    const v10, 0xffff

    invoke-direct {v8, v9, v10}, Lcom/reandroid/arsc/value/ResConfig$Density;-><init>(Ljava/lang/String;I)V

    sput-object v8, Lcom/reandroid/arsc/value/ResConfig$Density;->NODPI:Lcom/reandroid/arsc/value/ResConfig$Density;

    .line 755
    filled-new-array/range {v0 .. v8}, [Lcom/reandroid/arsc/value/ResConfig$Density;

    move-result-object v0

    sput-object v0, Lcom/reandroid/arsc/value/ResConfig$Density;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Density;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 766
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/value/ResConfig$Flag;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromQualifiers(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Density;
    .locals 1

    .line 799
    const-string v0, "\\s*-\\s*"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/ResConfig$Density;->fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Density;

    move-result-object p0

    return-object p0
.end method

.method public static fromQualifiers([Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Density;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/4 v1, 0x0

    .line 805
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_2

    .line 806
    aget-object v2, p0, v1

    invoke-static {v2}, Lcom/reandroid/arsc/value/ResConfig$Density;->valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Density;

    move-result-object v2

    if-nez v2, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 810
    :cond_1
    aput-object v0, p0, v1

    return-object v2

    :cond_2
    return-object v0
.end method

.method public static update(Lcom/reandroid/arsc/value/ResConfig$Density;I)I
    .locals 1

    const v0, 0xffff

    .line 816
    invoke-static {v0, p0, p1}, Lcom/reandroid/arsc/value/ResConfig$Flag;->update(ILcom/reandroid/arsc/value/ResConfig$Flag;I)I

    move-result p0

    return p0
.end method

.method public static valueOf(I)Lcom/reandroid/arsc/value/ResConfig$Density;
    .locals 3

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 772
    :cond_0
    sget-object v0, Lcom/reandroid/arsc/value/ResConfig$Density;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Density;

    const v1, 0xffff

    invoke-static {v0, v1, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;II)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/value/ResConfig$Density;

    if-nez v0, :cond_1

    and-int/2addr p0, v1

    .line 775
    new-instance v0, Lcom/reandroid/arsc/value/ResConfig$Density;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "dpi"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/reandroid/arsc/value/ResConfig$Density;-><init>(Ljava/lang/String;I)V

    :cond_1
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Density;
    .locals 4

    if-eqz p0, :cond_2

    .line 780
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_2

    .line 783
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    .line 784
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2d

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    .line 785
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 787
    :cond_0
    sget-object v1, Lcom/reandroid/arsc/value/ResConfig$Density;->VALUES:[Lcom/reandroid/arsc/value/ResConfig$Density;

    invoke-static {v1, p0}, Lcom/reandroid/arsc/value/ResConfig$Flag;->valueOf([Lcom/reandroid/arsc/value/ResConfig$Flag;Ljava/lang/String;)Lcom/reandroid/arsc/value/ResConfig$Flag;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/ResConfig$Density;

    if-nez v1, :cond_1

    .line 788
    const-string v2, "dpi"

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 789
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x3

    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 791
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    .line 792
    new-instance v0, Lcom/reandroid/arsc/value/ResConfig$Density;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2, p0}, Lcom/reandroid/arsc/value/ResConfig$Density;-><init>(Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    :cond_1
    return-object v1

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method
