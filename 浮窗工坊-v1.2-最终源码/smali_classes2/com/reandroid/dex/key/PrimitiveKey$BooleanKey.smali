.class public Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;
.super Lcom/reandroid/dex/key/PrimitiveKey;
.source "PrimitiveKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/key/PrimitiveKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BooleanKey"
.end annotation


# instance fields
.field private final value:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    .line 120
    invoke-direct {p0}, Lcom/reandroid/dex/key/PrimitiveKey;-><init>()V

    .line 121
    iput-boolean p1, p0, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;->value:Z

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 167
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;->value()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "true"

    goto :goto_0

    :cond_0
    const-string p0, "false"

    :goto_0
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public asObject()Ljava/lang/Boolean;
    .locals 0

    .line 133
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;->value()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic asObject()Ljava/lang/Object;
    .locals 0

    .line 115
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;->asObject()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 159
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1

    .line 162
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;->value()Z

    move-result p0

    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;->value()Z

    move-result p1

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    return v1
.end method

.method public getValueAsLong()J
    .locals 2

    .line 142
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;->value()Z

    move-result p0

    if-eqz p0, :cond_0

    const-wide/16 v0, 0x1

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public hashCode()I
    .locals 0

    .line 152
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;->value()Z

    move-result p0

    return p0
.end method

.method public isBoolean()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 172
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;->value()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "true"

    return-object p0

    :cond_0
    const-string p0, "false"

    return-object p0
.end method

.method public value()Z
    .locals 0

    .line 125
    iget-boolean p0, p0, Lcom/reandroid/dex/key/PrimitiveKey$BooleanKey;->value:Z

    return p0
.end method

.method public valueType()Lcom/reandroid/dex/key/TypeKey;
    .locals 0

    .line 147
    sget-object p0, Lcom/reandroid/dex/key/TypeKey;->TYPE_Z:Lcom/reandroid/dex/key/TypeKey;

    return-object p0
.end method

.method public width()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
