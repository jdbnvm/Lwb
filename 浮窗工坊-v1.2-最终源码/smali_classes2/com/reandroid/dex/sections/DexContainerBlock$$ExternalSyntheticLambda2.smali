.class public final synthetic Lcom/reandroid/dex/sections/DexContainerBlock$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/sections/SectionType;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/sections/SectionType;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/sections/DexContainerBlock$$ExternalSyntheticLambda2;->f$0:Lcom/reandroid/dex/sections/SectionType;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/reandroid/dex/sections/DexContainerBlock$$ExternalSyntheticLambda2;->f$0:Lcom/reandroid/dex/sections/SectionType;

    check-cast p1, Lcom/reandroid/dex/sections/SectionList;

    invoke-static {p0, p1}, Lcom/reandroid/dex/sections/DexContainerBlock;->lambda$getSections$0(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/sections/SectionList;)Lcom/reandroid/dex/sections/Section;

    move-result-object p0

    return-object p0
.end method
