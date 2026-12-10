.class public Lcom/reandroid/dex/common/AnnotationVisibility;
.super Lcom/reandroid/dex/common/Modifier;


# static fields
.field public static final BUILD:Lcom/reandroid/dex/common/AnnotationVisibility;

.field public static final RUNTIME:Lcom/reandroid/dex/common/AnnotationVisibility;

.field public static final SYSTEM:Lcom/reandroid/dex/common/AnnotationVisibility;

.field private static final VALUES:[Lcom/reandroid/dex/common/AnnotationVisibility;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/reandroid/dex/common/AnnotationVisibility;

    const/4 v1, 0x0

    const-string v2, "build"

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/common/AnnotationVisibility;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/common/AnnotationVisibility;->BUILD:Lcom/reandroid/dex/common/AnnotationVisibility;

    new-instance v1, Lcom/reandroid/dex/common/AnnotationVisibility;

    const/4 v2, 0x1

    const-string v3, "runtime"

    invoke-direct {v1, v2, v3}, Lcom/reandroid/dex/common/AnnotationVisibility;-><init>(ILjava/lang/String;)V

    sput-object v1, Lcom/reandroid/dex/common/AnnotationVisibility;->RUNTIME:Lcom/reandroid/dex/common/AnnotationVisibility;

    new-instance v2, Lcom/reandroid/dex/common/AnnotationVisibility;

    const/4 v3, 0x2

    const-string v4, "system"

    invoke-direct {v2, v3, v4}, Lcom/reandroid/dex/common/AnnotationVisibility;-><init>(ILjava/lang/String;)V

    sput-object v2, Lcom/reandroid/dex/common/AnnotationVisibility;->SYSTEM:Lcom/reandroid/dex/common/AnnotationVisibility;

    filled-new-array {v0, v1, v2}, [Lcom/reandroid/dex/common/AnnotationVisibility;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/common/AnnotationVisibility;->VALUES:[Lcom/reandroid/dex/common/AnnotationVisibility;

    return-void
.end method

.method private constructor <init>(ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/common/Modifier;-><init>(ILjava/lang/String;)V

    return-void
.end method

.method public static parse(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/common/AnnotationVisibility;
    .locals 2

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/smali/SmaliReader;->indexOfWhiteSpace()I

    move-result v1

    sub-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/SmaliReader;->readString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/reandroid/dex/common/AnnotationVisibility;->valueOf(Ljava/lang/String;)Lcom/reandroid/dex/common/AnnotationVisibility;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    :cond_0
    return-object v1
.end method

.method public static valueOf(I)Lcom/reandroid/dex/common/AnnotationVisibility;
    .locals 2

    if-ltz p0, :cond_0

    sget-object v0, Lcom/reandroid/dex/common/AnnotationVisibility;->VALUES:[Lcom/reandroid/dex/common/AnnotationVisibility;

    array-length v1, v0

    if-ge p0, v1, :cond_0

    aget-object p0, v0, p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/dex/common/AnnotationVisibility;
    .locals 1

    invoke-static {p0}, Lcom/reandroid/utils/StringsUtil;->toLowercase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "build"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lcom/reandroid/dex/common/AnnotationVisibility;->BUILD:Lcom/reandroid/dex/common/AnnotationVisibility;

    return-object p0

    :cond_0
    const-string v0, "runtime"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object p0, Lcom/reandroid/dex/common/AnnotationVisibility;->RUNTIME:Lcom/reandroid/dex/common/AnnotationVisibility;

    return-object p0

    :cond_1
    const-string v0, "system"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    sget-object p0, Lcom/reandroid/dex/common/AnnotationVisibility;->SYSTEM:Lcom/reandroid/dex/common/AnnotationVisibility;

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public isSet(I)Z
    .locals 0

    invoke-virtual {p0}, Lcom/reandroid/dex/common/AnnotationVisibility;->getValue()I

    move-result p0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
