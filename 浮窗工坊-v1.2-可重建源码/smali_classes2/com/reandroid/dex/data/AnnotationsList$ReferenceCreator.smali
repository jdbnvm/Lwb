.class Lcom/reandroid/dex/data/AnnotationsList$ReferenceCreator;
.super Ljava/lang/Object;
.source "AnnotationsList.java"

# interfaces
.implements Lcom/reandroid/arsc/base/Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/data/AnnotationsList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ReferenceCreator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/data/DataItem;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/reandroid/arsc/base/Creator<",
        "Lcom/reandroid/dex/reference/IntegerDataReference<",
        "TT;>;>;"
    }
.end annotation


# instance fields
.field private final sectionType:Lcom/reandroid/dex/sections/SectionType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final usageType:I


# direct methods
.method constructor <init>(Lcom/reandroid/dex/sections/SectionType;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/sections/SectionType<",
            "TT;>;I)V"
        }
    .end annotation

    .line 225
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 226
    iput-object p1, p0, Lcom/reandroid/dex/data/AnnotationsList$ReferenceCreator;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    .line 227
    iput p2, p0, Lcom/reandroid/dex/data/AnnotationsList$ReferenceCreator;->usageType:I

    return-void
.end method


# virtual methods
.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 220
    invoke-virtual {p0}, Lcom/reandroid/dex/data/AnnotationsList$ReferenceCreator;->newInstance()Lcom/reandroid/dex/reference/IntegerDataReference;

    move-result-object p0

    return-object p0
.end method

.method public newInstance()Lcom/reandroid/dex/reference/IntegerDataReference;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/reference/IntegerDataReference<",
            "TT;>;"
        }
    .end annotation

    .line 232
    new-instance v0, Lcom/reandroid/dex/reference/IntegerDataReference;

    iget-object v1, p0, Lcom/reandroid/dex/data/AnnotationsList$ReferenceCreator;->sectionType:Lcom/reandroid/dex/sections/SectionType;

    iget p0, p0, Lcom/reandroid/dex/data/AnnotationsList$ReferenceCreator;->usageType:I

    invoke-direct {v0, v1, p0}, Lcom/reandroid/dex/reference/IntegerDataReference;-><init>(Lcom/reandroid/dex/sections/SectionType;I)V

    return-object v0
.end method
