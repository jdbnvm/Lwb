.class Lcom/reandroid/archive/block/CentralEntryHeader$1;
.super Lcom/reandroid/utils/io/FilePermissions;
.source "CentralEntryHeader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/archive/block/CentralEntryHeader;->getFilePermissions()Lcom/reandroid/utils/io/FilePermissions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/archive/block/CentralEntryHeader;


# direct methods
.method constructor <init>(Lcom/reandroid/archive/block/CentralEntryHeader;)V
    .locals 0

    .line 145
    iput-object p1, p0, Lcom/reandroid/archive/block/CentralEntryHeader$1;->this$0:Lcom/reandroid/archive/block/CentralEntryHeader;

    invoke-direct {p0}, Lcom/reandroid/utils/io/FilePermissions;-><init>()V

    return-void
.end method


# virtual methods
.method public get()I
    .locals 0

    .line 148
    iget-object p0, p0, Lcom/reandroid/archive/block/CentralEntryHeader$1;->this$0:Lcom/reandroid/archive/block/CentralEntryHeader;

    invoke-virtual {p0}, Lcom/reandroid/archive/block/CentralEntryHeader;->getFilePermissionsValue()I

    move-result p0

    return p0
.end method

.method public set(I)V
    .locals 0

    .line 152
    iget-object p0, p0, Lcom/reandroid/archive/block/CentralEntryHeader$1;->this$0:Lcom/reandroid/archive/block/CentralEntryHeader;

    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/CentralEntryHeader;->setFilePermissionsValue(I)V

    return-void
.end method
