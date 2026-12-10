.class public Lcom/reandroid/dex/smali/model/SmaliDebugEpilogue;
.super Lcom/reandroid/dex/smali/model/SmaliDebugElement;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliDebugElement;-><init>()V

    return-void
.end method


# virtual methods
.method public getDebugElementType()Lcom/reandroid/dex/debug/DebugElementType;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "Lcom/reandroid/dex/debug/DebugEpilogueBlock;",
            ">;"
        }
    .end annotation

    sget-object p0, Lcom/reandroid/dex/debug/DebugElementType;->EPILOGUE:Lcom/reandroid/dex/debug/DebugElementType;

    return-object p0
.end method
