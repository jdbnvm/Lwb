.class public Lcom/reandroid/dex/debug/DebugElementType;
.super Ljava/lang/Object;
.source "DebugElementType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/debug/DebugElementBlock;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final ADVANCE_LINE:Lcom/reandroid/dex/debug/DebugElementType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "Lcom/reandroid/dex/debug/DebugAdvanceLine;",
            ">;"
        }
    .end annotation
.end field

.field public static final ADVANCE_PC:Lcom/reandroid/dex/debug/DebugElementType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "Lcom/reandroid/dex/debug/DebugAdvancePc;",
            ">;"
        }
    .end annotation
.end field

.field public static final END_LOCAL:Lcom/reandroid/dex/debug/DebugElementType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "Lcom/reandroid/dex/debug/DebugEndLocalBlock;",
            ">;"
        }
    .end annotation
.end field

.field public static final END_SEQUENCE:Lcom/reandroid/dex/debug/DebugElementType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "Lcom/reandroid/dex/debug/DebugEndSequence;",
            ">;"
        }
    .end annotation
.end field

.field public static final EPILOGUE:Lcom/reandroid/dex/debug/DebugElementType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "Lcom/reandroid/dex/debug/DebugEpilogueBlock;",
            ">;"
        }
    .end annotation
.end field

.field public static final LINE_NUMBER:Lcom/reandroid/dex/debug/DebugElementType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "Lcom/reandroid/dex/debug/DebugLineNumberBlock;",
            ">;"
        }
    .end annotation
.end field

.field public static final PROLOGUE:Lcom/reandroid/dex/debug/DebugElementType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "Lcom/reandroid/dex/debug/DebugPrologueBlock;",
            ">;"
        }
    .end annotation
.end field

.field public static final RESTART_LOCAL:Lcom/reandroid/dex/debug/DebugElementType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "Lcom/reandroid/dex/debug/DebugRestartLocalBlock;",
            ">;"
        }
    .end annotation
.end field

.field public static final SET_SOURCE_FILE:Lcom/reandroid/dex/debug/DebugElementType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "Lcom/reandroid/dex/debug/DebugSetSourceFileBlock;",
            ">;"
        }
    .end annotation
.end field

.field public static final START_LOCAL:Lcom/reandroid/dex/debug/DebugElementType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "Lcom/reandroid/dex/debug/DebugStartLocalBlock;",
            ">;"
        }
    .end annotation
.end field

.field public static final START_LOCAL_EXTENDED:Lcom/reandroid/dex/debug/DebugElementType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "Lcom/reandroid/dex/debug/DebugStartLocalExtended;",
            ">;"
        }
    .end annotation
.end field

.field public static final VALUES:[Lcom/reandroid/dex/debug/DebugElementType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "*>;"
        }
    .end annotation
.end field


# instance fields
.field private final blockCreator:Lcom/reandroid/arsc/base/BlockCreator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/BlockCreator<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final directive:Lcom/reandroid/dex/smali/SmaliDirective;

.field private final flag:I

