.class public Lcom/reandroid/arsc/value/EntryHeader;
.super Lcom/reandroid/arsc/value/ValueHeader;
.source "EntryHeader.java"


# static fields
.field private static final HEADER_SIZE_SCALAR:S = 0x8s


# direct methods
.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x8

    .line 20
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/value/ValueHeader;-><init>(I)V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 4

    .line 25
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeader;->isNull()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 26
    const-string p0, "null"

    return-object p0

    .line 28
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeader;->getSize()I

    move-result v1

    .line 30
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeader;->readSize()I

    move-result v2

    const/16 v3, 0x8

    if-eq v1, v3, :cond_1

    .line 32
    const-string v3, "size="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_1
    if-eq v1, v2, :cond_2

    .line 35
    const-string v1, " readSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 37
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeader;->isComplex()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 38
    const-string v1, " complex"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeader;->isPublic()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 41
    const-string v1, " public"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    :cond_4
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeader;->isWeak()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 44
    const-string v1, " weak"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    :cond_5
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeader;->isCompact()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 47
    const-string v1, " compact"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    :cond_6
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeader;->getName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 51
    const-string p0, " name="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 53
    :cond_7
    const-string v1, " key="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/EntryHeader;->getKey()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 55
    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
