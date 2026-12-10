.class public final synthetic Lcom/reandroid/apkeditor/smali/SmaliDecompiler$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    .line 0
    check-cast p1, Lcom/reandroid/dex/sections/SectionType;

    invoke-static {p1}, Lcom/reandroid/apkeditor/smali/SmaliDecompiler;->lambda$disassembleWithInternalDexLib$1(Lcom/reandroid/dex/sections/SectionType;)Z

    move-result p0

    return p0
.end method
