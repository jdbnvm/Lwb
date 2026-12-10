.class public Lorg/jf/smali/InvalidToken;
.super Lorg/antlr/runtime/CommonToken;
.source "InvalidToken.java"


# instance fields
.field private final message:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/16 v0, 0x60

    .line 37
    invoke-direct {p0, v0}, Lorg/antlr/runtime/CommonToken;-><init>(I)V

    .line 38
    iput-object p1, p0, Lorg/jf/smali/InvalidToken;->message:Ljava/lang/String;

    const/16 p1, 0x64

    .line 39
    iput p1, p0, Lorg/jf/smali/InvalidToken;->channel:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/16 v0, 0x60

    .line 43
    invoke-direct {p0, v0, p2}, Lorg/antlr/runtime/CommonToken;-><init>(ILjava/lang/String;)V

    .line 44
    iput-object p1, p0, Lorg/jf/smali/InvalidToken;->message:Ljava/lang/String;

    const/16 p1, 0x64

    .line 45
    iput p1, p0, Lorg/jf/smali/InvalidToken;->channel:I

    return-void
.end method


# virtual methods
.method public getMessage()Ljava/lang/String;
    .locals 0

    .line 49
    iget-object p0, p0, Lorg/jf/smali/InvalidToken;->message:Ljava/lang/String;

    return-object p0
.end method
