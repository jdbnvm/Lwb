.class public final synthetic Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/Predicate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement$$ExternalSyntheticLambda0;->f$0:Ljava/util/function/Predicate;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement$$ExternalSyntheticLambda0;->f$0:Ljava/util/function/Predicate;

    check-cast p1, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;

    invoke-static {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentOrElement;->lambda$removeElementsIf$1(Ljava/util/function/Predicate;Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)Z

    move-result p0

    return p0
.end method
