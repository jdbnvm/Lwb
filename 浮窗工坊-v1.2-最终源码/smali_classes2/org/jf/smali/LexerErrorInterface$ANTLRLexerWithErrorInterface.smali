.class public abstract Lorg/jf/smali/LexerErrorInterface$ANTLRLexerWithErrorInterface;
.super Lorg/antlr/runtime/Lexer;
.source "LexerErrorInterface.java"

# interfaces
.implements Lorg/jf/smali/LexerErrorInterface;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/smali/LexerErrorInterface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "ANTLRLexerWithErrorInterface"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Lorg/antlr/runtime/Lexer;-><init>()V

    return-void
.end method

.method public constructor <init>(Lorg/antlr/runtime/CharStream;Lorg/antlr/runtime/RecognizerSharedState;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2}, Lorg/antlr/runtime/Lexer;-><init>(Lorg/antlr/runtime/CharStream;Lorg/antlr/runtime/RecognizerSharedState;)V

    return-void
.end method
