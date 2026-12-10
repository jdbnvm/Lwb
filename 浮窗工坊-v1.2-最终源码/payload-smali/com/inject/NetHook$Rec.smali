.class Lcom/inject/NetHook$Rec;
.super Ljava/lang/Object;
.source "NetHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/inject/NetHook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Rec"
.end annotation


# instance fields
.field code:I

.field method:Ljava/lang/String;

.field ms:J

.field reqBody:Ljava/lang/String;

.field reqHeaders:Ljava/lang/String;

.field respBody:Ljava/lang/String;

.field respHeaders:Ljava/lang/String;

.field time:J

.field url:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
