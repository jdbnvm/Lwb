.class public Lcom/beust/jcommander/converters/PathConverter;
.super Ljava/lang/Object;
.source "PathConverter.java"

# interfaces
.implements Lcom/beust/jcommander/IStringConverter;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/beust/jcommander/IStringConverter<",
        "Ljava/nio/file/Path;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic convert(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 31
    invoke-virtual {p0, p1}, Lcom/beust/jcommander/converters/PathConverter;->convert(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p0

    return-object p0
.end method

.method public convert(Ljava/lang/String;)Ljava/nio/file/Path;
    .locals 0

    const/4 p0, 0x0

    .line 34
    new-array p0, p0, [Ljava/lang/String;

    invoke-static {p1, p0}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p0

    return-object p0
.end method
