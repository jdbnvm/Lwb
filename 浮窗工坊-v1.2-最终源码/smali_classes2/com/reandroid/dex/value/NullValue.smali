.class public Lcom/reandroid/dex/value/NullValue;
.super Lcom/reandroid/dex/value/DexValueBlock;
.source "NullValue.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/value/DexValueBlock<",
        "Lcom/reandroid/arsc/base/Block;",
        ">;"
    }
.end annotation


# static fields
.field public static final PLACE_HOLDER:Lcom/reandroid/dex/value/NullValue;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 78
    new-instance v0, Lcom/reandroid/dex/value/NullValue;

    invoke-direct {v0}, Lcom/reandroid/dex/value/NullValue;-><init>()V

    sput-object v0, Lcom/reandroid/dex/value/NullValue;->PLACE_HOLDER:Lcom/reandroid/dex/value/NullValue;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 30
    sget-object v0, Lcom/reandroid/dex/value/DexValueType;->NULL:Lcom/reandroid/dex/value/DexValueType;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/value/DexValueBlock;-><init>(Lcom/reandroid/dex/value/DexValueType;)V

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

    .line 59
    const-string p0, "null"

    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    if-eqz p1, :cond_1

    .line 71
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public fromSmali(Lcom/reandroid/dex/smali/model/SmaliValue;)V
    .locals 0

    .line 54
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliValueNull;

    return-void
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/dex/value/NullValue;->getKey()Lcom/reandroid/dex/key/NullValueKey;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/reandroid/dex/key/NullValueKey;
    .locals 0

    .line 40
    sget-object p0, Lcom/reandroid/dex/key/NullValueKey;->INSTANCE:Lcom/reandroid/dex/key/NullValueKey;

    return-object p0
.end method

.method public getValueType()Lcom/reandroid/dex/value/DexValueType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/value/DexValueType<",
            "Lcom/reandroid/dex/value/NullValue;",
            ">;"
        }
    .end annotation

    .line 35
    sget-object p0, Lcom/reandroid/dex/value/DexValueType;->NULL:Lcom/reandroid/dex/value/DexValueType;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/value/NullValue;->getValueType()Lcom/reandroid/dex/value/DexValueType;

    move-result-object p0

    invoke-virtual {p0}, Lcom/reandroid/dex/value/DexValueType;->getType()I

    move-result p0

    return p0
.end method

.method public merge(Lcom/reandroid/dex/value/DexValueBlock;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/value/DexValueBlock<",
            "*>;)V"
        }
    .end annotation

    .line 49
    invoke-super {p0, p1}, Lcom/reandroid/dex/value/DexValueBlock;->merge(Lcom/reandroid/dex/value/DexValueBlock;)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 75
    const-string p0, "NullValue"

    return-object p0
.end method
