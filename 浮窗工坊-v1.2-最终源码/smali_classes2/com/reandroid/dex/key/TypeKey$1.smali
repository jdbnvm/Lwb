.class Lcom/reandroid/dex/key/TypeKey$1;
.super Ljava/lang/Object;
.source "TypeKey.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/key/TypeKey;->iteratePackageNames()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field name:Ljava/lang/String;

.field final synthetic this$0:Lcom/reandroid/dex/key/TypeKey;

.field final synthetic val$packageName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)V
    .locals 0

    .line 444
    iput-object p1, p0, Lcom/reandroid/dex/key/TypeKey$1;->this$0:Lcom/reandroid/dex/key/TypeKey;

    iput-object p2, p0, Lcom/reandroid/dex/key/TypeKey$1;->val$packageName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 445
    iput-object p2, p0, Lcom/reandroid/dex/key/TypeKey$1;->name:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 3

    .line 448
    iget-object p0, p0, Lcom/reandroid/dex/key/TypeKey$1;->name:Ljava/lang/String;

    .line 449
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x1

    sub-int/2addr v0, v2

    .line 453
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v0, 0x2f

    if-ne p0, v0, :cond_1

    return v2

    :cond_1
    return v1
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 0

    .line 444
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeKey$1;->next()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public next()Ljava/lang/String;
    .locals 5

    .line 457
    iget-object v0, p0, Lcom/reandroid/dex/key/TypeKey$1;->name:Ljava/lang/String;

    move-object v1, v0

    .line 459
    :goto_0
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/4 v3, 0x0

    const/16 v4, 0x2f

    if-ne v2, v4, :cond_0

    .line 460
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 462
    :cond_0
    invoke-virtual {v1, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    if-lez v2, :cond_1

    add-int/lit8 v2, v2, 0x1

    .line 464
    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 466
    :cond_1
    iput-object v1, p0, Lcom/reandroid/dex/key/TypeKey$1;->name:Ljava/lang/String;

    return-object v0
.end method
