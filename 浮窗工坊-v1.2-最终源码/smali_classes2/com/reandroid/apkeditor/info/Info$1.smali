.class final Lcom/reandroid/apkeditor/info/Info$1;
.super Ljava/lang/Object;
.source "Info.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/apkeditor/info/Info;->sortEntries(Ljava/util/Collection;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/reandroid/arsc/value/Entry;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 564
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/reandroid/arsc/value/Entry;Lcom/reandroid/arsc/value/Entry;)I
    .locals 0

    .line 567
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p0

    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->compareTo(Lcom/reandroid/arsc/value/ResConfig;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 564
    check-cast p1, Lcom/reandroid/arsc/value/Entry;

    check-cast p2, Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/apkeditor/info/Info$1;->compare(Lcom/reandroid/arsc/value/Entry;Lcom/reandroid/arsc/value/Entry;)I

    move-result p0

    return p0
.end method
