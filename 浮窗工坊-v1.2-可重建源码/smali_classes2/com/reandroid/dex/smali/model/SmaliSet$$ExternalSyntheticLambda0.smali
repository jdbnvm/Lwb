.class public final synthetic Lcom/reandroid/dex/smali/model/SmaliSet$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/lang/Class;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Class;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliSet$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Class;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/dex/smali/model/SmaliSet$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Class;

    check-cast p1, Lcom/reandroid/dex/smali/model/Smali;

    invoke-static {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliSet;->$r8$lambda$LY5NLqMtBZCh0pS0_LQltk99MPQ(Ljava/lang/Class;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method
