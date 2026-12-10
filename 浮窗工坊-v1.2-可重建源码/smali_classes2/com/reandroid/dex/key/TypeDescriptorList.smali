.class public Lcom/reandroid/dex/key/TypeDescriptorList;
.super Lcom/reandroid/dex/key/KeyList;
.source "TypeDescriptorList.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lcom/reandroid/dex/key/TypeDescriptorKey;",
        ">",
        "Lcom/reandroid/dex/key/KeyList<",
        "TT;>;"
    }
.end annotation


# static fields
.field private static final EMPTY:Lcom/reandroid/dex/key/TypeDescriptorList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/key/TypeDescriptorList<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 23
    new-instance v0, Lcom/reandroid/dex/key/TypeDescriptorList;

    sget-object v1, Lcom/reandroid/dex/key/TypeDescriptorList;->EMPTY_ARRAY:[Lcom/reandroid/dex/key/Key;

    invoke-direct {v0, v1}, Lcom/reandroid/dex/key/TypeDescriptorList;-><init>([Lcom/reandroid/dex/key/Key;)V

    sput-object v0, Lcom/reandroid/dex/key/TypeDescriptorList;->EMPTY:Lcom/reandroid/dex/key/TypeDescriptorList;

    return-void
.end method

.method public constructor <init>([Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/reandroid/dex/key/KeyList;-><init>([Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public static varargs create([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeDescriptorList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/reandroid/dex/key/TypeDescriptorKey;",
            ">([",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Lcom/reandroid/dex/key/TypeDescriptorList<",
            "TT;>;"
        }
    .end annotation

    .line 71
    invoke-static {p0}, Lcom/reandroid/dex/key/TypeDescriptorList;->removeNulls([Lcom/reandroid/dex/key/Key;)[Lcom/reandroid/dex/key/Key;

    move-result-object p0

    .line 72
    array-length v0, p0

    if-nez v0, :cond_0

    .line 73
    invoke-static {}, Lcom/reandroid/dex/key/TypeDescriptorList;->empty()Lcom/reandroid/dex/key/TypeDescriptorList;

    move-result-object p0

    return-object p0

    .line 75
    :cond_0
    new-instance v0, Lcom/reandroid/dex/key/TypeDescriptorList;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/key/TypeDescriptorList;-><init>([Lcom/reandroid/dex/key/Key;)V

    return-object v0
.end method

.method public static empty()Lcom/reandroid/dex/key/TypeDescriptorList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/reandroid/dex/key/TypeDescriptorKey;",
            ">()",
            "Lcom/reandroid/dex/key/TypeDescriptorList<",
            "TT;>;"
        }
    .end annotation

    .line 68
    sget-object v0, Lcom/reandroid/dex/key/TypeDescriptorList;->EMPTY:Lcom/reandroid/dex/key/TypeDescriptorList;

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/TypeDescriptorList;

    return-object v0
.end method


# virtual methods
.method public compareTo(Ljava/lang/Object;)I
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 40
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/TypeDescriptorList;

    if-nez v0, :cond_1

    .line 41
    invoke-static {p0, p1}, Lcom/reandroid/utils/StringsUtil;->compareToString(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 43
    :cond_1
    check-cast p1, Lcom/reandroid/dex/key/TypeDescriptorList;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeDescriptorList;->compareElements(Lcom/reandroid/dex/key/KeyList;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 51
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/TypeDescriptorList;

    if-eqz v0, :cond_1

    .line 52
    check-cast p1, Lcom/reandroid/dex/key/TypeDescriptorList;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeDescriptorList;->equalsElements(Lcom/reandroid/dex/key/KeyList;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method bridge synthetic newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 21
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/key/TypeDescriptorList;->newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeDescriptorList;

    move-result-object p0

    return-object p0
.end method

.method newInstance([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeDescriptorList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Lcom/reandroid/dex/key/TypeDescriptorList<",
            "TT;>;"
        }
    .end annotation

    .line 59
    invoke-static {p1}, Lcom/reandroid/dex/key/TypeDescriptorList;->create([Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeDescriptorList;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/Key;
    .locals 0

    .line 21
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/TypeDescriptorList;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeDescriptorList;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;
    .locals 0

    .line 21
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/dex/key/TypeDescriptorList;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeDescriptorList;

    move-result-object p0

    return-object p0
.end method

.method public replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/TypeDescriptorList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/Key;",
            "Lcom/reandroid/dex/key/Key;",
            ")",
            "Lcom/reandroid/dex/key/TypeDescriptorList<",
            "TT;>;"
        }
    .end annotation

    .line 32
    invoke-super {p0, p1, p2}, Lcom/reandroid/dex/key/KeyList;->replaceKey(Lcom/reandroid/dex/key/Key;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/KeyList;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/reandroid/dex/key/TypeDescriptorList;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/key/TypeDescriptorList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/reandroid/utils/StringsUtil;->join(Ljava/util/Iterator;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
