.class public interface abstract Lcom/reandroid/archive/writer/DataDescriptorFactory;
.super Ljava/lang/Object;
.source "DataDescriptorFactory.java"


# static fields
.field public static final FOR_ALL:Lcom/reandroid/archive/writer/DataDescriptorFactory;

.field public static final FOR_DEFLATED:Lcom/reandroid/archive/writer/DataDescriptorFactory;

.field public static final FOR_STORED:Lcom/reandroid/archive/writer/DataDescriptorFactory;

.field public static final NONE:Lcom/reandroid/archive/writer/DataDescriptorFactory;

.field public static final NO_ACTION:Lcom/reandroid/archive/writer/DataDescriptorFactory;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    new-instance v0, Lcom/reandroid/archive/writer/DataDescriptorFactory$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/archive/writer/DataDescriptorFactory$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/archive/writer/DataDescriptorFactory;->NO_ACTION:Lcom/reandroid/archive/writer/DataDescriptorFactory;

    .line 36
    new-instance v0, Lcom/reandroid/archive/writer/DataDescriptorFactory$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/reandroid/archive/writer/DataDescriptorFactory$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Lcom/reandroid/archive/writer/DataDescriptorFactory;->NONE:Lcom/reandroid/archive/writer/DataDescriptorFactory;

    .line 41
    new-instance v0, Lcom/reandroid/archive/writer/DataDescriptorFactory$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/reandroid/archive/writer/DataDescriptorFactory$$ExternalSyntheticLambda2;-><init>()V

    sput-object v0, Lcom/reandroid/archive/writer/DataDescriptorFactory;->FOR_DEFLATED:Lcom/reandroid/archive/writer/DataDescriptorFactory;

    .line 46
    new-instance v0, Lcom/reandroid/archive/writer/DataDescriptorFactory$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/reandroid/archive/writer/DataDescriptorFactory$$ExternalSyntheticLambda3;-><init>()V

    sput-object v0, Lcom/reandroid/archive/writer/DataDescriptorFactory;->FOR_STORED:Lcom/reandroid/archive/writer/DataDescriptorFactory;

    .line 51
    new-instance v0, Lcom/reandroid/archive/writer/DataDescriptorFactory$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/reandroid/archive/writer/DataDescriptorFactory$$ExternalSyntheticLambda4;-><init>()V

    sput-object v0, Lcom/reandroid/archive/writer/DataDescriptorFactory;->FOR_ALL:Lcom/reandroid/archive/writer/DataDescriptorFactory;

    return-void
.end method

.method public static synthetic lambda$static$0(Lcom/reandroid/archive/block/LocalFileHeader;)V
    .locals 1

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->hasDataDescriptor()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/LocalFileHeader;->setHasDataDescriptor(Z)V

    return-void
.end method

.method public static synthetic lambda$static$1(Lcom/reandroid/archive/block/LocalFileHeader;)V
    .locals 1

    const/4 v0, 0x0

    .line 37
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/LocalFileHeader;->setHasDataDescriptor(Z)V

    return-void
.end method

.method public static synthetic lambda$static$2(Lcom/reandroid/archive/block/LocalFileHeader;)V
    .locals 2

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getMethod()I

    move-result v0

    sget v1, Lcom/reandroid/archive/Archive;->DEFLATED:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/LocalFileHeader;->setHasDataDescriptor(Z)V

    return-void
.end method

.method public static synthetic lambda$static$3(Lcom/reandroid/archive/block/LocalFileHeader;)V
    .locals 2

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/archive/block/LocalFileHeader;->getMethod()I

    move-result v0

    sget v1, Lcom/reandroid/archive/Archive;->STORED:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/LocalFileHeader;->setHasDataDescriptor(Z)V

    return-void
.end method

.method public static synthetic lambda$static$4(Lcom/reandroid/archive/block/LocalFileHeader;)V
    .locals 1

    const/4 v0, 0x1

    .line 52
    invoke-virtual {p0, v0}, Lcom/reandroid/archive/block/LocalFileHeader;->setHasDataDescriptor(Z)V

    return-void
.end method


# virtual methods
.method public abstract createDataDescriptor(Lcom/reandroid/archive/block/LocalFileHeader;)V
.end method
