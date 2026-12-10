.class Lcom/beust/jcommander/JCommander$1;
.super Ljava/lang/Object;
.source "JCommander.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/beust/jcommander/JCommander;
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
.field final synthetic this$0:Lcom/beust/jcommander/JCommander;


# direct methods
.method constructor <init>(Lcom/beust/jcommander/JCommander;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lcom/beust/jcommander/JCommander$1;->this$0:Lcom/beust/jcommander/JCommander;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/beust/jcommander/ParameterDescription;Lcom/beust/jcommander/ParameterDescription;)I
    .locals 0

    .line 147
    invoke-virtual {p1}, Lcom/beust/jcommander/ParameterDescription;->getLongestName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2}, Lcom/beust/jcommander/ParameterDescription;->getLongestName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 144
    check-cast p1, Lcom/beust/jcommander/ParameterDescription;

    check-cast p2, Lcom/beust/jcommander/ParameterDescription;

    invoke-virtual {p0, p1, p2}, Lcom/beust/jcommander/JCommander$1;->compare(Lcom/beust/jcommander/ParameterDescription;Lcom/beust/jcommander/ParameterDescription;)I

    move-result p0

    return p0
.end method