.field private final name:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const/16 v0, 0xb

    .line 43
    new-array v0, v0, [Lcom/reandroid/dex/debug/DebugElementType;

    sput-object v0, Lcom/reandroid/dex/debug/DebugElementType;->VALUES:[Lcom/reandroid/dex/debug/DebugElementType;

    .line 45
    new-instance v1, Lcom/reandroid/dex/debug/DebugElementType;

    new-instance v2, Lcom/reandroid/dex/debug/DebugElementType$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/reandroid/dex/debug/DebugElementType$$ExternalSyntheticLambda0;-><init>()V

    const-string v3, "END_SEQUENCE"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v4, v2}, Lcom/reandroid/dex/debug/DebugElementType;-><init>(Ljava/lang/String;ILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v1, Lcom/reandroid/dex/debug/DebugElementType;->END_SEQUENCE:Lcom/reandroid/dex/debug/DebugElementType;

    .line 47
    aput-object v1, v0, v4

    .line 49
    new-instance v1, Lcom/reandroid/dex/debug/DebugElementType;

    new-instance v2, Lcom/reandroid/dex/debug/DebugElementType$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Lcom/reandroid/dex/debug/DebugElementType$$ExternalSyntheticLambda3;-><init>()V

    const-string v3, "ADVANCE_PC"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v2}, Lcom/reandroid/dex/debug/DebugElementType;-><init>(Ljava/lang/String;ILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v1, Lcom/reandroid/dex/debug/DebugElementType;->ADVANCE_PC:Lcom/reandroid/dex/debug/DebugElementType;

    .line 51
    aput-object v1, v0, v4

    .line 53
    new-instance v1, Lcom/reandroid/dex/debug/DebugElementType;

    new-instance v2, Lcom/reandroid/dex/debug/DebugElementType$$ExternalSyntheticLambda4;

    invoke-direct {v2}, Lcom/reandroid/dex/debug/DebugElementType$$ExternalSyntheticLambda4;-><init>()V

    const-string v3, "ADVANCE_LINE"

    const/4 v4, 0x2

    invoke-direct {v1, v3, v4, v2}, Lcom/reandroid/dex/debug/DebugElementType;-><init>(Ljava/lang/String;ILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v1, Lcom/reandroid/dex/debug/DebugElementType;->ADVANCE_LINE:Lcom/reandroid/dex/debug/DebugElementType;

    .line 55
    aput-object v1, v0, v4

    .line 57
    new-instance v1, Lcom/reandroid/dex/debug/DebugElementType;

    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->LOCAL:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v3, Lcom/reandroid/dex/debug/DebugElementType$$ExternalSyntheticLambda5;

    invoke-direct {v3}, Lcom/reandroid/dex/debug/DebugElementType$$ExternalSyntheticLambda5;-><init>()V

    const-string v4, "START_LOCAL"

    const/4 v5, 0x3

    invoke-direct {v1, v4, v2, v5, v3}, Lcom/reandroid/dex/debug/DebugElementType;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliDirective;ILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v1, Lcom/reandroid/dex/debug/DebugElementType;->START_LOCAL:Lcom/reandroid/dex/debug/DebugElementType;

    .line 59
    aput-object v1, v0, v5

    .line 61
    new-instance v1, Lcom/reandroid/dex/debug/DebugElementType;

    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->LOCAL:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v3, Lcom/reandroid/dex/debug/DebugElementType$$ExternalSyntheticLambda6;

    invoke-direct {v3}, Lcom/reandroid/dex/debug/DebugElementType$$ExternalSyntheticLambda6;-><init>()V

    const-string v4, "START_LOCAL_EXTENDED"

    const/4 v5, 0x4

    invoke-direct {v1, v4, v2, v5, v3}, Lcom/reandroid/dex/debug/DebugElementType;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliDirective;ILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v1, Lcom/reandroid/dex/debug/DebugElementType;->START_LOCAL_EXTENDED:Lcom/reandroid/dex/debug/DebugElementType;

    .line 63
    aput-object v1, v0, v5

    .line 65
    new-instance v1, Lcom/reandroid/dex/debug/DebugElementType;

    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->END_LOCAL:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v3, Lcom/reandroid/dex/debug/DebugElementType$$ExternalSyntheticLambda7;

    invoke-direct {v3}, Lcom/reandroid/dex/debug/DebugElementType$$ExternalSyntheticLambda7;-><init>()V

    const-string v4, "END_LOCAL"

    const/4 v5, 0x5

    invoke-direct {v1, v4, v2, v5, v3}, Lcom/reandroid/dex/debug/DebugElementType;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliDirective;ILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v1, Lcom/reandroid/dex/debug/DebugElementType;->END_LOCAL:Lcom/reandroid/dex/debug/DebugElementType;

    .line 67
    aput-object v1, v0, v5

    .line 69
    new-instance v1, Lcom/reandroid/dex/debug/DebugElementType;

    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->RESTART_LOCAL:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v3, Lcom/reandroid/dex/debug/DebugElementType$$ExternalSyntheticLambda8;

    invoke-direct {v3}, Lcom/reandroid/dex/debug/DebugElementType$$ExternalSyntheticLambda8;-><init>()V

    const-string v4, "RESTART_LOCAL"

    const/4 v5, 0x6

    invoke-direct {v1, v4, v2, v5, v3}, Lcom/reandroid/dex/debug/DebugElementType;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliDirective;ILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v1, Lcom/reandroid/dex/debug/DebugElementType;->RESTART_LOCAL:Lcom/reandroid/dex/debug/DebugElementType;

    .line 71
    aput-object v1, v0, v5

    .line 73
    new-instance v1, Lcom/reandroid/dex/debug/DebugElementType;

    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->PROLOGUE:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v3, Lcom/reandroid/dex/debug/DebugElementType$$ExternalSyntheticLambda9;

    invoke-direct {v3}, Lcom/reandroid/dex/debug/DebugElementType$$ExternalSyntheticLambda9;-><init>()V

    const-string v4, "PROLOGUE"

    const/4 v5, 0x7

    invoke-direct {v1, v4, v2, v5, v3}, Lcom/reandroid/dex/debug/DebugElementType;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliDirective;ILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v1, Lcom/reandroid/dex/debug/DebugElementType;->PROLOGUE:Lcom/reandroid/dex/debug/DebugElementType;

    .line 75
    aput-object v1, v0, v5

    .line 77
    new-instance v1, Lcom/reandroid/dex/debug/DebugElementType;

    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->EPILOGUE:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v3, Lcom/reandroid/dex/debug/DebugElementType$$ExternalSyntheticLambda10;

    invoke-direct {v3}, Lcom/reandroid/dex/debug/DebugElementType$$ExternalSyntheticLambda10;-><init>()V

    const-string v4, "EPILOGUE"

    const/16 v5, 0x8

    invoke-direct {v1, v4, v2, v5, v3}, Lcom/reandroid/dex/debug/DebugElementType;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliDirective;ILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v1, Lcom/reandroid/dex/debug/DebugElementType;->EPILOGUE:Lcom/reandroid/dex/debug/DebugElementType;

    .line 79
    aput-object v1, v0, v5

    .line 81
    new-instance v1, Lcom/reandroid/dex/debug/DebugElementType;

    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->SET_SOURCE_FILE:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v3, Lcom/reandroid/dex/debug/DebugElementType$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lcom/reandroid/dex/debug/DebugElementType$$ExternalSyntheticLambda1;-><init>()V

    const-string v4, "SET_SOURCE_FILE"

    const/16 v5, 0x9

    invoke-direct {v1, v4, v2, v5, v3}, Lcom/reandroid/dex/debug/DebugElementType;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliDirective;ILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v1, Lcom/reandroid/dex/debug/DebugElementType;->SET_SOURCE_FILE:Lcom/reandroid/dex/debug/DebugElementType;

    .line 83
    aput-object v1, v0, v5

    .line 85
    new-instance v1, Lcom/reandroid/dex/debug/DebugElementType;

    sget-object v2, Lcom/reandroid/dex/smali/SmaliDirective;->LINE:Lcom/reandroid/dex/smali/SmaliDirective;

    new-instance v3, Lcom/reandroid/dex/debug/DebugElementType$$ExternalSyntheticLambda2;

    invoke-direct {v3}, Lcom/reandroid/dex/debug/DebugElementType$$ExternalSyntheticLambda2;-><init>()V

    const-string v4, "LINE_NUMBER"

    const/16 v5, 0xa

    invoke-direct {v1, v4, v2, v5, v3}, Lcom/reandroid/dex/debug/DebugElementType;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliDirective;ILcom/reandroid/arsc/base/BlockCreator;)V

    sput-object v1, Lcom/reandroid/dex/debug/DebugElementType;->LINE_NUMBER:Lcom/reandroid/dex/debug/DebugElementType;

    .line 87
    aput-object v1, v0, v5

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILcom/reandroid/arsc/base/BlockCreator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Lcom/reandroid/arsc/base/BlockCreator<",
            "TT;>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 102
    invoke-direct {p0, p1, v0, p2, p3}, Lcom/reandroid/dex/debug/DebugElementType;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliDirective;ILcom/reandroid/arsc/base/BlockCreator;)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliDirective;ILcom/reandroid/arsc/base/BlockCreator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/reandroid/dex/smali/SmaliDirective;",
            "I",
            "Lcom/reandroid/arsc/base/BlockCreator<",
            "TT;>;)V"
        }
    .end annotation

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    iput-object p1, p0, Lcom/reandroid/dex/debug/DebugElementType;->name:Ljava/lang/String;

    .line 97
    iput-object p2, p0, Lcom/reandroid/dex/debug/DebugElementType;->directive:Lcom/reandroid/dex/smali/SmaliDirective;

    .line 98
    iput p3, p0, Lcom/reandroid/dex/debug/DebugElementType;->flag:I

    .line 99
    iput-object p4, p0, Lcom/reandroid/dex/debug/DebugElementType;->blockCreator:Lcom/reandroid/arsc/base/BlockCreator;

    return-void
