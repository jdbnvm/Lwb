.class public final synthetic Lcom/reandroid/jcommand/HelpBuilder$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/reandroid/jcommand/CommandStringResource;


# instance fields
.field public final synthetic f$0:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Map;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/jcommand/HelpBuilder$$ExternalSyntheticLambda0;->f$0:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final getString(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/jcommand/HelpBuilder$$ExternalSyntheticLambda0;->f$0:Ljava/util/Map;

    invoke-static {p0, p1}, Lcom/reandroid/jcommand/HelpBuilder;->lambda$defaultStringResource$0(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
