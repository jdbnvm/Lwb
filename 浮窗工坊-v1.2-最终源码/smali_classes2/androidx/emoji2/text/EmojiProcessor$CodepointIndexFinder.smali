.class final Landroidx/emoji2/text/EmojiProcessor$CodepointIndexFinder;
.super Ljava/lang/Object;
.source "EmojiProcessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/emoji2/text/EmojiProcessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CodepointIndexFinder"
.end annotation


# static fields
.field private static final INVALID_INDEX:I = -0x1


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 788
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static findIndexBackward(Ljava/lang/CharSequence;II)I
    .locals 5

    .line 805
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, -0x1

    if-ltz p1, :cond_8

    if-lt v0, p1, :cond_8

    if-gez p2, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    move v2, v0

    :goto_1
    if-nez p2, :cond_1

    return p1

    :cond_1
    add-int/lit8 p1, p1, -0x1

    if-gez p1, :cond_3

    if-eqz v2, :cond_2

    return v1

    :cond_2
    return v0

    .line 826
    :cond_3
    invoke-interface {p0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    if-eqz v2, :cond_5

    .line 828
    invoke-static {v3}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v2

    if-nez v2, :cond_4

    return v1

    :cond_4
    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    .line 835
    :cond_5
    invoke-static {v3}, Ljava/lang/Character;->isSurrogate(C)Z

    move-result v4

    if-nez v4, :cond_6

    add-int/lit8 p2, p2, -0x1

    goto :goto_1

    .line 839
    :cond_6
    invoke-static {v3}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v2

    if-eqz v2, :cond_7

    return v1

    :cond_7
    const/4 v2, 0x1

    goto :goto_1

    :cond_8
    return v1
.end method

.method static findIndexForward(Ljava/lang/CharSequence;II)I
    .locals 6

    .line 861
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, -0x1

    if-ltz p1, :cond_8

    if-lt v0, p1, :cond_8

    if-gez p2, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x0

    :goto_0
    move v3, v2

    :goto_1
    if-nez p2, :cond_1

    return p1

    :cond_1
    if-lt p1, v0, :cond_3

    if-eqz v3, :cond_2

    return v1

    :cond_2
    return v0

    .line 882
    :cond_3
    invoke-interface {p0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    if-eqz v3, :cond_5

    .line 884
    invoke-static {v4}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result v3

    if-nez v3, :cond_4

    return v1

    :cond_4
    add-int/lit8 p2, p2, -0x1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 892
    :cond_5
    invoke-static {v4}, Ljava/lang/Character;->isSurrogate(C)Z

    move-result v5

    if-nez v5, :cond_6

    add-int/lit8 p2, p2, -0x1

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 897
    :cond_6
    invoke-static {v4}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result v3

    if-eqz v3, :cond_7

    return v1

    :cond_7
    add-int/lit8 p1, p1, 0x1

    const/4 v3, 0x1

    goto :goto_1

    :cond_8
    return v1
.end method
