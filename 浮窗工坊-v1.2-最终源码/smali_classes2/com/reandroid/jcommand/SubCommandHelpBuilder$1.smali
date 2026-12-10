.class Lcom/reandroid/jcommand/SubCommandHelpBuilder$1;
.super Ljava/lang/Object;
.source "SubCommandHelpBuilder.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/jcommand/SubCommandHelpBuilder;->sortOptionArgList(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/reandroid/jcommand/annotations/OptionArg;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 206
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/reandroid/jcommand/annotations/OptionArg;Lcom/reandroid/jcommand/annotations/OptionArg;)I
    .locals 0

    .line 209
    invoke-interface {p1}, Lcom/reandroid/jcommand/annotations/OptionArg;->name()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2}, Lcom/reandroid/jcommand/annotations/OptionArg;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 206
    check-cast p1, Lcom/reandroid/jcommand/annotations/OptionArg;

    check-cast p2, Lcom/reandroid/jcommand/annotations/OptionArg;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/jcommand/SubCommandHelpBuilder$1;->compare(Lcom/reandroid/jcommand/annotations/OptionArg;Lcom/reandroid/jcommand/annotations/OptionArg;)I

    move-result p0

    return p0
.end method
