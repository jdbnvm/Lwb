.class Lcom/reandroid/dex/ins/OpcodeFormat$Format23xAput;
.super Lcom/reandroid/dex/ins/OpcodeFormat$Format23x;
.source "OpcodeFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/ins/OpcodeFormat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Format23xAput"
.end annotation


# direct methods
.method constructor <init>()V
    .locals 1

    .line 257
    sget-object v0, Lcom/reandroid/dex/common/RegisterFormat;->READ8_READ8_READ8:Lcom/reandroid/dex/common/RegisterFormat;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/OpcodeFormat$Format23x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    return-void
.end method

.method constructor <init>(Lcom/reandroid/dex/common/RegisterFormat;)V
    .locals 0

    .line 261
    invoke-direct {p0, p1}, Lcom/reandroid/dex/ins/OpcodeFormat$Format23x;-><init>(Lcom/reandroid/dex/common/RegisterFormat;)V

    return-void
.end method
