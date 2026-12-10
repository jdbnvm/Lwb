.class public final enum Lcom/reandroid/dex/sections/Marker$Backend;
.super Ljava/lang/Enum;
.source "Marker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/sections/Marker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Backend"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/reandroid/dex/sections/Marker$Backend;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/reandroid/dex/sections/Marker$Backend;

.field public static final enum CF:Lcom/reandroid/dex/sections/Marker$Backend;

.field public static final enum DEX:Lcom/reandroid/dex/sections/Marker$Backend;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 328
    new-instance v0, Lcom/reandroid/dex/sections/Marker$Backend;

    const-string v1, "CF"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/sections/Marker$Backend;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/reandroid/dex/sections/Marker$Backend;->CF:Lcom/reandroid/dex/sections/Marker$Backend;

    .line 329
    new-instance v1, Lcom/reandroid/dex/sections/Marker$Backend;

    const-string v2, "DEX"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/reandroid/dex/sections/Marker$Backend;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/reandroid/dex/sections/Marker$Backend;->DEX:Lcom/reandroid/dex/sections/Marker$Backend;

    .line 327
    filled-new-array {v0, v1}, [Lcom/reandroid/dex/sections/Marker$Backend;

    move-result-object v0

    sput-object v0, Lcom/reandroid/dex/sections/Marker$Backend;->$VALUES:[Lcom/reandroid/dex/sections/Marker$Backend;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 327
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/reandroid/dex/sections/Marker$Backend;
    .locals 1

    .line 327
    const-class v0, Lcom/reandroid/dex/sections/Marker$Backend;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/sections/Marker$Backend;

    return-object p0
.end method

.method public static values()[Lcom/reandroid/dex/sections/Marker$Backend;
    .locals 1

    .line 327
    sget-object v0, Lcom/reandroid/dex/sections/Marker$Backend;->$VALUES:[Lcom/reandroid/dex/sections/Marker$Backend;

    invoke-virtual {v0}, [Lcom/reandroid/dex/sections/Marker$Backend;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/reandroid/dex/sections/Marker$Backend;

    return-object v0
.end method
