.class final Lcom/beust/jcommander/JCommander$ProgramName;
.super Ljava/lang/Object;
.source "JCommander.java"

# interfaces
.implements Lcom/beust/jcommander/FuzzyMap$IKey;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/beust/jcommander/JCommander;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ProgramName"
.end annotation


# instance fields
.field private final m_aliases:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final m_name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1506
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1507
    iput-object p1, p0, Lcom/beust/jcommander/JCommander$ProgramName;->m_name:Ljava/lang/String;

    .line 1508
    iput-object p2, p0, Lcom/beust/jcommander/JCommander$ProgramName;->m_aliases:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/beust/jcommander/JCommander$ProgramName;)Ljava/lang/String;
    .locals 0

    .line 1502
    iget-object p0, p0, Lcom/beust/jcommander/JCommander$ProgramName;->m_name:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lcom/beust/jcommander/JCommander$ProgramName;)Ljava/lang/String;
    .locals 0

    .line 1502
    invoke-direct {p0}, Lcom/beust/jcommander/JCommander$ProgramName;->getDisplayName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getDisplayName()Ljava/lang/String;
    .locals 2

    .line 1517
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1518
    iget-object v1, p0, Lcom/beust/jcommander/JCommander$ProgramName;->m_name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1519
    iget-object v1, p0, Lcom/beust/jcommander/JCommander$ProgramName;->m_aliases:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 1520
    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1521
    iget-object p0, p0, Lcom/beust/jcommander/JCommander$ProgramName;->m_aliases:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 1522
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1523
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1524
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1525
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1528
    :cond_1
    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1530
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 1547
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 1549
    :cond_2
    check-cast p1, Lcom/beust/jcommander/JCommander$ProgramName;

    .line 1550
    iget-object p0, p0, Lcom/beust/jcommander/JCommander$ProgramName;->m_name:Ljava/lang/String;

    if-nez p0, :cond_3

    .line 1551
    iget-object p0, p1, Lcom/beust/jcommander/JCommander$ProgramName;->m_name:Ljava/lang/String;

    if-eqz p0, :cond_4

    return v1

    .line 1553
    :cond_3
    iget-object p1, p1, Lcom/beust/jcommander/JCommander$ProgramName;->m_name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    return v1

    :cond_4
    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 1513
    iget-object p0, p0, Lcom/beust/jcommander/JCommander$ProgramName;->m_name:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    .line 1537
    iget-object p0, p0, Lcom/beust/jcommander/JCommander$ProgramName;->m_name:Ljava/lang/String;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    :goto_0
    const/16 v0, 0x1f

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 1564
    invoke-direct {p0}, Lcom/beust/jcommander/JCommander$ProgramName;->getDisplayName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
