.class public interface abstract Lcom/reandroid/dex/base/UsageMarker;
.super Ljava/lang/Object;


# static fields
.field public static final USAGE_ANNOTATION:I

.field public static final USAGE_CALL_SITE:I

.field public static final USAGE_DEBUG:I

.field public static final USAGE_DEFINITION:I

.field public static final USAGE_ENCODED_VALUE:I

.field public static final USAGE_FIELD_CLASS:I

.field public static final USAGE_FIELD_NAME:I

.field public static final USAGE_FIELD_TYPE:I

.field public static final USAGE_INSTRUCTION:I

.field public static final USAGE_INTERFACE:I

.field public static final USAGE_MARKER:I

.field public static final USAGE_METHOD:I

.field public static final USAGE_METHOD_HANDLE:I

.field public static final USAGE_METHOD_NAME:I

.field public static final USAGE_NONE:I

.field public static final USAGE_PROTO:I

.field public static final USAGE_SHORTY:I

.field public static final USAGE_SIGNATURE_TYPE:I

.field public static final USAGE_SOURCE:I

.field public static final USAGE_STATIC_VALUES:I

.field public static final USAGE_SUPER_CLASS:I

.field public static final USAGE_TYPE_NAME:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_NONE:I

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_INSTRUCTION:I

    const/4 v0, 0x2

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_ENCODED_VALUE:I

    const/4 v0, 0x4

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_ANNOTATION:I

    const/16 v0, 0x8

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_TYPE_NAME:I

    const/16 v0, 0x10

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_SIGNATURE_TYPE:I

    const/16 v0, 0x20

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_FIELD_NAME:I

    const/16 v0, 0x40

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_METHOD_NAME:I

    const/16 v0, 0x200

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v1

    sput v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_SHORTY:I

    const/16 v1, 0x100

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v1

    sput v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_SOURCE:I

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_DEBUG:I

    const/16 v0, 0x400

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_DEFINITION:I

    const/16 v0, 0x800

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_SUPER_CLASS:I

    const/16 v0, 0x1000

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_FIELD_CLASS:I

    const/16 v0, 0x2000

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_FIELD_TYPE:I

    const/16 v0, 0x4000

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_METHOD:I

    const/16 v0, 0xf

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_PROTO:I

    const/high16 v0, 0x10000

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_INTERFACE:I

    const/high16 v0, 0x20000

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_CALL_SITE:I

    const/high16 v0, 0x40000

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_STATIC_VALUES:I

    const/high16 v0, 0x80000

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_METHOD_HANDLE:I

    const/high16 v0, 0x100000

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_MARKER:I

    return-void
.end method

.method public static clearUsageTypes(Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "*>;)V"
        }
    .end annotation

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/base/UsageMarker;

    invoke-interface {v0}, Lcom/reandroid/dex/base/UsageMarker;->clearUsageType()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static containsUsage(II)Z
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_1

    if-nez p0, :cond_0

    return v0

    :cond_0
    return v1

    :cond_1
    and-int/2addr p0, p1

    if-ne p0, p1, :cond_2

    return v0

    :cond_2
    return v1
.end method

.method public static toUsageString(I)Ljava/lang/String;
    .locals 3

    sget v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_NONE:I

    invoke-static {p0, v0}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "NONE"

    return-object p0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_INSTRUCTION:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "INSTRUCTION"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_ENCODED_VALUE:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    const/16 v2, 0x7c

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2
    const-string v1, "ENCODED_VALUE"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_ANNOTATION:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_4
    const-string v1, "ANNOTATION"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_TYPE_NAME:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_6
    const-string v1, "TYPE_NAME"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_SIGNATURE_TYPE:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_8

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_8
    const-string v1, "SIGNATURE_TYPE"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_9
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_FIELD_NAME:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_a

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_a
    const-string v1, "FIELD_NAME"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_b
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_METHOD_NAME:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_c

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_c
    const-string v1, "METHOD_NAME"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_d
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_SHORTY:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_e

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_e
    const-string v1, "SHORTY"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_f
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_SOURCE:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_11

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_10

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_10
    const-string v1, "SOURCE"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_11
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_DEBUG:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_13

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_12

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_12
    const-string v1, "DEBUG"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_13
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_DEFINITION:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_14

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_14
    const-string v1, "DEFINITION"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_15
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_SUPER_CLASS:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_16

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_16
    const-string v1, "SUPER_CLASS"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_17
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_FIELD_CLASS:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_18

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_18
    const-string v1, "FIELD_CLASS"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_19
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_FIELD_TYPE:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_1a

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1a
    const-string v1, "FIELD_TYPE"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1b
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_METHOD:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_1c

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1c
    const-string v1, "METHOD"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1d
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_PROTO:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_1e

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1e
    const-string v1, "PROTO"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1f
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_INTERFACE:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_20

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_20
    const-string v1, "INTERFACE"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_21
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_MARKER:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result p0

    if-eqz p0, :cond_23

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-eqz p0, :cond_22

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_22
    const-string p0, "MARKER"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_23
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public abstract addUsageType(I)V
.end method

.method public abstract clearUsageType()V
.end method

.method public abstract containsUsage(I)Z
.end method

.method public abstract getUsageType()I
.end method