.end method

.method public static fromFlag(I)Lcom/reandroid/dex/debug/DebugElementType;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "*>;"
        }
    .end annotation

    and-int/lit16 p0, p0, 0xff

    const/16 v0, 0xa

    if-le p0, v0, :cond_0

    move p0, v0

    .line 159
    :cond_0
    sget-object v0, Lcom/reandroid/dex/debug/DebugElementType;->VALUES:[Lcom/reandroid/dex/debug/DebugElementType;

    aget-object p0, v0, p0

    return-object p0
.end method

.method static synthetic lambda$static$0()Lcom/reandroid/dex/debug/DebugEndSequence;
    .locals 1

    .line 46
    sget-object v0, Lcom/reandroid/dex/debug/DebugEndSequence;->INSTANCE:Lcom/reandroid/dex/debug/DebugEndSequence;

    return-object v0
.end method

.method public static readFlag(Lcom/reandroid/arsc/io/BlockReader;)Lcom/reandroid/dex/debug/DebugElementType;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/arsc/io/BlockReader;",
            ")",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 149
    invoke-virtual {p0}, Lcom/reandroid/arsc/io/BlockReader;->read()I

    move-result v0

    const/4 v1, -0x1

    .line 150
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/io/BlockReader;->offset(I)V

    .line 151
    invoke-static {v0}, Lcom/reandroid/dex/debug/DebugElementType;->fromFlag(I)Lcom/reandroid/dex/debug/DebugElementType;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 130
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 133
    check-cast p1, Lcom/reandroid/dex/debug/DebugElementType;

    .line 134
    iget p0, p0, Lcom/reandroid/dex/debug/DebugElementType;->flag:I

    iget p1, p1, Lcom/reandroid/dex/debug/DebugElementType;->flag:I

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public getFlag()I
    .locals 0

    .line 112
    iget p0, p0, Lcom/reandroid/dex/debug/DebugElementType;->flag:I

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 106
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugElementType;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 0

    .line 109
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugElementType;->directive:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 138
    iget p0, p0, Lcom/reandroid/dex/debug/DebugElementType;->flag:I

    return p0
.end method

.method public is(Lcom/reandroid/dex/debug/DebugElementType;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "*>;)Z"
        }
    .end annotation

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public newDebugBlock()Lcom/reandroid/dex/debug/DebugElementBlock;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 119
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugElementType;->blockCreator:Lcom/reandroid/arsc/base/BlockCreator;

    invoke-interface {p0}, Lcom/reandroid/arsc/base/BlockCreator;->newInstance()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/debug/DebugElementBlock;

    return-object p0
.end method

.method public newInstance()Lcom/reandroid/dex/debug/DebugElementBlock;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 116
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugElementType;->blockCreator:Lcom/reandroid/arsc/base/BlockCreator;

    invoke-interface {p0}, Lcom/reandroid/arsc/base/BlockCreator;->newInstance()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/debug/DebugElementBlock;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 142
    iget-object v0, p0, Lcom/reandroid/dex/debug/DebugElementType;->directive:Lcom/reandroid/dex/smali/SmaliDirective;

    if-eqz v0, :cond_0

    .line 143
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/SmaliDirective;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 145
    :cond_0
    iget-object p0, p0, Lcom/reandroid/dex/debug/DebugElementType;->name:Ljava/lang/String;

    return-object p0
.end method
