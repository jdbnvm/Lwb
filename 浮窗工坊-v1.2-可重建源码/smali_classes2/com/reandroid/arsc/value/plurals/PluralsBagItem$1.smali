.class synthetic Lcom/reandroid/arsc/value/plurals/PluralsBagItem$1;
.super Ljava/lang/Object;
.source "PluralsBagItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/value/plurals/PluralsBagItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$reandroid$arsc$value$ValueType:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 52
    invoke-static {}, Lcom/reandroid/arsc/value/ValueType;->values()[Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/reandroid/arsc/value/plurals/PluralsBagItem$1;->$SwitchMap$com$reandroid$arsc$value$ValueType:[I

    :try_start_0
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ValueType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/reandroid/arsc/value/plurals/PluralsBagItem$1;->$SwitchMap$com$reandroid$arsc$value$ValueType:[I

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ValueType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method
