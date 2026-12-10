.class public Lcom/reandroid/dex/program/ProgramType;
.super Ljava/lang/Object;
.source "ProgramType.java"


# static fields
.field public static final DEX:Lcom/reandroid/dex/program/ProgramType;

.field public static final JAR:Lcom/reandroid/dex/program/ProgramType;

.field public static final KEY:Lcom/reandroid/dex/program/ProgramType;

.field public static final REFLECTION:Lcom/reandroid/dex/program/ProgramType;

.field public static final SMALI:Lcom/reandroid/dex/program/ProgramType;

.field public static final UNKNOWN:Lcom/reandroid/dex/program/ProgramType;


# instance fields
.field private final name:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 22
    new-instance v0, Lcom/reandroid/dex/program/ProgramType;

    const-string v1, "DEX"

    invoke-direct {v0, v1}, Lcom/reandroid/dex/program/ProgramType;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/program/ProgramType;->DEX:Lcom/reandroid/dex/program/ProgramType;

    .line 23
    new-instance v0, Lcom/reandroid/dex/program/ProgramType;

    const-string v1, "SMALI"

    invoke-direct {v0, v1}, Lcom/reandroid/dex/program/ProgramType;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/program/ProgramType;->SMALI:Lcom/reandroid/dex/program/ProgramType;

    .line 24
    new-instance v0, Lcom/reandroid/dex/program/ProgramType;

    const-string v1, "JAR"

    invoke-direct {v0, v1}, Lcom/reandroid/dex/program/ProgramType;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/program/ProgramType;->JAR:Lcom/reandroid/dex/program/ProgramType;

    .line 25
    new-instance v0, Lcom/reandroid/dex/program/ProgramType;

    const-string v1, "KEY"

    invoke-direct {v0, v1}, Lcom/reandroid/dex/program/ProgramType;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/program/ProgramType;->KEY:Lcom/reandroid/dex/program/ProgramType;

    .line 26
    new-instance v0, Lcom/reandroid/dex/program/ProgramType;

    const-string v1, "REFLECTION"

    invoke-direct {v0, v1}, Lcom/reandroid/dex/program/ProgramType;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/program/ProgramType;->REFLECTION:Lcom/reandroid/dex/program/ProgramType;

    .line 27
    new-instance v0, Lcom/reandroid/dex/program/ProgramType;

    const-string v1, "UNKNOWN"

    invoke-direct {v0, v1}, Lcom/reandroid/dex/program/ProgramType;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/program/ProgramType;->UNKNOWN:Lcom/reandroid/dex/program/ProgramType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/reandroid/dex/program/ProgramType;->name:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/dex/program/ProgramType;
    .locals 1

    .line 54
    invoke-static {p0}, Lcom/reandroid/utils/StringsUtil;->toUpperCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 55
    const-string v0, "DEX"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 56
    sget-object p0, Lcom/reandroid/dex/program/ProgramType;->DEX:Lcom/reandroid/dex/program/ProgramType;

    return-object p0

    .line 58
    :cond_0
    const-string v0, "SMALI"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 59
    sget-object p0, Lcom/reandroid/dex/program/ProgramType;->SMALI:Lcom/reandroid/dex/program/ProgramType;

    return-object p0

    .line 61
    :cond_1
    const-string v0, "JAR"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 62
    sget-object p0, Lcom/reandroid/dex/program/ProgramType;->JAR:Lcom/reandroid/dex/program/ProgramType;

    return-object p0

    .line 64
    :cond_2
    const-string v0, "KEY"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 65
    sget-object p0, Lcom/reandroid/dex/program/ProgramType;->KEY:Lcom/reandroid/dex/program/ProgramType;

    return-object p0

    .line 67
    :cond_3
    const-string v0, "REFLECTION"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    .line 68
    sget-object p0, Lcom/reandroid/dex/program/ProgramType;->REFLECTION:Lcom/reandroid/dex/program/ProgramType;

    return-object p0

    .line 70
    :cond_4
    sget-object p0, Lcom/reandroid/dex/program/ProgramType;->UNKNOWN:Lcom/reandroid/dex/program/ProgramType;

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

.method public hashCode()I
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/reandroid/dex/program/ProgramType;->name:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    return p0
.end method

.method public name()Ljava/lang/String;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/reandroid/dex/program/ProgramType;->name:Ljava/lang/String;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/reandroid/dex/program/ProgramType;->name:Ljava/lang/String;

    return-object p0
.end method
