.class public Lorg/jf/baksmali/Adaptors/SyntheticAccessCommentMethodItem;
.super Lorg/jf/baksmali/Adaptors/MethodItem;
.source "SyntheticAccessCommentMethodItem.java"


# instance fields
.field private final accessedMember:Lorg/jf/dexlib2/util/SyntheticAccessorResolver$AccessedMember;

.field private final classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;


# direct methods
.method public constructor <init>(Lorg/jf/baksmali/Adaptors/ClassDefinition;Lorg/jf/dexlib2/util/SyntheticAccessorResolver$AccessedMember;I)V
    .locals 0

    .line 43
    invoke-direct {p0, p3}, Lorg/jf/baksmali/Adaptors/MethodItem;-><init>(I)V

    .line 44
    iput-object p1, p0, Lorg/jf/baksmali/Adaptors/SyntheticAccessCommentMethodItem;->classDef:Lorg/jf/baksmali/Adaptors/ClassDefinition;

    .line 45
    iput-object p2, p0, Lorg/jf/baksmali/Adaptors/SyntheticAccessCommentMethodItem;->accessedMember:Lorg/jf/dexlib2/util/SyntheticAccessorResolver$AccessedMember;

    return-void
.end method


# virtual methods
.method public getSortOrder()D
    .locals 2

    const-wide v0, 0x4058f33333333333L    # 99.8

    return-wide v0
.end method

.method public writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    const-string v0, "# "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 55
    iget-object v0, p0, Lorg/jf/baksmali/Adaptors/SyntheticAccessCommentMethodItem;->accessedMember:Lorg/jf/dexlib2/util/SyntheticAccessorResolver$AccessedMember;

    iget v0, v0, Lorg/jf/dexlib2/util/SyntheticAccessorResolver$AccessedMember;->accessedMemberType:I

    packed-switch v0, :pswitch_data_0

    .line 111
    new-instance p1, Lorg/jf/util/ExceptionWithContext;

    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/SyntheticAccessCommentMethodItem;->accessedMember:Lorg/jf/dexlib2/util/SyntheticAccessorResolver$AccessedMember;

    iget p0, p0, Lorg/jf/dexlib2/util/SyntheticAccessorResolver$AccessedMember;->accessedMemberType:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Unknown access type: %d"

    invoke-direct {p1, v0, p0}, Lorg/jf/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1

    .line 108
    :pswitch_0
    const-string v0, ">>>= operator for: "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 105
    :pswitch_1
    const-string v0, ">>= operator for: "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 102
    :pswitch_2
    const-string v0, "<<= operator for: "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 99
    :pswitch_3
    const-string v0, "^= operator for: "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 96
    :pswitch_4
    const-string v0, "|= operator for: "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 93
    :pswitch_5
    const-string v0, "&= operator for: "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 90
    :pswitch_6
    const-string v0, "%= operator for: "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 87
    :pswitch_7
    const-string v0, "/= operator for: "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 84
    :pswitch_8
    const-string v0, "*= operator for: "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 81
    :pswitch_9
    const-string v0, "-= operator for: "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 78
    :pswitch_a
    const-string v0, "+= operator for: "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 72
    :pswitch_b
    const-string v0, "--operator for: "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 75
    :pswitch_c
    const-string v0, "operator-- for: "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 66
    :pswitch_d
    const-string v0, "++operator for: "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 69
    :pswitch_e
    const-string v0, "operator++ for: "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 63
    :pswitch_f
    const-string v0, "setter for: "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 60
    :pswitch_10
    const-string v0, "getter for: "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 57
    :pswitch_11
    const-string v0, "invokes: "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 114
    :goto_0
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/SyntheticAccessCommentMethodItem;->accessedMember:Lorg/jf/dexlib2/util/SyntheticAccessorResolver$AccessedMember;

    iget-object p0, p0, Lorg/jf/dexlib2/util/SyntheticAccessorResolver$AccessedMember;->accessedMember:Lorg/jf/dexlib2/iface/reference/Reference;

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeReference(Lorg/jf/dexlib2/iface/reference/Reference;)V

    const/4 p0, 0x1

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
