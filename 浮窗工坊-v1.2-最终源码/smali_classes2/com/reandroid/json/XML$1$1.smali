.class Lcom/reandroid/json/XML$1$1;
.super Ljava/lang/Object;
.source "XML.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/json/XML$1;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field private length:I

.field private nextIndex:I

.field final synthetic this$0:Lcom/reandroid/json/XML$1;


# direct methods
.method constructor <init>(Lcom/reandroid/json/XML$1;)V
    .locals 1

    .line 51
    iput-object p1, p0, Lcom/reandroid/json/XML$1$1;->this$0:Lcom/reandroid/json/XML$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 52
    iput v0, p0, Lcom/reandroid/json/XML$1$1;->nextIndex:I

    .line 53
    iget-object p1, p1, Lcom/reandroid/json/XML$1;->val$string:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    iput p1, p0, Lcom/reandroid/json/XML$1$1;->length:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 57
    iget v0, p0, Lcom/reandroid/json/XML$1$1;->nextIndex:I

    iget p0, p0, Lcom/reandroid/json/XML$1$1;->length:I

    if-ge v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public next()Ljava/lang/Integer;
    .locals 3

    .line 62
    iget-object v0, p0, Lcom/reandroid/json/XML$1$1;->this$0:Lcom/reandroid/json/XML$1;

    iget-object v0, v0, Lcom/reandroid/json/XML$1;->val$string:Ljava/lang/String;

    iget v1, p0, Lcom/reandroid/json/XML$1$1;->nextIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->codePointAt(I)I

    move-result v0

    .line 63
    iget v1, p0, Lcom/reandroid/json/XML$1$1;->nextIndex:I

    invoke-static {v0}, Ljava/lang/Character;->charCount(I)I

    move-result v2

    add-int/2addr v1, v2

    iput v1, p0, Lcom/reandroid/json/XML$1$1;->nextIndex:I

    .line 64
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 0

    .line 51
    invoke-virtual {p0}, Lcom/reandroid/json/XML$1$1;->next()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public remove()V
    .locals 0

    .line 69
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method
