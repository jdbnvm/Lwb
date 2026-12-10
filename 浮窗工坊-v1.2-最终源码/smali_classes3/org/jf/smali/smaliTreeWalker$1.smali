.class Lorg/jf/smali/smaliTreeWalker$1;
.super Ljava/lang/Object;
.source "smaliTreeWalker.java"

# interfaces
.implements Lorg/jf/smali/WithRegister;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jf/smali/smaliTreeWalker;->parameter(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/smali/smaliTreeWalker;

.field final synthetic val$indexGuess:I


# direct methods
.method constructor <init>(Lorg/jf/smali/smaliTreeWalker;I)V
    .locals 0

    .line 3510
    iput-object p1, p0, Lorg/jf/smali/smaliTreeWalker$1;->this$0:Lorg/jf/smali/smaliTreeWalker;

    iput p2, p0, Lorg/jf/smali/smaliTreeWalker$1;->val$indexGuess:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getRegister()I
    .locals 0

    .line 3510
    iget p0, p0, Lorg/jf/smali/smaliTreeWalker$1;->val$indexGuess:I

    return p0
.end method
