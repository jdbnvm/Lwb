.class public Lantlr/ParseTreeRule;
.super Lantlr/ParseTree;
.source "ParseTreeRule.java"


# static fields
.field public static final INVALID_ALT:I = -0x1


# instance fields
.field protected altNumber:I

.field protected ruleName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, -0x1

    .line 18
    invoke-direct {p0, p1, v0}, Lantlr/ParseTreeRule;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 21
    invoke-direct {p0}, Lantlr/ParseTree;-><init>()V

    .line 22
    iput-object p1, p0, Lantlr/ParseTreeRule;->ruleName:Ljava/lang/String;

    .line 23
    iput p2, p0, Lantlr/ParseTreeRule;->altNumber:I

    return-void
.end method


# virtual methods
.method protected getLeftmostDerivation(Ljava/lang/StringBuffer;I)I
    .locals 4

    const/16 v0, 0x20

    if-gtz p2, :cond_0

    .line 37
    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 38
    invoke-virtual {p0}, Lantlr/ParseTreeRule;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 p0, 0x0

    return p0

    .line 41
    :cond_0
    invoke-virtual {p0}, Lantlr/ParseTreeRule;->getFirstChild()Lantlr/collections/AST;

    move-result-object p0

    const/4 v1, 0x1

    :goto_0
    if-eqz p0, :cond_2

    if-ge v1, p2, :cond_1

    .line 45
    instance-of v2, p0, Lantlr/ParseTreeToken;

    if-nez v2, :cond_1

    sub-int v2, p2, v1

    .line 52
    move-object v3, p0

    check-cast v3, Lantlr/ParseTree;

    invoke-virtual {v3, p1, v2}, Lantlr/ParseTree;->getLeftmostDerivation(Ljava/lang/StringBuffer;I)I

    move-result v2

    add-int/2addr v1, v2

    goto :goto_1

    .line 46
    :cond_1
    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 47
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 56
    :goto_1
    invoke-interface {p0}, Lantlr/collections/AST;->getNextSibling()Lantlr/collections/AST;

    move-result-object p0

    goto :goto_0

    :cond_2
    return v1
.end method

.method public getRuleName()Ljava/lang/String;
    .locals 0

    .line 27
    iget-object p0, p0, Lantlr/ParseTreeRule;->ruleName:Ljava/lang/String;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 62
    iget v0, p0, Lantlr/ParseTreeRule;->altNumber:I

    .line 66
    iget-object v1, p0, Lantlr/ParseTreeRule;->ruleName:Ljava/lang/String;

    .line 62
    const-string v2, "<"

    const/4 v3, -0x1

    if-ne v0, v3, :cond_0

    .line 63
    new-instance p0, Ljava/lang/StringBuffer;

    invoke-direct {p0, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const/16 v0, 0x3e

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 66
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget p0, p0, Lantlr/ParseTreeRule;->altNumber:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string v0, "]>"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
