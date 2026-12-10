.class public final synthetic Lcom/reandroid/apkeditor/info/Info$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    check-cast p1, Lcom/reandroid/arsc/value/ResConfig;

    invoke-static {p1}, Lcom/reandroid/apkeditor/info/Info;->lambda$printConfigurations$1(Lcom/reandroid/arsc/value/ResConfig;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
