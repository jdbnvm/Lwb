.class public Lcom/reandroid/arsc/base/BlockCounter;
.super Ljava/lang/Object;
.source "BlockCounter.java"


# instance fields
.field private COUNT:I

.field public final END:Lcom/reandroid/arsc/base/Block;

.field public FOUND:Z


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/reandroid/arsc/base/BlockCounter;->END:Lcom/reandroid/arsc/base/Block;

    return-void
.end method


# virtual methods
.method public addCount(I)V
    .locals 1

    .line 26
    iget-boolean v0, p0, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    if-nez v0, :cond_0

    if-eqz p1, :cond_0

    .line 29
    iget v0, p0, Lcom/reandroid/arsc/base/BlockCounter;->COUNT:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/reandroid/arsc/base/BlockCounter;->COUNT:I

    .line 30
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/base/BlockCounter;->onCountAdded(I)V

    :cond_0
    return-void
.end method

.method public getCountValue()I
    .locals 0

    .line 35
    iget p0, p0, Lcom/reandroid/arsc/base/BlockCounter;->COUNT:I

    return p0
.end method

.method onCountAdded(I)V
    .locals 0

    return-void
.end method

.method public setCurrent(Lcom/reandroid/arsc/base/Block;)V
    .locals 0

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 42
    iget-boolean v0, p0, Lcom/reandroid/arsc/base/BlockCounter;->FOUND:Z

    .line 45
    iget p0, p0, Lcom/reandroid/arsc/base/BlockCounter;->COUNT:I

    if-eqz v0, :cond_0

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FOUND="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 45
    :cond_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
