.class public interface abstract Lcom/reandroid/dex/base/UsageMarker;
.super Ljava/lang/Object;
.source "UsageMarker.java"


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

    .line 156
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_NONE:I

    const/4 v0, 0x1

    .line 158
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_INSTRUCTION:I

    const/4 v0, 0x2

    .line 159
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_ENCODED_VALUE:I

    const/4 v0, 0x4

    .line 160
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_ANNOTATION:I

    const/16 v0, 0x8

    .line 161
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_TYPE_NAME:I

    const/16 v0, 0x10

    .line 162
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_SIGNATURE_TYPE:I

    const/16 v0, 0x20

    .line 163
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_FIELD_NAME:I

    const/16 v0, 0x40

    .line 164
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_METHOD_NAME:I

    const/16 v0, 0x200

    .line 165
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v1

    sput v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_SHORTY:I

    const/16 v1, 0x100

    .line 166
    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v1

    sput v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_SOURCE:I

    .line 167
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_DEBUG:I

    const/16 v0, 0x400

    .line 168
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_DEFINITION:I

    const/16 v0, 0x800

    .line 169
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_SUPER_CLASS:I

    const/16 v0, 0x1000

    .line 170
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_FIELD_CLASS:I

    const/16 v0, 0x2000

    .line 171
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_FIELD_TYPE:I

    const/16 v0, 0x4000

    .line 172
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_METHOD:I

    const/16 v0, 0xf

    .line 173
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_PROTO:I

    const/high16 v0, 0x10000

    .line 174
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_INTERFACE:I

    const/high16 v0, 0x20000

    .line 175
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_CALL_SITE:I

    const/high16 v0, 0x40000

    .line 176
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_STATIC_VALUES:I

    const/high16 v0, 0x80000

    .line 177
    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->of(I)I

    move-result v0

    sput v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_METHOD_HANDLE:I

    const/high16 v0, 0x100000

    .line 178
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

    .line 31
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 32
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/base/UsageMarker;

    .line 33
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

    .line 38
    sget v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_NONE:I

    invoke-static {p0, v0}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 39
    const-string p0, "NONE"

    return-object p0

    .line 41
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 42
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_INSTRUCTION:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 43
    const-string v1, "INSTRUCTION"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    :cond_1
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_ENCODED_VALUE:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    const/16 v2, 0x7c

    if-eqz v1, :cond_3

    .line 46
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_2

    .line 47
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 49
    :cond_2
    const-string v1, "ENCODED_VALUE"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    :cond_3
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_ANNOTATION:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 52
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_4

    .line 53
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 55
    :cond_4
    const-string v1, "ANNOTATION"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    :cond_5
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_TYPE_NAME:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 58
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_6

    .line 59
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 61
    :cond_6
    const-string v1, "TYPE_NAME"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    :cond_7
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_SIGNATURE_TYPE:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 64
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_8

    .line 65
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 67
    :cond_8
    const-string v1, "SIGNATURE_TYPE"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    :cond_9
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_FIELD_NAME:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 70
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_a

    .line 71
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 73
    :cond_a
    const-string v1, "FIELD_NAME"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    :cond_b
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_METHOD_NAME:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 76
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_c

    .line 77
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 79
    :cond_c
    const-string v1, "METHOD_NAME"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    :cond_d
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_SHORTY:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 82
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_e

    .line 83
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 85
    :cond_e
    const-string v1, "SHORTY"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    :cond_f
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_SOURCE:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 88
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_10

    .line 89
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 91
    :cond_10
    const-string v1, "SOURCE"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    :cond_11
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_DEBUG:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 94
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_12

    .line 95
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 97
    :cond_12
    const-string v1, "DEBUG"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 99
    :cond_13
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_DEFINITION:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 100
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_14

    .line 101
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 103
    :cond_14
    const-string v1, "DEFINITION"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    :cond_15
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_SUPER_CLASS:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 106
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_16

    .line 107
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 109
    :cond_16
    const-string v1, "SUPER_CLASS"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    :cond_17
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_FIELD_CLASS:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_19

    .line 112
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_18

    .line 113
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 115
    :cond_18
    const-string v1, "FIELD_CLASS"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    :cond_19
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_FIELD_TYPE:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 118
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_1a

    .line 119
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 121
    :cond_1a
    const-string v1, "FIELD_TYPE"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 123
    :cond_1b
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_METHOD:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 124
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_1c

    .line 125
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 127
    :cond_1c
    const-string v1, "METHOD"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    :cond_1d
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_PROTO:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 130
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_1e

    .line 131
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 133
    :cond_1e
    const-string v1, "PROTO"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    :cond_1f
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_INTERFACE:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result v1

    if-eqz v1, :cond_21

    .line 136
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-eqz v1, :cond_20

    .line 137
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 139
    :cond_20
    const-string v1, "INTERFACE"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 141
    :cond_21
    sget v1, Lcom/reandroid/dex/base/UsageMarker;->USAGE_MARKER:I

    invoke-static {p0, v1}, Lcom/reandroid/dex/base/UsageMarker;->containsUsage(II)Z

    move-result p0

    if-eqz p0, :cond_23

    .line 142
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-eqz p0, :cond_22

    .line 143
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 145
    :cond_22
    const-string p0, "MARKER"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 147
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
