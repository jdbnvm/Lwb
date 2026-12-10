.class public Lcom/reandroid/common/ReferenceResolver$ConfigFilter;
.super Ljava/lang/Object;
.source "ReferenceResolver.java"

# interfaces
.implements Ljava/util/function/Predicate;
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/common/ReferenceResolver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ConfigFilter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Predicate<",
        "Lcom/reandroid/arsc/value/Entry;",
        ">;",
        "Ljava/util/Comparator<",
        "Lcom/reandroid/arsc/value/Entry;",
        ">;"
    }
.end annotation


# instance fields
.field private final config:Lcom/reandroid/arsc/value/ResConfig;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/value/ResConfig;)V
    .locals 0

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 123
    iput-object p1, p0, Lcom/reandroid/common/ReferenceResolver$ConfigFilter;->config:Lcom/reandroid/arsc/value/ResConfig;

    return-void
.end method


# virtual methods
.method public compare(Lcom/reandroid/arsc/value/Entry;Lcom/reandroid/arsc/value/Entry;)I
    .locals 3

    .line 135
    iget-object p0, p0, Lcom/reandroid/common/ReferenceResolver$ConfigFilter;->config:Lcom/reandroid/arsc/value/ResConfig;

    .line 136
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p1

    .line 137
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p2

    .line 138
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/ResConfig;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-eqz v0, :cond_1

    .line 139
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/value/ResConfig;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    return v1

    :cond_0
    return v2

    .line 144
    :cond_1
    invoke-virtual {p0, p2}, Lcom/reandroid/arsc/value/ResConfig;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    invoke-virtual {p1, p2}, Lcom/reandroid/arsc/value/ResConfig;->isEqualOrMoreSpecificThan(Lcom/reandroid/arsc/value/ResConfig;)Z

    move-result p0

    if-nez p0, :cond_3

    .line 147
    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/value/ResConfig;->isEqualOrMoreSpecificThan(Lcom/reandroid/arsc/value/ResConfig;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v2

    :cond_2
    return v1

    :cond_3
    const/4 p0, 0x1

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 120
    check-cast p1, Lcom/reandroid/arsc/value/Entry;

    check-cast p2, Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/common/ReferenceResolver$ConfigFilter;->compare(Lcom/reandroid/arsc/value/Entry;Lcom/reandroid/arsc/value/Entry;)I

    move-result p0

    return p0
.end method

.method public test(Lcom/reandroid/arsc/value/Entry;)Z
    .locals 0

    .line 127
    invoke-virtual {p1}, Lcom/reandroid/arsc/value/Entry;->getResConfig()Lcom/reandroid/arsc/value/ResConfig;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 131
    :cond_0
    iget-object p0, p0, Lcom/reandroid/common/ReferenceResolver$ConfigFilter;->config:Lcom/reandroid/arsc/value/ResConfig;

    invoke-virtual {p1, p0}, Lcom/reandroid/arsc/value/ResConfig;->isEqualOrMoreSpecificThan(Lcom/reandroid/arsc/value/ResConfig;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic test(Ljava/lang/Object;)Z
    .locals 0

    .line 120
    check-cast p1, Lcom/reandroid/arsc/value/Entry;

    invoke-virtual {p0, p1}, Lcom/reandroid/common/ReferenceResolver$ConfigFilter;->test(Lcom/reandroid/arsc/value/Entry;)Z

    move-result p0

    return p0
.end method
