.class Lcom/reandroid/dex/id/MethodHandleId$1;
.super Lcom/reandroid/dex/reference/IdItemIndirectReference;
.source "MethodHandleId.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/id/MethodHandleId;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/reference/IdItemIndirectReference<",
        "Lcom/reandroid/dex/id/IdItem;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/id/MethodHandleId;

.field final synthetic val$handleType:Lcom/reandroid/dex/reference/MethodHandleTypeReference;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/id/MethodHandleId;Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/common/SectionItem;IILcom/reandroid/dex/reference/MethodHandleTypeReference;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/reandroid/dex/id/MethodHandleId$1;->this$0:Lcom/reandroid/dex/id/MethodHandleId;

    iput-object p6, p0, Lcom/reandroid/dex/id/MethodHandleId$1;->val$handleType:Lcom/reandroid/dex/reference/MethodHandleTypeReference;

    invoke-direct {p0, p2, p3, p4, p5}, Lcom/reandroid/dex/reference/IdItemIndirectReference;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/common/SectionItem;II)V

    return-void
.end method


# virtual methods
.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 49
    iget-object p0, p0, Lcom/reandroid/dex/id/MethodHandleId$1;->val$handleType:Lcom/reandroid/dex/reference/MethodHandleTypeReference;

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/MethodHandleTypeReference;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object p0

    return-object p0
.end method
