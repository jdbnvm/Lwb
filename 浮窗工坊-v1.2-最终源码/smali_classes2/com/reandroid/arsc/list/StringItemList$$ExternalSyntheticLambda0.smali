.class public final synthetic Lcom/reandroid/arsc/list/StringItemList$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/reandroid/arsc/header/StringPoolHeader$EncodingChangedListener;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/arsc/list/StringItemList;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/arsc/list/StringItemList;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/arsc/list/StringItemList$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/arsc/list/StringItemList;

    return-void
.end method


# virtual methods
.method public final onEncodingChanged(Z)V
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/arsc/list/StringItemList$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/arsc/list/StringItemList;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/list/StringItemList;->onStringEncodingChanged(Z)V

    return-void
.end method
