.class public Lcom/reandroid/arsc/header/XmlIDMapHeader;
.super Lcom/reandroid/arsc/header/HeaderBlock;
.source "XmlIDMapHeader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reandroid/arsc/header/XmlIDMapHeader$CountReference;
    }
.end annotation


# instance fields
.field private final idsCount:Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    sget-object v0, Lcom/reandroid/arsc/chunk/ChunkType;->XML_RESOURCE_MAP:Lcom/reandroid/arsc/chunk/ChunkType;

    invoke-direct {p0, v0}, Lcom/reandroid/arsc/header/HeaderBlock;-><init>(Lcom/reandroid/arsc/chunk/ChunkType;)V

    .line 27
    new-instance v0, Lcom/reandroid/arsc/header/XmlIDMapHeader$CountReference;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/header/XmlIDMapHeader$CountReference;-><init>(Lcom/reandroid/arsc/header/XmlIDMapHeader;)V

    iput-object v0, p0, Lcom/reandroid/arsc/header/XmlIDMapHeader;->idsCount:Lcom/reandroid/arsc/item/IntegerReference;

    return-void
.end method


# virtual methods
.method public getIdsCount()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/reandroid/arsc/header/XmlIDMapHeader;->idsCount:Lcom/reandroid/arsc/item/IntegerReference;

    return-object p0
.end method
