.class Lcom/inject/FileScanner$3;
.super Ljava/lang/Object;
.source "FileScanner.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/inject/FileScanner;->listDir(Ljava/io/File;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/inject/FileScanner$Item;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 186
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/inject/FileScanner$Item;Lcom/inject/FileScanner$Item;)I
    .locals 0

    .line 189
    iget-object p1, p1, Lcom/inject/FileScanner$Item;->path:Ljava/lang/String;

    iget-object p2, p2, Lcom/inject/FileScanner$Item;->path:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 186
    check-cast p1, Lcom/inject/FileScanner$Item;

    check-cast p2, Lcom/inject/FileScanner$Item;

    invoke-virtual {p0, p1, p2}, Lcom/inject/FileScanner$3;->compare(Lcom/inject/FileScanner$Item;Lcom/inject/FileScanner$Item;)I

    move-result p1

    return p1
.end method
