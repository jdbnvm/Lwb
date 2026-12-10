.class abstract Lorg/jf/baksmali/Adaptors/Format/SparseSwitchMethodItem$SparseSwitchTarget;
.super Ljava/lang/Object;
.source "SparseSwitchMethodItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/baksmali/Adaptors/Format/SparseSwitchMethodItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "SparseSwitchTarget"
.end annotation


# instance fields
.field private final key:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 93
    iput p1, p0, Lorg/jf/baksmali/Adaptors/Format/SparseSwitchMethodItem$SparseSwitchTarget;->key:I

    return-void
.end method


# virtual methods
.method public getKey()I
    .locals 0

    .line 95
    iget p0, p0, Lorg/jf/baksmali/Adaptors/Format/SparseSwitchMethodItem$SparseSwitchTarget;->key:I

    return p0
.end method

.method public abstract writeTargetTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
