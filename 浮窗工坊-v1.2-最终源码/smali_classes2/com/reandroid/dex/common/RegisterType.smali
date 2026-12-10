.class public Lcom/reandroid/dex/common/RegisterType;
.super Ljava/lang/Object;
.source "RegisterType.java"


# static fields
.field public static final READ:Lcom/reandroid/dex/common/RegisterType;

.field public static final RW:Lcom/reandroid/dex/common/RegisterType;

.field public static final WRITE:Lcom/reandroid/dex/common/RegisterType;


# instance fields
.field private final name:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 26
    new-instance v0, Lcom/reandroid/dex/common/RegisterType;

    const-string v1, "READ"

    invoke-direct {v0, v1}, Lcom/reandroid/dex/common/RegisterType;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/common/RegisterType;->READ:Lcom/reandroid/dex/common/RegisterType;

    .line 27
    new-instance v0, Lcom/reandroid/dex/common/RegisterType;

    const-string v1, "WRITE"

    invoke-direct {v0, v1}, Lcom/reandroid/dex/common/RegisterType;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/common/RegisterType;->WRITE:Lcom/reandroid/dex/common/RegisterType;

    .line 28
    new-instance v0, Lcom/reandroid/dex/common/RegisterType;

    const-string v1, "RW"

    invoke-direct {v0, v1}, Lcom/reandroid/dex/common/RegisterType;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/common/RegisterType;->RW:Lcom/reandroid/dex/common/RegisterType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/reandroid/dex/common/RegisterType;->name:Ljava/lang/String;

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

.method public hashCode()I
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/reandroid/dex/common/RegisterType;->name:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    return p0
.end method

.method public is(Lcom/reandroid/dex/common/RegisterType;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    if-eq p1, p0, :cond_1

    .line 41
    sget-object v1, Lcom/reandroid/dex/common/RegisterType;->RW:Lcom/reandroid/dex/common/RegisterType;

    if-eq p1, v1, :cond_1

    if-eq p0, v1, :cond_1

    return v0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/reandroid/dex/common/RegisterType;->name:Ljava/lang/String;

    return-object p0
.end method
