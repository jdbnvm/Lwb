.class public Lcom/reandroid/arsc/base/BlockLocator;
.super Lcom/reandroid/arsc/base/BlockCounter;
.source "BlockLocator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/arsc/base/BlockLocator$Result;
    }
.end annotation


# static fields
.field private static final PARENT_TRACE_LENGTH:I = 0xa


# instance fields
.field private final bytePosition:I

.field private current:Lcom/reandroid/arsc/base/Block;

.field private previous:Lcom/reandroid/arsc/base/Block;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    const/4 v0, 0x0

    .line 28
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/base/BlockCounter;-><init>(Lcom/reandroid/arsc/base/Block;)V

    .line 29
    iput p1, p0, Lcom/reandroid/arsc/base/BlockLocator;->bytePosition:I

    return-void
.end method

.method private static buildParentTraces(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/base/Block;)[Lcom/reandroid/arsc/base/Block;
    .locals 3

    const/16 v0, 0xa

    .line 70
    new-array v1, v0, [Lcom/reandroid/arsc/base/Block;

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/Block;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    if-eqz p0, :cond_0

    move-object p1, p0

    :cond_0
    const/4 p0, 0x0

    move v2, p0

    :goto_0
    if-eqz p1, :cond_1

    if-ge v2, v0, :cond_1

    .line 77
    aput-object p1, v1, v2

    .line 78
    invoke-virtual {p1}, Lcom/reandroid/arsc/base/Block;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object p1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 81
    :cond_1
    new-array p1, v2, [Lcom/reandroid/arsc/base/Block;

    :goto_1
    if-ge p0, v2, :cond_2

    .line 83
    aget-object v0, v1, p0

    aput-object v0, p1, p0

    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    :cond_2
    return-object p1
.end method

.method static toResultName(Lcom/reandroid/arsc/base/Block;)Ljava/lang/String;
    .locals 2

    .line 134
    const-string v0, "null"

    if-nez p0, :cond_0

    return-object v0

    .line 137
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 138
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    move-object v0, p0

    .line 142
    :cond_1
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    .line 143
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0
.end method


# virtual methods
.method public getBytePosition()I
    .locals 0

    .line 51
    iget p0, p0, Lcom/reandroid/arsc/base/BlockLocator;->bytePosition:I

    return p0
.end method

.method public getResult()Lcom/reandroid/arsc/base/BlockLocator$Result;
    .locals 3

    .line 54
    iget-boolean v0, p0, Lcom/reandroid/arsc/base/BlockLocator;->FOUND:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/reandroid/arsc/base/BlockLocator;->current:Lcom/reandroid/arsc/base/Block;

    if-eqz v0, :cond_0

    .line 57
    new-instance v0, Lcom/reandroid/arsc/base/BlockLocator$Result;

    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockLocator;->getBytePosition()I

    move-result v1

    iget-object v2, p0, Lcom/reandroid/arsc/base/BlockLocator;->current:Lcom/reandroid/arsc/base/Block;

    iget-object p0, p0, Lcom/reandroid/arsc/base/BlockLocator;->previous:Lcom/reandroid/arsc/base/Block;

    .line 59
    invoke-static {v2, p0}, Lcom/reandroid/arsc/base/BlockLocator;->buildParentTraces(Lcom/reandroid/arsc/base/Block;Lcom/reandroid/arsc/base/Block;)[Lcom/reandroid/arsc/base/Block;

    move-result-object p0

    invoke-direct {v0, v1, v2, p0}, Lcom/reandroid/arsc/base/BlockLocator$Result;-><init>(ILcom/reandroid/arsc/base/Block;[Lcom/reandroid/arsc/base/Block;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method onCountAdded(I)V
    .locals 1

    .line 33
    iget v0, p0, Lcom/reandroid/arsc/base/BlockLocator;->bytePosition:I

    if-le p1, v0, :cond_0

    const/4 p1, 0x1

    .line 34
    iput-boolean p1, p0, Lcom/reandroid/arsc/base/BlockLocator;->FOUND:Z

    :cond_0
    return-void
.end method

.method public setCurrent(Lcom/reandroid/arsc/base/Block;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 39
    iget-boolean v0, p0, Lcom/reandroid/arsc/base/BlockLocator;->FOUND:Z

    if-nez v0, :cond_0

    .line 42
    iget-object v0, p0, Lcom/reandroid/arsc/base/BlockLocator;->current:Lcom/reandroid/arsc/base/Block;

    iput-object v0, p0, Lcom/reandroid/arsc/base/BlockLocator;->previous:Lcom/reandroid/arsc/base/Block;

    .line 43
    iput-object p1, p0, Lcom/reandroid/arsc/base/BlockLocator;->current:Lcom/reandroid/arsc/base/Block;

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockLocator;->getCountValue()I

    move-result p1

    iget v0, p0, Lcom/reandroid/arsc/base/BlockLocator;->bytePosition:I

    if-le p1, v0, :cond_0

    const/4 p1, 0x1

    .line 45
    iput-boolean p1, p0, Lcom/reandroid/arsc/base/BlockLocator;->FOUND:Z

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 63
    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockLocator;->getResult()Lcom/reandroid/arsc/base/BlockLocator$Result;

    move-result-object v0

    if-nez v0, :cond_0

    .line 65
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/arsc/base/BlockLocator;->getCountValue()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p0, p0, Lcom/reandroid/arsc/base/BlockLocator;->bytePosition:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 67
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/base/BlockLocator$Result;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
