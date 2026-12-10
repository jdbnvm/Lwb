.class public Lcom/reandroid/arsc/value/LocaleDataTables$ScriptParent;
.super Ljava/lang/Object;
.source "LocaleDataTables.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/value/LocaleDataTables;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ScriptParent"
.end annotation


# instance fields
.field public final map:[[I

.field public final script:[C


# direct methods
.method public constructor <init>([C[[I)V
    .locals 0

    .line 2489
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2490
    iput-object p1, p0, Lcom/reandroid/arsc/value/LocaleDataTables$ScriptParent;->script:[C

    .line 2491
    iput-object p2, p0, Lcom/reandroid/arsc/value/LocaleDataTables$ScriptParent;->map:[[I

    return-void
.end method
