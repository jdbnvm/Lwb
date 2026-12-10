.class public Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;
.super Lorg/antlr/runtime/tree/BaseTree;
.source "RemoteDebugEventSocketListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ProxyTree"
.end annotation


# instance fields
.field public ID:I

.field public charPos:I

.field public line:I

.field public text:Ljava/lang/String;

.field public tokenIndex:I

.field public type:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .line 174
    invoke-direct {p0}, Lorg/antlr/runtime/tree/BaseTree;-><init>()V

    const/4 v0, 0x0

    .line 160
    iput v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;->line:I

    const/4 v0, -0x1

    .line 161
    iput v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;->charPos:I

    .line 162
    iput v0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;->tokenIndex:I

    .line 174
    iput p1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;->ID:I

    return-void
.end method

.method public constructor <init>(IIIIILjava/lang/String;)V
    .locals 0

    .line 165
    invoke-direct {p0}, Lorg/antlr/runtime/tree/BaseTree;-><init>()V

    .line 166
    iput p1, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;->ID:I

    .line 167
    iput p2, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;->type:I

    .line 168
    iput p3, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;->line:I

    .line 169
    iput p4, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;->charPos:I

    .line 170
    iput p5, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;->tokenIndex:I

    .line 171
    iput-object p6, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;->text:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public dupNode()Lorg/antlr/runtime/tree/Tree;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getText()Ljava/lang/String;
    .locals 0

    .line 182
    iget-object p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;->text:Ljava/lang/String;

    return-object p0
.end method

.method public getTokenStartIndex()I
    .locals 0

    .line 176
    iget p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;->tokenIndex:I

    return p0
.end method

.method public getTokenStopIndex()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getType()I
    .locals 0

    .line 181
    iget p0, p0, Lorg/antlr/runtime/debug/RemoteDebugEventSocketListener$ProxyTree;->type:I

    return p0
.end method

.method public setTokenStartIndex(I)V
    .locals 0

    return-void
.end method

.method public setTokenStopIndex(I)V
    .locals 0

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 184
    const-string p0, "fix this"

    return-object p0
.end method
