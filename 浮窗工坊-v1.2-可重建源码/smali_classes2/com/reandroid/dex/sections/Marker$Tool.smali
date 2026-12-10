.class public final enum Lcom/reandroid/dex/sections/Marker$Tool;
.super Ljava/lang/Enum;
.source "Marker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/sections/Marker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Tool"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/reandroid/dex/sections/Marker$Tool;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/reandroid/dex/sections/Marker$Tool;

.field public static final enum D8:Lcom/reandroid/dex/sections/Marker$Tool;

.field public static final enum GlobalSyntheticsGenerator:Lcom/reandroid/dex/sections/Marker$Tool;

.field public static final enum L8:Lcom/reandroid/dex/sections/Marker$Tool;

.field public static final enum R8:Lcom/reandroid/dex/sections/Marker$Tool;

.field public static final enum Relocator:Lcom/reandroid/dex/sections/Marker$Tool;

.field public static final enum TraceReferences:Lcom/reandroid/dex/sections/Marker$Tool;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 317
    new-instance v0, Lcom/reandroid/dex/sections/Marker$Tool;

    const-string v1, "D8"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/sections/Marker$Tool;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/reandroid/dex/sections/Marker$Tool;->D8:Lcom/reandroid/dex/sections/Marker$Tool;

    .line 318
    new-instance v1, Lcom/reandroid/dex/sections/Marker$Tool;

    const-string v2, "GlobalSyntheticsGenerator"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/reandroid/dex/sections/Marker$Tool;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/reandroid/dex/sections/Marker$Tool;->GlobalSyntheticsGenerator:Lcom/reandroid/dex/sections/Marker$Tool;

    .line 319
    new-instance v2, Lcom/reandroid/dex/sections/Marker$Tool;

    const-string v3, "L8"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/reandroid/dex/sections/Marker$Tool;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/reandroid/dex/sections/Marker$Tool;->L8:Lcom/reandroid/dex/sections/Marker$Tool;

    .line 320
    new-instance v3, Lcom/reandroid/dex/sections/Marker$Tool;

    const-string v4, "R8"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcom/reandroid/dex/sections/Marker$Tool;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/reandroid/dex/sections/Marker$Tool;->R8:Lcom/reandroid/dex/sections/Marker$Tool;

    .line 321
    new-instance v4, Lcom/reandroid/dex/sections/Marker$Tool;

    const-string v5, "Relocator"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Lcom/reandroid/dex/sections/Marker$Tool;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/reandroid/dex/sections/Marker$Tool;->Relocator:Lcom/reandroid/dex/sections/Marker$Tool;

    .line 322
    new-instance v5, Lcom/reandroid/dex/sections/Marker$Tool;

    const-string v6, "TraceReferences"

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7}, Lcom/reandroid/dex/sections/Marker$Tool;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/reandroid/dex/sections/Marker$Tool;->TraceReferences:Lcom/reandroid/dex/sections/Marker$Tool;

    .line 316
    filled-new-array/range {v0 .. v5}, [Lcom/reandroid/dex/sections/Marker$Tool;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/sections/Marker$Tool;->$VALUES:[Lcom/reandroid/dex/sections/Marker$Tool;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 316
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/dex/sections/Marker$Tool;
    .locals 1

    .line 316
    const-class v0, Lcom/reandroid/dex/sections/Marker$Tool;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/Marker$Tool;

    return-object p0
.end method

.method public static values()[Lcom/reandroid/dex/sections/Marker$Tool;
    .locals 1

    .line 316
    sget-object v0, Lcom/reandroid/dex/sections/Marker$Tool;->$VALUES:[Lcom/reandroid/dex/sections/Marker$Tool;

    invoke-virtual {v0}, [Lcom/reandroid/dex/sections/Marker$Tool;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/dex/sections/Marker$Tool;

    return-object v0
.end method

.method public static valuesR8andD8()[Lcom/reandroid/dex/sections/Marker$Tool;
    .locals 2

    .line 324
    sget-object v0, Lcom/reandroid/dex/sections/Marker$Tool;->D8:Lcom/reandroid/dex/sections/Marker$Tool;

    sget-object v1, Lcom/reandroid/dex/sections/Marker$Tool;->R8:Lcom/reandroid/dex/sections/Marker$Tool;

    filled-new-array {v0, v1}, [Lcom/reandroid/dex/sections/Marker$Tool;

    move-result-object v0

    return-object v0
.end method
