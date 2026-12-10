.class public Lcom/reandroid/common/TextPosition;
.super Ljava/lang/Object;
.source "TextPosition.java"


# instance fields
.field private columnNumber:I

.field private description:Ljava/lang/String;

.field private lineNumber:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, -0x1

    .line 29
    invoke-direct {p0, v0, v0}, Lcom/reandroid/common/TextPosition;-><init>(II)V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput p1, p0, Lcom/reandroid/common/TextPosition;->lineNumber:I

    .line 26
    iput p2, p0, Lcom/reandroid/common/TextPosition;->columnNumber:I

    return-void
.end method


# virtual methods
.method public getColumnNumber()I
    .locals 0

    .line 39
    iget p0, p0, Lcom/reandroid/common/TextPosition;->columnNumber:I

    return p0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/reandroid/common/TextPosition;->description:Ljava/lang/String;

    return-object p0
.end method

.method public getLineNumber()I
    .locals 0

    .line 33
    iget p0, p0, Lcom/reandroid/common/TextPosition;->lineNumber:I

    return p0
.end method

.method public setColumnNumber(I)V
    .locals 0

    .line 42
    iput p1, p0, Lcom/reandroid/common/TextPosition;->columnNumber:I

    return-void
.end method

.method public setDescription(Ljava/lang/String;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/reandroid/common/TextPosition;->description:Ljava/lang/String;

    return-void
.end method

.method public setLineNumber(I)V
    .locals 0

    .line 36
    iput p1, p0, Lcom/reandroid/common/TextPosition;->lineNumber:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/common/TextPosition;->getLineNumber()I

    move-result v1

    .line 57
    const-string v2, "--"

    const/4 v3, -0x1

    if-ne v1, v3, :cond_0

    .line 58
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 60
    :cond_0
    const-string v4, "line="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 63
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/common/TextPosition;->getColumnNumber()I

    move-result v1

    if-ne v1, v3, :cond_1

    .line 65
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 67
    :cond_1
    const-string v2, " column="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :goto_1
    const/16 v1, 0x5d

    .line 70
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 71
    invoke-virtual {p0}, Lcom/reandroid/common/TextPosition;->getDescription()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    const/16 v1, 0x20

    .line 73
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 74
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
