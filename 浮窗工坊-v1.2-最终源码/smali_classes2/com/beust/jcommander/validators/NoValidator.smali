.class public Lcom/beust/jcommander/validators/NoValidator;
.super Ljava/lang/Object;
.source "NoValidator.java"

# interfaces
.implements Lcom/beust/jcommander/IParameterValidator;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public validate(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/beust/jcommander/ParameterException;
        }
    .end annotation

    return-void
.end method
