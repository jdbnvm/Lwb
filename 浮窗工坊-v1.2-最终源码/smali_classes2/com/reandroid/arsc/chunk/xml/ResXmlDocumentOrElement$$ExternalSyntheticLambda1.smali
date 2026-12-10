.class public final synthetic Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    invoke-static {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->lambda$getElements$0(Ljava/lang/String;Lcom/reandroid/arsc/chunk/xml/ResXmlElement;)Z

    move-result p0

    return p0
.end method
