.class Lorg/jf/util/jcommander/HelpFormatter$1;
.super Ljava/lang/Object;
.source "HelpFormatter.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/util/jcommander/HelpFormatter;->getSortedParameters(Lcom/beust/jcommander/JCommander;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/beust/jcommander/ParameterDescription;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/util/jcommander/HelpFormatter;

.field final synthetic val$pattern:Ljava/util/regex/Pattern;


# direct methods
.method constructor <init>(Lorg/jf/util/jcommander/HelpFormatter;Ljava/util/regex/Pattern;)V
    .locals 0

    .line 102
    iput-object p1, p0, Lorg/jf/util/jcommander/HelpFormatter$1;->this$0:Lorg/jf/util/jcommander/HelpFormatter;

    iput-object p2, p0, Lorg/jf/util/jcommander/HelpFormatter$1;->val$pattern:Ljava/util/regex/Pattern;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/beust/jcommander/ParameterDescription;Lcom/beust/jcommander/ParameterDescription;)I
    .locals 2

    .line 105
    iget-object v0, p0, Lorg/jf/util/jcommander/HelpFormatter$1;->val$pattern:Ljava/util/regex/Pattern;

    invoke-virtual {p1}, Lcom/beust/jcommander/ParameterDescription;->getParameter()Lcom/beust/jcommander/WrappedParameter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/beust/jcommander/WrappedParameter;->names()[Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    aget-object p1, p1, v1

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 106
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    .line 107
    invoke-virtual {p1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 113
    iget-object p0, p0, Lorg/jf/util/jcommander/HelpFormatter$1;->val$pattern:Ljava/util/regex/Pattern;

    invoke-virtual {p2}, Lcom/beust/jcommander/ParameterDescription;->getParameter()Lcom/beust/jcommander/WrappedParameter;

    move-result-object p2

    invoke-virtual {p2}, Lcom/beust/jcommander/WrappedParameter;->names()[Ljava/lang/String;

    move-result-object p2

    aget-object p2, p2, v1

    invoke-virtual {p0, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 114
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 115
    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    .line 120
    invoke-virtual {p1, p0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 117
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0

    .line 109
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 102
    check-cast p1, Lcom/beust/jcommander/ParameterDescription;

    check-cast p2, Lcom/beust/jcommander/ParameterDescription;

    invoke-virtual {p0, p1, p2}, Lorg/jf/util/jcommander/HelpFormatter$1;->compare(Lcom/beust/jcommander/ParameterDescription;Lcom/beust/jcommander/ParameterDescription;)I

    move-result p0

    return p0
.end method
