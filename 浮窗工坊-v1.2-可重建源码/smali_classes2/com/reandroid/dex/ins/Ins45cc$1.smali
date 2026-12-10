.class Lcom/reandroid/dex/ins/Ins45cc$1;
.super Lcom/reandroid/dex/reference/IdSectionReference;
.source "Ins45cc.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/ins/Ins45cc;-><init>(Lcom/reandroid/dex/ins/Opcode;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/reference/IdSectionReference<",
        "Lcom/reandroid/dex/id/ProtoId;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/ins/Ins45cc;

.field final synthetic val$ins45cc:Lcom/reandroid/dex/ins/Ins45cc;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/ins/Ins45cc;Lcom/reandroid/dex/common/SectionTool;ILcom/reandroid/dex/ins/Ins45cc;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/reandroid/dex/ins/Ins45cc$1;->this$0:Lcom/reandroid/dex/ins/Ins45cc;

    iput-object p4, p0, Lcom/reandroid/dex/ins/Ins45cc$1;->val$ins45cc:Lcom/reandroid/dex/ins/Ins45cc;

    invoke-direct {p0, p2, p3}, Lcom/reandroid/dex/reference/IdSectionReference;-><init>(Lcom/reandroid/dex/common/SectionTool;I)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic buildTrace(Lcom/reandroid/dex/id/IdItem;)Ljava/lang/String;
    .locals 0

    .line 41
    check-cast p1, Lcom/reandroid/dex/id/ProtoId;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins45cc$1;->buildTrace(Lcom/reandroid/dex/id/ProtoId;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected buildTrace(Lcom/reandroid/dex/id/ProtoId;)Ljava/lang/String;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/reandroid/dex/ins/Ins45cc$1;->val$ins45cc:Lcom/reandroid/dex/ins/Ins45cc;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins45cc$1;->get()I

    move-result p0

    invoke-static {v0, p1, p0}, Lcom/reandroid/dex/ins/SizeXIns;->buildTrace(Lcom/reandroid/dex/ins/SizeXIns;Lcom/reandroid/dex/id/IdItem;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public get()I
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/reandroid/dex/ins/Ins45cc$1;->val$ins45cc:Lcom/reandroid/dex/ins/Ins45cc;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins45cc;->getData2()I

    move-result p0

    return p0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/id/ProtoId;",
            ">;"
        }
    .end annotation

    .line 52
    iget-object p0, p0, Lcom/reandroid/dex/ins/Ins45cc$1;->val$ins45cc:Lcom/reandroid/dex/ins/Ins45cc;

    invoke-virtual {p0}, Lcom/reandroid/dex/ins/Ins45cc;->getSectionType2()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    return-object p0
.end method

.method public set(I)V
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/reandroid/dex/ins/Ins45cc$1;->val$ins45cc:Lcom/reandroid/dex/ins/Ins45cc;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/Ins45cc;->setData2(I)V

    return-void
.end method
