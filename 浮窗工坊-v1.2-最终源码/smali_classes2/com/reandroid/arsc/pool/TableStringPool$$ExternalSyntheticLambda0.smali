.class public final synthetic Lcom/reandroid/arsc/pool/TableStringPool$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/reandroid/arsc/item/StringCreator;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final newInstance(Z)Lcom/reandroid/arsc/item/StringItem;
    .locals 0

    .line 0
    new-instance p0, Lcom/reandroid/arsc/item/TableString;

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/item/TableString;-><init>(Z)V

    return-object p0
.end method
