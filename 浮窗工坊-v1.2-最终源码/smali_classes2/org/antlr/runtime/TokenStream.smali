.class public interface abstract Lorg/antlr/runtime/TokenStream;
.super Ljava/lang/Object;
.source "TokenStream.java"

# interfaces
.implements Lorg/antlr/runtime/IntStream;


# virtual methods
.method public abstract LT(I)Lorg/antlr/runtime/Token;
.end method

.method public abstract get(I)Lorg/antlr/runtime/Token;
.end method

.method public abstract getTokenSource()Lorg/antlr/runtime/TokenSource;
.end method

.method public abstract range()I
.end method

.method public abstract toString(II)Ljava/lang/String;
.end method

.method public abstract toString(Lorg/antlr/runtime/Token;Lorg/antlr/runtime/Token;)Ljava/lang/String;
.end method
