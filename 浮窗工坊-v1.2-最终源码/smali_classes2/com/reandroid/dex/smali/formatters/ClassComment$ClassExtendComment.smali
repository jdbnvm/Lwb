.class public Lcom/reandroid/dex/smali/formatters/ClassComment$ClassExtendComment;
.super Ljava/lang/Object;
.source "ClassComment.java"

# interfaces
.implements Lcom/reandroid/dex/smali/formatters/ClassComment;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/smali/formatters/ClassComment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ClassExtendComment"
.end annotation


# instance fields
.field private final classRepository:Lcom/reandroid/dex/model/DexClassRepository;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/model/DexClassRepository;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/reandroid/dex/smali/formatters/ClassComment$ClassExtendComment;->classRepository:Lcom/reandroid/dex/model/DexClassRepository;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 52
    :cond_0
    instance-of v1, p1, Lcom/reandroid/dex/smali/formatters/ClassComment$ClassExtendComment;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 55
    :cond_1
    check-cast p1, Lcom/reandroid/dex/smali/formatters/ClassComment$ClassExtendComment;

    .line 56
    iget-object p0, p0, Lcom/reandroid/dex/smali/formatters/ClassComment$ClassExtendComment;->classRepository:Lcom/reandroid/dex/model/DexClassRepository;

    iget-object p1, p1, Lcom/reandroid/dex/smali/formatters/ClassComment$ClassExtendComment;->classRepository:Lcom/reandroid/dex/model/DexClassRepository;

    if-ne p0, p1, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public hashCode()I
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/reandroid/dex/smali/formatters/ClassComment$ClassExtendComment;->classRepository:Lcom/reandroid/dex/model/DexClassRepository;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public writeComment(Lcom/reandroid/dex/smali/SmaliWriter;Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    iget-object p0, p0, Lcom/reandroid/dex/smali/formatters/ClassComment$ClassExtendComment;->classRepository:Lcom/reandroid/dex/model/DexClassRepository;

    invoke-interface {p0, p2}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->isFinal()Z

    move-result p2

    if-nez p2, :cond_0

    .line 41
    const-string p2, "extended-by:"

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexClass;->getExtending()Ljava/util/Iterator;

    move-result-object p0

    .line 41
    invoke-static {p1, p2, p0}, Lcom/reandroid/dex/smali/formatters/SmaliComment;->writeDeclarationComment(Lcom/reandroid/dex/smali/SmaliWriter;Ljava/lang/String;Ljava/util/Iterator;)V

    :cond_0
    return-void
.end method
