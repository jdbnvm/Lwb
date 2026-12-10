.class public Lcom/reandroid/common/SymbolGenerationUtils;
.super Ljava/lang/Object;
.source "SymbolGenerationUtils.java"


# static fields
.field private static final GENERATOR:Lcom/reandroid/common/SymbolGenerator;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 33
    const-string v0, "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"

    .line 34
    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    .line 35
    new-instance v1, Lcom/reandroid/common/SymbolGenerator;

    const/16 v2, 0x1a

    const/16 v3, 0xa

    invoke-direct {v1, v0, v2, v3}, Lcom/reandroid/common/SymbolGenerator;-><init>([CII)V

    sput-object v1, Lcom/reandroid/common/SymbolGenerationUtils;->GENERATOR:Lcom/reandroid/common/SymbolGenerator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static generate(IZ)Ljava/lang/String;
    .locals 1

    .line 29
    sget-object v0, Lcom/reandroid/common/SymbolGenerationUtils;->GENERATOR:Lcom/reandroid/common/SymbolGenerator;

    invoke-virtual {v0, p0, p1}, Lcom/reandroid/common/SymbolGenerator;->generate(IZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static generateLowercase(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 23
    invoke-static {p0, v0}, Lcom/reandroid/common/SymbolGenerationUtils;->generate(IZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static generateMixedCase(I)Ljava/lang/String;
    .locals 1

    .line 26
    sget-object v0, Lcom/reandroid/common/SymbolGenerationUtils;->GENERATOR:Lcom/reandroid/common/SymbolGenerator;

    invoke-virtual {v0, p0}, Lcom/reandroid/common/SymbolGenerator;->generateMixedCase(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
