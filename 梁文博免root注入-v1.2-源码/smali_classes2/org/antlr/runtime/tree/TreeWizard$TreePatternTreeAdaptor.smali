.class public Lorg/antlr/runtime/tree/TreeWizard$TreePatternTreeAdaptor;
.super Lorg/antlr/runtime/tree/CommonTreeAdaptor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/antlr/runtime/tree/TreeWizard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TreePatternTreeAdaptor"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lorg/antlr/runtime/tree/CommonTreeAdaptor;-><init>()V

    return-void
.end method


# virtual methods
.method public create(Lorg/antlr/runtime/Token;)Ljava/lang/Object;
    .locals 0

    new-instance p0, Lorg/antlr/runtime/tree/TreeWizard$TreePattern;

    invoke-direct {p0, p1}, Lorg/antlr/runtime/tree/TreeWizard$TreePattern;-><init>(Lorg/antlr/runtime/Token;)V

    return-object p0
.end method
